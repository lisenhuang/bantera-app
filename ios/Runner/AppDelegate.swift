import AVFoundation
import AudioToolbox
import CoreTelephony
import Flutter
import Network
import NaturalLanguage
import Photos
import Speech
@preconcurrency import Translation
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate {
  let callKit = BanteraCallKitBridge()
  lazy var callEngine = FlutterEngine(name: "bantera", project: nil, allowHeadlessExecution: true)
  private var videoProcessingBridge: BanteraVideoProcessingBridge?
  private var translationBridge: BanteraTranslationBridge?
  private var iosVersionBridge: BanteraIosVersionBridge?
  private var pushNotificationsBridge: BanteraPushNotificationsBridge?
  private var pendingNotificationTap: [String: String]?
  private var aiCallActivityBridge: BanteraAiCallActivityBridge?
  private lazy var practiceVideoShares = FlutterMethodChannel(
    name: "bantera/practice_video_shares", binaryMessenger: callEngine.binaryMessenger
  )
  var practiceWidgetBridge: BanteraPracticeWidgetBridge?
  var aiAudioBridge: BanteraAiAudioBridge?
  private var photoSaveBridge: BanteraPhotoSaveBridge?
  private var waveformBridge: BanteraWaveformBridge?
  private var rolePlaySpeechBridge: BanteraRolePlaySpeechBridge?

  override func application(_ application: UIApplication,
                            supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
    let layoutWindow = window ?? application.connectedScenes
      .compactMap { $0 as? UIWindowScene }.flatMap { $0.windows }.first(where: { $0.isKeyWindow })
    if let controller = layoutWindow?.rootViewController as? BanteraAdaptiveViewController {
      return controller.adaptiveOrientations
    }
    return window?.traitCollection.userInterfaceIdiom == .pad ? .all : .portrait
  }

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    UNUserNotificationCenter.current().delegate = self
    if let userInfo = launchOptions?[.remoteNotification] as? [AnyHashable: Any] {
      pendingNotificationTap = Self.notificationPayload(from: userInfo)
    }
    callEngine.run()
    configureEngine()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    if response.notification.request.identifier == PracticeVideoInbox.notificationID {
      // A notification tap can arrive while this scene is already active.
      openPracticeURL(PracticeVideoInbox.handoffURL)
      completionHandler()
      return
    }
    if response.notification.request.content.userInfo["payload"] as? String == "daily-goal" {
      super.userNotificationCenter(center, didReceive: response, withCompletionHandler: completionHandler)
      return
    }
    let payload = Self.notificationPayload(
      from: response.notification.request.content.userInfo
    )
    if let pushNotificationsBridge {
      pushNotificationsBridge.handleNotificationTap(payload)
    } else {
      pendingNotificationTap = payload
    }
    completionHandler()
  }

  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    let payload = Self.notificationPayload(from: notification.request.content.userInfo)
    if payload["threadType"] == "dm" {
      completionHandler([.banner, .list, .sound])
      return
    }
    super.userNotificationCenter(center, willPresent: notification, withCompletionHandler: completionHandler)
  }

  override func application(
    _ application: UIApplication,
    didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
  ) {
    pushNotificationsBridge?.handleRegisteredDeviceToken(deviceToken)
    super.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
  }

  override func application(
    _ application: UIApplication,
    didFailToRegisterForRemoteNotificationsWithError error: Error
  ) {
    pushNotificationsBridge?.handleRegistrationFailure(error)
    super.application(application, didFailToRegisterForRemoteNotificationsWithError: error)
  }

  @discardableResult
  func openPracticeURL(_ url: URL) -> Bool {
    guard url == PracticeVideoInbox.handoffURL else {
      return practiceWidgetBridge?.open(url) == true
    }
    // A running scene (e.g. Split View) may not get a resume event.
    // A cold launch also checks the inbox once Flutter is ready.
    practiceVideoShares.invokeMethod("checkPending", arguments: nil)
    return true
  }

  private func configureEngine() {
    GeneratedPluginRegistrant.register(with: callEngine)
    FlutterMethodChannel(name: "bantera/word_boundaries", binaryMessenger: callEngine.binaryMessenger)
      .setMethodCallHandler { call, result in
        guard call.method == "tokenize" else { result(FlutterMethodNotImplemented); return }
        guard let args = call.arguments as? [String: Any],
              let text = args["text"] as? String, text.utf16.count <= 16000,
              let locale = args["locale"] as? String else {
          result(FlutterError(code: "invalid_text", message: "Invalid sentence.", details: nil))
          return
        }
        result(BanteraPracticeWords.tokenize(text, locale: locale))
      }
    FlutterMethodChannel(name: "bantera/media_audio", binaryMessenger: callEngine.binaryMessenger).setMethodCallHandler { [weak self] call, result in
      guard call.method == "preparePlayback" else { result(FlutterMethodNotImplemented); return }
      do { try self?.prepareMediaPlayback(); result(nil) }
      catch { result(FlutterError(code: "playback_route", message: "Could not start playback.", details: nil)) }
    }
    practiceVideoShares.setMethodCallHandler { [weak self] call, result in
      guard call.method == "takePending" else { result(FlutterMethodNotImplemented); return }
      guard #available(iOS 26.0, *), BanteraIosVersionRouting.useSpeechTranscriberRoutingPath else {
        result(nil); return
      }
      do {
        let presenter = self?.callEngine.viewController
        let ready = presenter?.viewIfLoaded?.window?.windowScene?.activationState == .foregroundActive
          && presenter?.presentedViewController == nil
        guard let item = try PracticeVideoInbox.shared().take(whenReady: ready),
              let presenter else { result(nil); return }
        UNUserNotificationCenter.current().removeDeliveredNotifications(
          withIdentifiers: [PracticeVideoInbox.notificationID]
        )
        if item.pathExtension == "share" {
          PracticeVideoImportView.present(item, from: presenter) { movie in
            result(movie?.path)
            // A cancelled or failed import should not block the next share.
            if movie == nil { self?.practiceVideoShares.invokeMethod("checkPending", arguments: nil) }
          }
        } else {
          // Standalone movies, including those saved by an older extension.
          result(item.path)
        }
      } catch PracticeVideoInbox.ClaimError.presentationBusy {
        result(FlutterError(code: "share_busy", message: nil, details: nil))
      } catch {
        result(FlutterError(code: "share_unavailable", message: "Cannot open shared video", details: nil))
      }
    }
    BanteraLocalAudioStorage.register(callEngine.binaryMessenger)
    waveformBridge = BanteraWaveformBridge(messenger: callEngine.binaryMessenger)
    rolePlaySpeechBridge = BanteraRolePlaySpeechBridge(messenger: callEngine.binaryMessenger) { [weak self] in
      guard let self else { return false }
      return !self.callKit.hasCalls && self.aiAudioBridge?.ownsCallAudio != true
    }
    practiceWidgetBridge = BanteraPracticeWidgetBridge(messenger: callEngine.binaryMessenger)
    aiAudioBridge = BanteraAiAudioBridge(messenger: callEngine.binaryMessenger)
    aiCallActivityBridge = BanteraAiCallActivityBridge(messenger: callEngine.binaryMessenger)
    photoSaveBridge = BanteraPhotoSaveBridge(binaryMessenger: callEngine.binaryMessenger)
    callKit.onAiAudioPreparing = { [weak self] in
      self?.aiAudioBridge?.reserveCallKitAudio()
      self?.rolePlaySpeechBridge?.interrupt()
    }
    callKit.onAiAudioActivated = { [weak self] in
      guard let audio = self?.aiAudioBridge else { throw NSError(domain: "BanteraAudio", code: 1) }
      try audio.prepareCallKitAudio()
    }
    callKit.onAiAudioStopped = { [weak self] in self?.aiAudioBridge?.stopCallKitAudio() }
    callKit.attach(messenger: callEngine.binaryMessenger)
    videoProcessingBridge = BanteraVideoProcessingBridge(
      binaryMessenger: callEngine.binaryMessenger
    )
    translationBridge = BanteraTranslationBridge(
      binaryMessenger: callEngine.binaryMessenger
    )
    iosVersionBridge = BanteraIosVersionBridge(
      binaryMessenger: callEngine.binaryMessenger
    )
    _ = BanteraNetworkReachabilityBridge(
      binaryMessenger: callEngine.binaryMessenger
    )
    pushNotificationsBridge = BanteraPushNotificationsBridge(
      binaryMessenger: callEngine.binaryMessenger,
      initialNotification: pendingNotificationTap
    )
    pendingNotificationTap = nil
  }

  func prepareMediaPlayback() throws {
    guard !callKit.hasCalls, aiAudioBridge?.ownsCallAudio != true else {
      throw NSError(domain: "BanteraAudio", code: 2)
    }
    let session = AVAudioSession.sharedInstance()
    // Calls leave voiceChat/playAndRecord configured. Restore both at every
    // cue start, without forcing audio away from connected headphones.
    try session.setCategory(.playback, mode: .default, options: [])
    try session.setActive(true)
  }

  private static func notificationPayload(from userInfo: [AnyHashable: Any]) -> [String: String] {
    var payload: [String: String] = [:]
    for (key, value) in userInfo {
      guard let key = key as? String, key != "aps" else {
        continue
      }
      if let stringValue = value as? String {
        payload[key] = stringValue
      } else {
        payload[key] = "\(value)"
      }
    }
    return payload
  }
}

// Use the speech tap's existing input, without another audio session or
// microphone. Close synchronously after removing the tap so the final
// recognition result can immediately be followed by saving or deletion.
final class RolePlayTake {
  private var file: AVAudioFile?
  private let lock = NSLock()
  private let url: URL

  init?(path: String?, format: AVAudioFormat) {
    guard let path else { return nil }
    // A new file cannot be resolved via realpath. Resolve the existing
    // directory first so /var and /private/var identify the same container.
    let requested = URL(fileURLWithPath: path)
    let parent = requested.deletingLastPathComponent().resolvingSymlinksInPath()
    let temp = FileManager.default.temporaryDirectory.resolvingSymlinksInPath()
    guard requested.pathExtension == "caf",
          Int(requested.deletingPathExtension().lastPathComponent) != nil,
          parent.lastPathComponent.hasPrefix("bantera-role-"),
          parent.deletingLastPathComponent().path == temp.path else { return nil }
    let destination = parent.appendingPathComponent(requested.lastPathComponent)
    // Only create a new take, never follow a link in the final path component.
    guard (try? FileManager.default.attributesOfItem(atPath: destination.path)) == nil,
          let writer = try? AVAudioFile(forWriting: destination, settings: format.settings,
                                         commonFormat: format.commonFormat,
                                         interleaved: format.isInterleaved) else { return nil }
    url = destination
    file = writer
  }

  func append(_ buffer: AVAudioPCMBuffer) {
    lock.lock()
    defer { lock.unlock() }
    do { try file?.write(from: buffer) }
    catch {
      file = nil
      try? FileManager.default.removeItem(at: url)
    }
  }

  func finish() {
    lock.lock()
    file = nil
    lock.unlock()
  }
}

/// Uses the same system language resolution as recorded practice, with one live
/// audio task per role-play turn. Only the current task may report or release it.
private final class BanteraRolePlaySpeechBridge {
  private let channel: FlutterMethodChannel
  private let canUseAudio: () -> Bool
  private var activeAttempt: Int?
  private var engine: AVAudioEngine?
  private var recognizer: SFSpeechRecognizer?
  private var request: SFSpeechAudioBufferRecognitionRequest?
  private var task: SFSpeechRecognitionTask?
  private var hasTap = false
  private var take: RolePlayTake?
  private var previousAudioSetting: (
    AVAudioSession.Category, AVAudioSession.Mode, AVAudioSession.CategoryOptions
  )?
  private var interruptionObserver: NSObjectProtocol?

  init(messenger: FlutterBinaryMessenger, canUseAudio: @escaping () -> Bool) {
    channel = FlutterMethodChannel(name: "bantera/role_play_recognition", binaryMessenger: messenger)
    self.canUseAudio = canUseAudio
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self,
            let args = call.arguments as? [String: Any],
            let attempt = args["attempt"] as? Int else {
        result(FlutterError(code: "unavailable", message: nil, details: nil))
        return
      }
      switch call.method {
      case "start":
        self.start(attempt: attempt, locale: args["locale"] as? String ?? "",
                   path: args["recordingPath"] as? String, result: result)
      case "finish":
        if self.activeAttempt == attempt {
          self.stopCapture()
          self.task?.finish()
        }
        result(nil)
      case "cancel":
        if self.activeAttempt == attempt { self.release() }
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    interruptionObserver = NotificationCenter.default.addObserver(
      forName: AVAudioSession.interruptionNotification, object: nil, queue: .main
    ) { [weak self] notification in
      guard notification.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt
              == AVAudioSession.InterruptionType.began.rawValue else { return }
      self?.interrupt()
    }
  }

  deinit {
    if let interruptionObserver { NotificationCenter.default.removeObserver(interruptionObserver) }
  }

  func interrupt() {
    guard let attempt = activeAttempt else { return }
    end(attempt: attempt, error: "unavailable", interrupted: true)
  }

  private func start(attempt: Int, locale: String, path: String?, result: FlutterResult) {
    release()
    let audio = AVAudioSession.sharedInstance()
    guard canUseAudio() else {
      result(FlutterError(code: "unavailable", message: nil, details: nil))
      return
    }
    guard audio.recordPermission == .granted, SFSpeechRecognizer.authorizationStatus() == .authorized else {
      result(FlutterError(code: "permission", message: nil, details: nil))
      return
    }
    guard let resolved = try? BanteraLegacySpeechRecognitionService.resolveRecognizer(localeIdentifier: locale) else {
      result(FlutterError(code: "unsupported_locale", message: nil, details: nil))
      return
    }
    guard resolved.recognizer.isAvailable else {
      result(FlutterError(code: "unavailable", message: nil, details: nil))
      return
    }

    do {
      previousAudioSetting = (audio.category, audio.mode, audio.categoryOptions)
      try audio.setCategory(.record, mode: .default, options: [.allowBluetooth])
      try audio.setActive(true)

      let engine = AVAudioEngine()
      let input = engine.inputNode
      let format = input.outputFormat(forBus: 0)
      guard format.sampleRate > 0, format.channelCount > 0 else {
        release()
        result(FlutterError(code: "unavailable", message: nil, details: nil))
        return
      }
      let request = SFSpeechAudioBufferRecognitionRequest()
      request.shouldReportPartialResults = true
      request.taskHint = .dictation
      request.requiresOnDeviceRecognition = resolved.recognizer.supportsOnDeviceRecognition

      self.engine = engine
      recognizer = resolved.recognizer
      self.request = request
      activeAttempt = attempt
      let capture = RolePlayTake(path: path, format: format)
      take = capture
      input.installTap(onBus: 0, bufferSize: 1024, format: nil) { buffer, _ in
        request.append(buffer)
        capture?.append(buffer)
      }
      hasTap = true
      task = resolved.recognizer.recognitionTask(with: request) { [weak self] transcription, error in
        let text = transcription?.bestTranscription.formattedString
        let isFinal = transcription?.isFinal == true
        let errorCode = (error as NSError?)?.code
        DispatchQueue.main.async {
          guard let self, self.activeAttempt == attempt else { return }
          if let text, !text.isEmpty {
            self.channel.invokeMethod("result", arguments: [
              "attempt": attempt, "transcript": text, "isFinal": isFinal,
            ])
          }
          if isFinal {
            self.end(attempt: attempt, error: nil)
          } else if let errorCode {
            switch errorCode {
            case 1110:
              self.end(attempt: attempt, error: nil)
            case 1700:
              self.end(attempt: attempt, error: "permission")
            default:
              self.end(attempt: attempt, error: "unavailable")
            }
          }
        }
      }
      engine.prepare()
      try engine.start()
      result(nil)
    } catch {
      release()
      result(FlutterError(code: "unavailable", message: nil, details: nil))
    }
  }

  private func stopCapture() {
    guard let engine else { return }
    engine.stop()
    if hasTap { engine.inputNode.removeTap(onBus: 0) }
    hasTap = false
    take?.finish()
    take = nil
    request?.endAudio()
    self.engine = nil
  }

  private func release(interrupted: Bool = false) {
    activeAttempt = nil
    stopCapture()
    task?.cancel()
    task = nil
    request = nil
    recognizer = nil
    let previous = previousAudioSetting
    previousAudioSetting = nil
    if let previous, canUseAudio(), !interrupted {
      let audio = AVAudioSession.sharedInstance()
      try? audio.setActive(false, options: .notifyOthersOnDeactivation)
      try? audio.setCategory(previous.0, mode: previous.1, options: previous.2)
    }
  }

  private func end(attempt: Int, error: String?, interrupted: Bool = false) {
    release(interrupted: interrupted)
    var event: [String: Any] = ["attempt": attempt]
    if let error { event["error"] = error }
    channel.invokeMethod("end", arguments: event)
  }
}

enum BanteraPracticeWords {
  static func tokenize(_ text: String, locale: String) -> [[String: Int]] {
    let tag = locale.replacingOccurrences(of: "_", with: "-").lowercased()
    let language: String
    if tag.hasPrefix("zh") || tag.hasPrefix("yue") {
      language = tag.contains("hk") || tag.contains("tw") || tag.contains("hant") || tag.hasPrefix("yue")
        ? "zh-Hant" : "zh-Hans"
    } else {
      language = String(tag.split(separator: "-").first ?? "")
    }
    let tokenizer = NLTokenizer(unit: .word)
    tokenizer.string = text
    tokenizer.setLanguage(NLLanguage(rawValue: language))
    var words: [[String: Int]] = []
    tokenizer.enumerateTokens(in: text.startIndex..<text.endIndex) { range, _ in
      if text[range].unicodeScalars.contains(where: { CharacterSet.alphanumerics.contains($0) }) {
        let span = NSRange(range, in: text)
        words.append(["start": span.location, "end": span.location + span.length])
      }
      return true
    }
    return words
  }
}

final class BanteraPhotoSaveBridge {
  private let channel: FlutterMethodChannel

  init(binaryMessenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: "bantera/photos", binaryMessenger: binaryMessenger)
    channel.setMethodCallHandler { call, result in
      guard call.method == "saveImage" else {
        result(FlutterMethodNotImplemented)
        return
      }
      guard let args = call.arguments as? [String: Any],
            let bytes = args["bytes"] as? FlutterStandardTypedData,
            bytes.data.count <= 20_000_000,
            UIImage(data: bytes.data) != nil else {
        result(FlutterError(code: "invalid_image", message: "Invalid progress image.", details: nil))
        return
      }
      let data = bytes.data
      let filename = data.count >= 2 && data[0] == 0xff && data[1] == 0xd8 ? "bantera-word-progress.jpg" : "bantera-word-progress.png"
      PHPhotoLibrary.requestAuthorization(for: .addOnly) { status in
        guard status == .authorized || status == .limited else {
          DispatchQueue.main.async {
            result(FlutterError(code: "permission_denied", message: "Allow adding photos in Settings.", details: nil))
          }
          return
        }
        PHPhotoLibrary.shared().performChanges({
          let request = PHAssetCreationRequest.forAsset()
          let options = PHAssetResourceCreationOptions()
          options.originalFilename = filename
          request.addResource(with: .photo, data: data, options: options)
        }) { success, error in
          DispatchQueue.main.async {
            if success { result(nil) }
            else { result(FlutterError(code: "save_failed", message: error?.localizedDescription, details: nil)) }
          }
        }
      }
    }
  }
}

final class BanteraPushNotificationsBridge {
  private let channel: FlutterMethodChannel
  private var cachedToken: String?
  private var pendingResults: [FlutterResult] = []
  private var initialNotification: [String: String]?

  init(
    binaryMessenger: FlutterBinaryMessenger,
    initialNotification: [String: String]?
  ) {
    self.initialNotification = initialNotification
    channel = FlutterMethodChannel(
      name: "bantera/push_notifications",
      binaryMessenger: binaryMessenger
    )
    channel.setMethodCallHandler(handle)
  }

  private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getCachedPushToken":
      result(tokenPayload())
    case "registerIfAuthorized":
      registerIfAuthorized(result: result)
    case "takeInitialNotification":
      result(initialNotification)
      initialNotification = nil
    case "requestAuthorizationAndRegister":
      requestAuthorizationAndRegister(result: result)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func registerIfAuthorized(result: @escaping FlutterResult) {
    UNUserNotificationCenter.current().getNotificationSettings { settings in
      DispatchQueue.main.async {
        switch settings.authorizationStatus {
        case .authorized, .provisional, .ephemeral:
          UIApplication.shared.registerForRemoteNotifications()
          if let payload = self.tokenPayload() {
            result(payload)
            return
          }
          self.pendingResults.append(result)
        default:
          result(nil)
        }
      }
    }
  }

  private func requestAuthorizationAndRegister(result: @escaping FlutterResult) {
    UNUserNotificationCenter.current().requestAuthorization(
      options: [.alert, .badge, .sound]
    ) { granted, error in
      DispatchQueue.main.async {
        if let error {
          result(
            FlutterError(
              code: "notification_authorization_failed",
              message: error.localizedDescription,
              details: nil
            )
          )
          return
        }

        guard granted else {
          result(nil)
          return
        }

        UIApplication.shared.registerForRemoteNotifications()
        if let payload = self.tokenPayload() {
          result(payload)
          return
        }

        self.pendingResults.append(result)
      }
    }
  }

  func handleRegisteredDeviceToken(_ deviceToken: Data) {
    cachedToken = deviceToken.map { String(format: "%02.2hhx", $0) }.joined()
    let results = pendingResults
    pendingResults.removeAll()
    for result in results {
      result(tokenPayload())
    }
  }

  func handleRegistrationFailure(_ error: Error) {
    let results = pendingResults
    pendingResults.removeAll()
    for result in results {
      result(FlutterError(
        code: "push_registration_failed",
        message: error.localizedDescription,
        details: nil
      ))
    }
  }

  func handleNotificationTap(_ payload: [String: String]) {
    channel.invokeMethod("notificationTapped", arguments: payload)
  }

  private func tokenPayload() -> [String: Any]? {
    guard let cachedToken, !cachedToken.isEmpty else {
      return nil
    }

    return [
      "token": cachedToken,
      "isSandbox": Self.isApnsSandboxEnvironment(),
    ]
  }

  static func isApnsSandboxEnvironment() -> Bool {
    if let environment = embeddedProvisioningApnsEnvironment() {
      return environment == "development"
    }

    #if DEBUG
    return true
    #else
    return false
    #endif
  }

  private static func embeddedProvisioningApnsEnvironment() -> String? {
    guard let url = Bundle.main.url(
      forResource: "embedded",
      withExtension: "mobileprovision"
    ), let data = try? Data(contentsOf: url) else {
      return nil
    }

    let profile = String(data: data, encoding: .isoLatin1)
      ?? String(data: data, encoding: .utf8)
    guard let profile else {
      return nil
    }

    let pattern = #"<key>aps-environment</key>\s*<string>([^<]+)</string>"#
    guard let regex = try? NSRegularExpression(pattern: pattern),
          let match = regex.firstMatch(
            in: profile,
            range: NSRange(profile.startIndex..., in: profile)
          ),
          let range = Range(match.range(at: 1), in: profile) else {
      return nil
    }

    return String(profile[range])
  }
}

/// Per-app cellular policy (`CTCellularData`) + `Network` path snapshot for Dart.
///
/// - `CTCellularData` must be driven on the **main** thread; reading or assigning
///   `cellularDataRestrictionDidUpdateNotifier` from a background queue often
///   leaves `restrictedState` stuck at `.restrictedStateUnknown` on recent iOS
///   (including iOS 26), so the notifier never resolves.
/// - When CT stays unknown, we combine a short main-thread poll with an
///   `NWPathMonitor` snapshot (Apple’s recommended reachability API) as a
///   fallback hint when classifying errors.
private final class BanteraNetworkReachabilityBridge {
  private let channel: FlutterMethodChannel

  private let cellularData = CTCellularData()

  init(binaryMessenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(
      name: "bantera/network_reachability",
      binaryMessenger: binaryMessenger
    )
    channel.setMethodCallHandler(handle)
  }

  private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getNetworkHints":
      getNetworkHints(result: result)
    case "getDeviceInfo":
      result(Self.deviceInfo())
    case "getCellularRestrictedState":
      getNetworkHints { payload in
        if let dict = payload as? [String: Any],
           let ct = dict["ctState"] as? String {
          result(ct)
        } else {
          result("unknown")
        }
      }
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private static func deviceInfo() -> [String: Any] {
    let device = UIDevice.current
    let idiom: String
    switch device.userInterfaceIdiom {
    case .phone:
      idiom = "phone"
    case .pad:
      idiom = "pad"
    case .tv:
      idiom = "tv"
    case .carPlay:
      idiom = "carPlay"
    case .mac:
      idiom = "mac"
    case .unspecified:
      idiom = "unspecified"
    @unknown default:
      idiom = "unknown"
    }

    return [
      "model": device.model,
      "localizedModel": device.localizedModel,
      "userInterfaceIdiom": idiom,
    ]
  }

  /// Full diagnostic payload for Dart (`ctState` + NWPathMonitor booleans).
  private func getNetworkHints(result: @escaping FlutterResult) {
    DispatchQueue.global(qos: .userInitiated).async { [weak self] in
      guard let self = self else {
        DispatchQueue.main.async { result(nil) }
        return
      }

      let nw = Self.snapshotNWPaths()
      BanteraNetworkReachabilityBridge.log(
        "NWPath snapshot: default=\(nw.defaultSatisfied) wifi=\(nw.wifiSatisfied) cellular=\(nw.cellularSatisfied)"
      )

      let sem = DispatchSemaphore(value: 0)
      var ctFinal = "unknown"

      DispatchQueue.main.async {
        self.resolveCTCellularPolicyOnMain { value in
          ctFinal = value
          sem.signal()
        }
      }

      _ = sem.wait(timeout: .now() + 2.8)

      BanteraNetworkReachabilityBridge.log("CTCellular final ctState=\(ctFinal)")

      DispatchQueue.main.async {
        result([
          "ctState": ctFinal,
          "nwDefaultSatisfied": nw.defaultSatisfied,
          "nwWifiSatisfied": nw.wifiSatisfied,
          "nwCellularSatisfied": nw.cellularSatisfied,
        ])
      }
    }
  }

  /// Runs on the main queue only. Polls `restrictedState` after assigning the notifier.
  private func resolveCTCellularPolicyOnMain(completion: @escaping (String) -> Void) {
    assert(Thread.isMainThread, "CTCellularData policy must be resolved on main")

    var finished = false
    let done: (String) -> Void = { value in
      guard !finished else { return }
      finished = true
      completion(value)
    }

    cellularData.cellularDataRestrictionDidUpdateNotifier = { state in
      let mapped = Self.mapRestrictedState(state)
      BanteraNetworkReachabilityBridge.log("cellularDataRestrictionDidUpdateNotifier mapped=\(mapped)")
      if mapped != "unknown" {
        done(mapped)
      }
    }

    let immediate = Self.mapRestrictedState(cellularData.restrictedState)
    BanteraNetworkReachabilityBridge.log("CTCellular immediate restrictedState=\(immediate)")

    if immediate != "unknown" {
      done(immediate)
      return
    }

    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [weak self] in
      guard let self = self, !finished else { return }
      let v = Self.mapRestrictedState(self.cellularData.restrictedState)
      BanteraNetworkReachabilityBridge.log("CTCellular t+0.2s restrictedState=\(v)")
      if v != "unknown" {
        done(v)
      }
    }

    DispatchQueue.main.asyncAfter(deadline: .now() + 1.7) { [weak self] in
      guard let self = self, !finished else { return }
      let v = Self.mapRestrictedState(self.cellularData.restrictedState)
      BanteraNetworkReachabilityBridge.log("CTCellular t+1.7s final restrictedState=\(v)")
      done(v)
    }
  }

  private struct NWSnapshot {
    let defaultSatisfied: Bool
    let wifiSatisfied: Bool
    let cellularSatisfied: Bool
  }

  /// Uses `NWPathMonitor` (Network framework) — Apple’s supported reachability surface on modern iOS.
  private static func snapshotNWPaths() -> NWSnapshot {
    let queue = DispatchQueue(label: "bantera.nw.path.snapshot")
    let defaultMon = NWPathMonitor()
    let wifiMon = NWPathMonitor(requiredInterfaceType: .wifi)
    let cellularMon = NWPathMonitor(requiredInterfaceType: .cellular)

    defaultMon.start(queue: queue)
    wifiMon.start(queue: queue)
    cellularMon.start(queue: queue)

    Thread.sleep(forTimeInterval: 0.04)

    let d = defaultMon.currentPath.status == .satisfied
    let w = wifiMon.currentPath.status == .satisfied
    let c = cellularMon.currentPath.status == .satisfied

    defaultMon.cancel()
    wifiMon.cancel()
    cellularMon.cancel()

    return NWSnapshot(defaultSatisfied: d, wifiSatisfied: w, cellularSatisfied: c)
  }

  private static func mapRestrictedState(_ state: CTCellularDataRestrictedState) -> String {
    switch state {
    case .restricted:
      return "restricted"
    case .notRestricted:
      return "notRestricted"
    case .restrictedStateUnknown:
      return "unknown"
    @unknown default:
      return "unknown"
    }
  }

  private static func log(_ message: String) {
    print("[BanteraNetwork] \(message)")
  }
}

@available(iOS 16.0, *)
enum PracticeVideoCover {
  static func jpeg(for url: URL) async throws -> Data? {
    let asset = AVURLAsset(url: url, options: [AVURLAssetPreferPreciseDurationAndTimingKey: true])
    guard let track = try await asset.loadTracks(withMediaType: .video).first else { return nil }
    let start = try await track.load(.timeRange).start
    let generator = AVAssetImageGenerator(asset: asset)
    generator.appliesPreferredTrackTransform = true
    generator.maximumSize = CGSize(width: 224, height: 224)
    generator.requestedTimeToleranceBefore = .zero
    generator.requestedTimeToleranceAfter = .zero
    // Advance in display order, including clips with variable frame rates.
    if let cursor = track.makeSampleCursor(presentationTimeStamp: start),
       cursor.stepInPresentationOrder(byCount: 1) == 1,
       let second = try? await generator.image(at: cursor.presentationTimeStamp) {
      return UIImage(cgImage: second.image).jpegData(compressionQuality: 0.8)
    }
    // Single-frame videos and containers without sample cursors.
    generator.requestedTimeToleranceAfter = .positiveInfinity
    let first = try await generator.image(at: start)
    return UIImage(cgImage: first.image).jpegData(compressionQuality: 0.8)
  }
}

private final class BanteraVideoProcessingBridge {
  private let channel: FlutterMethodChannel

  init(binaryMessenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(
      name: "bantera/video_processing",
      binaryMessenger: binaryMessenger
    )
    channel.setMethodCallHandler(handle)
    BanteraLegacySpeechRecognitionService.logSupportedLocales()
  }

  private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "practiceVideoCover":
      guard #available(iOS 16.0, *), let path = call.arguments as? String, !path.isEmpty else {
        result(nil)
        return
      }
      Task { @MainActor in
        let bytes = try? await PracticeVideoCover.jpeg(for: URL(fileURLWithPath: path))
        result(bytes.map { FlutterStandardTypedData(bytes: $0) })
      }
    case "supportsPracticeTranscription":
      let arguments = call.arguments as? [String: Any]
      let identifier = arguments?["localeIdentifier"] as? String ?? ""
      Task {
        var supported = false
        if #available(iOS 26.0, *), SpeechTranscriber.isAvailable {
          supported = await SpeechTranscriber.supportedLocale(equivalentTo: Locale(identifier: identifier)) != nil
        }
        if !supported {
          supported = BanteraLegacySpeechRecognitionService.supportsLocale(identifier)
        }
        let available = supported
        DispatchQueue.main.async { result(available) }
      }
    case "getSupportedTranscriptionLocales":
      handleGetSupportedTranscriptionLocales(result: result)
    case "prepareVideoForUpload", "prepareLocalPracticeVideo":
      handlePrepareVideoForUpload(call: call, result: result)
    case "transcribeRecordedAudio":
      handleTranscribeRecordedAudio(call: call, result: result)
    case "transcribeAudioForUpload":
      handleTranscribeAudioForUpload(call: call, result: result)
    case "ensureTranscriptionModelInstalled":
      handleEnsureTranscriptionModelInstalled(call: call, result: result)
    case "ensureRecordedAudioTranscriptionReady":
      handleEnsureRecordedAudioTranscriptionReady(call: call, result: result)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func handleGetSupportedTranscriptionLocales(result: @escaping FlutterResult) {
    if BanteraIosVersionRouting.useSpeechTranscriberRoutingPath {
      guard #available(iOS 26.0, *) else {
        result(BanteraVideoProcessingError.unsupportedIosVersion.flutterError)
        return
      }

      Task {
        let payload = await BanteraVideoPreparationService.supportedLocalePayload()
        print("[SpeechTranscriber, iOS 26+] Supported transcription locales (\(payload.count)):")
        for locale in payload {
          let id = locale["identifier"] as? String ?? "?"
          let name = locale["displayName"] as? String ?? "?"
          print("[SpeechTranscriber, iOS 26+]   \(id) — \(name)")
        }
        await BanteraTranslationService.logAllSupportedLanguages()
        DispatchQueue.main.async {
          result(payload)
        }
      }
    } else {
      let payload = BanteraLegacySpeechRecognitionService.supportedTranscriptionLocalePayload()
      print("[SFSpeechRecognizer] Supported transcription locales (\(payload.count)) (routing)")
      DispatchQueue.main.async {
        result(payload)
      }
    }
  }

  private func handlePrepareVideoForUpload(
    call: FlutterMethodCall,
    result: @escaping FlutterResult
  ) {
    guard BanteraIosVersionRouting.useSpeechTranscriberRoutingPath else {
      result(BanteraVideoProcessingError.unsupportedIosVersion.flutterError)
      return
    }
    guard #available(iOS 26.0, *) else {
      result(BanteraVideoProcessingError.unsupportedIosVersion.flutterError)
      return
    }

    guard
      let args = call.arguments as? [String: Any],
      let inputPath = args["inputPath"] as? String,
      let localeIdentifier = args["localeIdentifier"] as? String,
      !inputPath.isEmpty,
      !localeIdentifier.isEmpty
    else {
      result(BanteraVideoProcessingError.invalidArguments.flutterError)
      return
    }

    let local = call.method == "prepareLocalPracticeVideo"
    let progress = (args["progressId"] as? String).map { id in
      BanteraLocalVideoProgress { [channel] stage, seconds, duration in
        DispatchQueue.main.async {
          channel.invokeMethod("localVideoProgress", arguments: [
            "id": id, "stage": stage, "position": seconds, "duration": duration,
          ])
        }
      }
    }
    Task {
      do {
        let response = try await BanteraVideoPreparationService().prepareVideo(
          inputURL: URL(fileURLWithPath: inputPath),
          localeIdentifier: localeIdentifier,
          local: local,
          progress: progress
        )
        DispatchQueue.main.async {
          result(response)
        }
      } catch let error as BanteraVideoProcessingError {
        DispatchQueue.main.async {
          result(error.flutterError)
        }
      } catch {
        DispatchQueue.main.async {
          result(
            FlutterError(
              code: "video_processing_failed",
              message: error.localizedDescription,
              details: nil
            )
          )
        }
      }
    }
  }

  private func handleTranscribeRecordedAudio(
    call: FlutterMethodCall,
    result: @escaping FlutterResult
  ) {
    guard
      let args = call.arguments as? [String: Any],
      let inputPath = args["inputPath"] as? String,
      let localeIdentifier = args["localeIdentifier"] as? String,
      !inputPath.isEmpty,
      !localeIdentifier.isEmpty
    else {
      result(BanteraVideoProcessingError.invalidArguments.flutterError)
      return
    }

    // Default to the normal (auto-corrected) level so an older Flutter bridge that
    // omits the flag still gets a readable transcript; practice opts out explicitly.
    let allowAutoCorrection = (args["allowAutoCorrection"] as? Bool) ?? true

    Task {
      do {
        let inputURL = URL(fileURLWithPath: inputPath)
        let response: [String: Any]
        if !allowAutoCorrection,
           BanteraIosVersionRouting.useSpeechTranscriberRoutingPath,
           #available(iOS 26.0, *),
           let attempt = try await BanteraVideoPreparationService().transcribeRecordedAttemptIfSupported(
             inputURL: inputURL, localeIdentifier: localeIdentifier
           ) {
          response = attempt
        } else {
          response = try await BanteraLegacySpeechRecognitionService().transcribeRecordedAudio(
            inputURL: inputURL,
            localeIdentifier: localeIdentifier,
            allowAutoCorrection: allowAutoCorrection
          )
        }
        DispatchQueue.main.async {
          result(response)
        }
      } catch let error as BanteraVideoProcessingError {
        DispatchQueue.main.async {
          result(error.flutterError)
        }
      } catch {
        DispatchQueue.main.async {
          result(
            FlutterError(
              code: "video_processing_failed",
              message: error.localizedDescription,
              details: nil
            )
          )
        }
      }
    }
  }

  private func handleEnsureRecordedAudioTranscriptionReady(
    call: FlutterMethodCall,
    result: @escaping FlutterResult
  ) {
    guard
      let args = call.arguments as? [String: Any],
      let localeIdentifier = args["localeIdentifier"] as? String,
      !localeIdentifier.isEmpty
    else {
      result(BanteraVideoProcessingError.invalidArguments.flutterError)
      return
    }

    Task {
      do {
        if BanteraIosVersionRouting.useSpeechTranscriberRoutingPath {
          if #available(iOS 26.0, *) {
            try await BanteraVideoPreparationService().ensureTranscriptionModelInstalled(
              localeIdentifier: localeIdentifier
            )
          } else {
            try await BanteraLegacySpeechRecognitionService().ensureReady(
              localeIdentifier: localeIdentifier
            )
          }
        } else {
          try await BanteraLegacySpeechRecognitionService().ensureReady(
            localeIdentifier: localeIdentifier
          )
        }
        DispatchQueue.main.async {
          result(nil)
        }
      } catch let error as BanteraVideoProcessingError {
        DispatchQueue.main.async {
          result(error.flutterError)
        }
      } catch {
        DispatchQueue.main.async {
          result(
            FlutterError(
              code: "speech_unavailable",
              message: error.localizedDescription,
              details: nil
            )
          )
        }
      }
    }
  }
  private func handleTranscribeAudioForUpload(
    call: FlutterMethodCall,
    result: @escaping FlutterResult
  ) {
    guard BanteraIosVersionRouting.useSpeechTranscriberRoutingPath else {
      result(BanteraVideoProcessingError.unsupportedIosVersion.flutterError)
      return
    }
    guard #available(iOS 26.0, *) else {
      result(BanteraVideoProcessingError.unsupportedIosVersion.flutterError)
      return
    }

    guard
      let args = call.arguments as? [String: Any],
      let inputPath = args["inputPath"] as? String,
      let localeIdentifier = args["localeIdentifier"] as? String,
      !inputPath.isEmpty,
      !localeIdentifier.isEmpty
    else {
      result(BanteraVideoProcessingError.invalidArguments.flutterError)
      return
    }

    Task {
      do {
        let response = try await BanteraVideoPreparationService().transcribeAudioForUpload(
          inputURL: URL(fileURLWithPath: inputPath),
          localeIdentifier: localeIdentifier
        )
        DispatchQueue.main.async {
          result(response)
        }
      } catch let error as BanteraVideoProcessingError {
        DispatchQueue.main.async {
          result(error.flutterError)
        }
      } catch {
        DispatchQueue.main.async {
          result(
            FlutterError(
              code: "transcription_failed",
              message: error.localizedDescription,
              details: nil
            )
          )
        }
      }
    }
  }

  private func handleEnsureTranscriptionModelInstalled(
    call: FlutterMethodCall,
    result: @escaping FlutterResult
  ) {
    guard BanteraIosVersionRouting.useSpeechTranscriberRoutingPath else {
      result(BanteraVideoProcessingError.unsupportedIosVersion.flutterError)
      return
    }
    guard #available(iOS 26.0, *) else {
      result(BanteraVideoProcessingError.unsupportedIosVersion.flutterError)
      return
    }

    guard
      let args = call.arguments as? [String: Any],
      let localeIdentifier = args["localeIdentifier"] as? String,
      !localeIdentifier.isEmpty
    else {
      result(BanteraVideoProcessingError.invalidArguments.flutterError)
      return
    }

    Task {
      do {
        try await BanteraVideoPreparationService().ensureTranscriptionModelInstalled(
          localeIdentifier: localeIdentifier
        )
        DispatchQueue.main.async {
          result(nil)
        }
      } catch let error as BanteraVideoProcessingError {
        DispatchQueue.main.async {
          result(error.flutterError)
        }
      } catch {
        DispatchQueue.main.async {
          result(
            FlutterError(
              code: "speech_model_prepare_failed",
              message: error.localizedDescription,
              details: nil
            )
          )
        }
      }
    }
  }
}

private final class BanteraTranslationBridge {
  private let channel: FlutterMethodChannel

  init(binaryMessenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(
      name: "bantera/translation",
      binaryMessenger: binaryMessenger
    )
    channel.setMethodCallHandler(handle)
  }

  private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getSupportedTranslationLocales":
      handleGetSupportedTranslationLocales(call: call, result: result)
    case "getAllSupportedTranslationLocales":
      handleGetAllSupportedTranslationLocales(result: result)
    case "cancelTranslation":
      guard #available(iOS 18.0, *),
            let args = call.arguments as? [String: Any],
            let requestId = args["requestId"] as? String else { result(nil); return }
      BanteraLegacyTranslationCoordinator.cancel(requestId: requestId) { result(nil) }
    case "prepareTranslationAssets":
      handlePrepareTranslationAssets(call: call, result: result)
    case "translateTranscriptCues":
      handleTranslateTranscriptCues(call: call, result: result)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func handleGetSupportedTranslationLocales(
    call: FlutterMethodCall,
    result: @escaping FlutterResult
  ) {
    guard BanteraIosVersionRouting.useTranslationFrameworkRoutingPath else {
      result([])
      return
    }
    guard #available(iOS 18.0, *) else {
      result([])
      return
    }

    guard
      let args = call.arguments as? [String: Any],
      let sourceLocaleIdentifier = args["sourceLocaleIdentifier"] as? String,
      !sourceLocaleIdentifier.isEmpty
    else {
      result(BanteraTranslationError.invalidArguments.flutterError)
      return
    }

    Task { @MainActor in
      let payload = await BanteraLegacyTranslationCoordinator.supportedLocalesPayload(
        excluding: sourceLocaleIdentifier
      )
      result(payload)
    }
  }

  private func handleGetAllSupportedTranslationLocales(result: @escaping FlutterResult) {
    guard BanteraIosVersionRouting.useTranslationFrameworkRoutingPath else {
      result([])
      return
    }
    guard #available(iOS 18.0, *) else {
      result([])
      return
    }

    let payload = BanteraLegacyTranslationCoordinator.allLocalesPayload()
    print("[Translation framework, iOS 18+] All supported translation locales (\(payload.count)):")
    for locale in payload {
      let id = locale["identifier"] as? String ?? "?"
      let name = locale["displayName"] as? String ?? "?"
      print("[Translation framework, iOS 18+]   \(id) — \(name)")
    }
    result(payload)

    // Log-only: print Live Translation (LanguageAvailability) language list for comparison.
    // Not used for actual translation.
    if BanteraIosVersionRouting.useSpeechTranscriberRoutingPath {
      if #available(iOS 26.0, *) {
        Task {
          let availability = LanguageAvailability()
          let languages = await availability.supportedLanguages
          let displayLocale = Locale.current
          let sorted = languages
            .map { $0.minimalIdentifier }
            .sorted { $0.localizedCaseInsensitiveCompare($1) == .orderedAscending }
          print("[Live Translation, iOS 26+] Supported languages (\(sorted.count)):")
          for id in sorted {
            let name = displayLocale.localizedString(forIdentifier: id) ?? id
            print("[Live Translation, iOS 26+]   \(id) — \(name)")
          }
        }
      }
    }
  }

  private func handlePrepareTranslationAssets(
    call: FlutterMethodCall,
    result: @escaping FlutterResult
  ) {
    guard BanteraIosVersionRouting.useTranslationFrameworkRoutingPath else {
      result(BanteraTranslationError.unsupportedIosVersion.flutterError)
      return
    }
    guard #available(iOS 18.0, *) else {
      result(BanteraTranslationError.unsupportedIosVersion.flutterError)
      return
    }

    guard
      let args = call.arguments as? [String: Any],
      let sourceLocaleIdentifier = args["sourceLocaleIdentifier"] as? String,
      let targetLocaleIdentifier = args["targetLocaleIdentifier"] as? String,
      !sourceLocaleIdentifier.isEmpty,
      !targetLocaleIdentifier.isEmpty
    else {
      result(BanteraTranslationError.invalidArguments.flutterError)
      return
    }

    BanteraLegacyTranslationCoordinator.translate(
      cues: [],
      sourceLocaleIdentifier: sourceLocaleIdentifier,
      targetLocaleIdentifier: targetLocaleIdentifier,
      prepareOnly: true,
      requestId: args["requestId"] as? String
    ) { outcome in
      DispatchQueue.main.async {
        switch outcome {
        case .success: result(nil)
        case .failure(let error):
          result((error as? BanteraTranslationError)?.flutterError
            ?? FlutterError(code: "translation_failed", message: "Translation could not be prepared.", details: nil))
        }
      }
    }
  }

  private func handleTranslateTranscriptCues(
    call: FlutterMethodCall,
    result: @escaping FlutterResult
  ) {
    guard BanteraIosVersionRouting.useTranslationFrameworkRoutingPath else {
      result(BanteraTranslationError.unsupportedIosVersion.flutterError)
      return
    }
    guard #available(iOS 18.0, *) else {
      result(BanteraTranslationError.unsupportedIosVersion.flutterError)
      return
    }

    guard
      let args = call.arguments as? [String: Any],
      let sourceLocaleIdentifier = args["sourceLocaleIdentifier"] as? String,
      let targetLocaleIdentifier = args["targetLocaleIdentifier"] as? String,
      let rawCues = args["cues"] as? [[String: Any]],
      !sourceLocaleIdentifier.isEmpty,
      !targetLocaleIdentifier.isEmpty
    else {
      result(BanteraTranslationError.invalidArguments.flutterError)
      return
    }

    let cues = rawCues.compactMap { BanteraLegacyTranslationCoordinator.CueInput(dictionary: $0) }
    BanteraLegacyTranslationCoordinator.translate(
      cues: cues,
      sourceLocaleIdentifier: sourceLocaleIdentifier,
      targetLocaleIdentifier: targetLocaleIdentifier,
      requestId: args["requestId"] as? String
    ) { legacyResult in
      DispatchQueue.main.async {
        switch legacyResult {
        case .success(let outputs):
          result(outputs.map(\.dictionary))
        case .failure(let error):
          if let bantera = error as? BanteraTranslationError {
            result(bantera.flutterError)
          } else {
            result(
              FlutterError(
                code: "translation_failed",
                message: error.localizedDescription,
                details: nil
              )
            )
          }
        }
      }
    }
  }
}

@available(iOS 26.0, *)
private final class BanteraTranslationService {
  struct TranslationCueInput {
    let id: String
    let text: String

    init?(dictionary: [String: Any]) {
      let id = dictionary["id"] as? String ?? ""
      let text = dictionary["text"] as? String ?? ""
      if id.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
        text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
        return nil
      }

      self.id = id
      self.text = text
    }
  }

  struct TranslationCueOutput {
    let id: String
    let translatedText: String

    var dictionary: [String: Any] {
      [
        "id": id,
        "translatedText": translatedText,
      ]
    }
  }

  private struct CueChunk {
    let cueIDs: [String]
    let sourceText: String
  }

  private let maxCuesPerChunk = 8
  private let maxCharactersPerChunk = 1200

  static func logAllSupportedLanguages() async {
    guard #available(iOS 26.0, *) else { return }
    let availability = LanguageAvailability()
    let languages = await availability.supportedLanguages
    let displayLocale = Locale.current
    let sorted = languages.sorted {
      let l = displayLocale.localizedString(forIdentifier: $0.minimalIdentifier) ?? $0.minimalIdentifier
      let r = displayLocale.localizedString(forIdentifier: $1.minimalIdentifier) ?? $1.minimalIdentifier
      return l.localizedCaseInsensitiveCompare(r) == .orderedAscending
    }
    print("[Translation framework, iOS 18+] iOS built-in translation supported languages (\(sorted.count)):")
    for lang in sorted {
      let id = lang.minimalIdentifier
      let name = displayLocale.localizedString(forIdentifier: id) ?? id
      print("[Translation framework, iOS 18+]   \(id) — \(name)")
    }
  }

  /// Returns all iOS built-in translation locales as a Flutter-ready payload.
  /// Does not require a source locale — suitable for native-language pickers.
  @available(iOS 26.0, *)
  static func allSupportedLanguagePayload() async -> [[String: Any]] {
    let availability = LanguageAvailability()
    let languages = await availability.supportedLanguages
    let displayLocale = Locale.current
    return languages.map { lang in
      let id = lang.minimalIdentifier
      let name = displayLocale.localizedString(forIdentifier: id) ?? id
      return ["identifier": id, "displayName": name, "isInstalled": true] as [String: Any]
    }
  }

  static func supportedTargetLocalePayload(
    sourceLocaleIdentifier: String
  ) async throws -> [[String: Any]] {
    let normalizedSource = Self.normalizeIdentifier(sourceLocaleIdentifier)
    let availability = LanguageAvailability()
    let supportedLanguages = await availability.supportedLanguages
    let sourceLanguage = Locale.Language(identifier: normalizedSource)
    let displayLocale = Locale.current

    var payload: [[String: Any]] = []

    for target in supportedLanguages {
      if target.minimalIdentifier == sourceLanguage.minimalIdentifier {
        continue
      }

      let status = await availability.status(from: sourceLanguage, to: target)
      guard status == .installed || status == .supported else {
        continue
      }

      let identifier = target.minimalIdentifier
      payload.append([
        "identifier": identifier,
        "displayName": displayLocale.localizedString(forIdentifier: identifier) ?? identifier,
        "isInstalled": status == .installed,
      ])
    }

    return payload.sorted {
      let left = ($0["displayName"] as? String) ?? ""
      let right = ($1["displayName"] as? String) ?? ""
      return left.localizedCaseInsensitiveCompare(right) == .orderedAscending
    }
  }

  func translate(
    cues: [TranslationCueInput],
    sourceLocaleIdentifier: String,
    targetLocaleIdentifier: String
  ) async throws -> [TranslationCueOutput] {
    if cues.isEmpty {
      return []
    }

    let normalizedSource = Self.normalizeIdentifier(sourceLocaleIdentifier)
    let normalizedTarget = Self.normalizeIdentifier(targetLocaleIdentifier)
    let sourceLanguage = Locale.Language(identifier: normalizedSource)
    let targetLanguage = Locale.Language(identifier: normalizedTarget)

    if sourceLanguage.minimalIdentifier == targetLanguage.minimalIdentifier {
      return cues.map {
        TranslationCueOutput(id: $0.id, translatedText: Self.cleanText($0.text))
      }
    }

    let availability = LanguageAvailability()
    let status = await availability.status(from: sourceLanguage, to: targetLanguage)
    if status == .installed {
      // Ready to translate.
    } else if status == .supported {
      throw BanteraTranslationError.translationAssetsNotInstalled(
        source: normalizedSource,
        target: normalizedTarget
      )
    } else {
      throw BanteraTranslationError.unsupportedLanguagePair(
        source: normalizedSource,
        target: normalizedTarget
      )
    }

    let session = TranslationSession(installedSource: sourceLanguage, target: targetLanguage)
    return try await translate(cues: cues, session: session)
  }

  private func translate(
    cues: [TranslationCueInput],
    session: TranslationSession
  ) async throws -> [TranslationCueOutput] {
    var translatedByCueID: [String: String] = [:]
    let chunks = makeChunks(from: cues)

    for chunk in chunks {
      do {
        let response = try await session.translate(chunk.sourceText)
        let extracted = extractChunkTranslations(
          translatedText: response.targetText,
          cueIDs: chunk.cueIDs
        )
        for cueID in chunk.cueIDs {
          if let translated = extracted[cueID] {
            translatedByCueID[cueID] = Self.cleanText(translated)
          }
        }
      } catch {
        continue
      }
    }

    for cue in cues {
      if translatedByCueID[cue.id] != nil {
        continue
      }

      do {
        let response = try await session.translate(cue.text)
        translatedByCueID[cue.id] = Self.cleanText(response.targetText)
      } catch {
        throw BanteraTranslationError.translationFailed(
          "Bantera could not translate this cue on your iPhone."
        )
      }
    }

    return cues.map { cue in
      TranslationCueOutput(
        id: cue.id,
        translatedText: translatedByCueID[cue.id] ?? ""
      )
    }
  }

  private func makeChunks(from cues: [TranslationCueInput]) -> [CueChunk] {
    var chunks: [CueChunk] = []
    var currentCues: [TranslationCueInput] = []
    var currentCharacters = 0

    for cue in cues {
      let estimated = cue.text.count + 2 * markerStart(for: cue.id).count + 8
      let wouldExceed = !currentCues.isEmpty && (
        currentCues.count >= maxCuesPerChunk || (currentCharacters + estimated) > maxCharactersPerChunk
      )

      if wouldExceed {
        chunks.append(buildChunk(from: currentCues))
        currentCues = []
        currentCharacters = 0
      }

      currentCues.append(cue)
      currentCharacters += estimated
    }

    if !currentCues.isEmpty {
      chunks.append(buildChunk(from: currentCues))
    }

    return chunks
  }

  private func buildChunk(from cues: [TranslationCueInput]) -> CueChunk {
    let cueIDs = cues.map(\.id)
    let sourceText = cues.map { cue in
      let start = markerStart(for: cue.id)
      let end = markerEnd(for: cue.id)
      return "\(start)\n\(cue.text)\n\(end)"
    }
    .joined(separator: "\n")

    return CueChunk(cueIDs: cueIDs, sourceText: sourceText)
  }

  private func markerStart(for cueID: String) -> String {
    "[[[BANTERA:\(cueID)]]]"
  }

  private func markerEnd(for cueID: String) -> String {
    "[[[/BANTERA:\(cueID)]]]"
  }

  private func extractChunkTranslations(
    translatedText: String,
    cueIDs: [String]
  ) -> [String: String] {
    var output: [String: String] = [:]

    for cueID in cueIDs {
      let startMarker = markerStart(for: cueID)
      let endMarker = markerEnd(for: cueID)
      guard let startRange = translatedText.range(of: startMarker) else {
        continue
      }
      guard
        let endRange = translatedText.range(
          of: endMarker,
          range: startRange.upperBound..<translatedText.endIndex
        )
      else {
        continue
      }

      let between = translatedText[startRange.upperBound..<endRange.lowerBound]
      output[cueID] = String(between).trimmingCharacters(in: .whitespacesAndNewlines)
    }

    return output
  }

  private static func cleanText(_ text: String) -> String {
    text
      .replacingOccurrences(of: "\r\n", with: "\n")
      .replacingOccurrences(of: "\r", with: "\n")
      .split(separator: "\n")
      .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
      .filter { !$0.isEmpty }
      .joined(separator: "\n")
      .trimmingCharacters(in: .whitespacesAndNewlines)
  }

  private static func normalizeIdentifier(_ identifier: String) -> String {
    identifier
      .trimmingCharacters(in: .whitespacesAndNewlines)
      .replacingOccurrences(of: "_", with: "-")
  }
}

private enum BanteraVideoProcessingError: LocalizedError {
  case unsupportedIosVersion
  case invalidArguments
  case speechUnavailable
  case speechAuthorizationDenied
  case speechAuthorizationRestricted
  case unsupportedLocale(String)
  case noAudioTrack
  case transcriptionFailed(String)
  case exportFailed(String)
  case fileAccessFailed(String)

  var errorDescription: String? {
    switch self {
    case .unsupportedIosVersion:
      return "Video transcription requires iOS 26 or later."
    case .invalidArguments:
      return "The selected video could not be prepared."
    case .speechUnavailable:
      return "Speech transcription is not available on this iPhone."
    case .speechAuthorizationDenied:
      return "Speech Recognition access is turned off for Bantera."
    case .speechAuthorizationRestricted:
      return "Speech Recognition is restricted on this iPhone."
    case let .unsupportedLocale(identifier):
      return "The selected language (\(identifier)) is not available for transcription."
    case .noAudioTrack:
      return "The selected video does not contain an audio track."
    case let .transcriptionFailed(message):
      return message
    case let .exportFailed(message):
      return message
    case let .fileAccessFailed(message):
      return message
    }
  }

  var code: String {
    switch self {
    case .unsupportedIosVersion:
      return "unsupported_ios_version"
    case .invalidArguments:
      return "invalid_arguments"
    case .speechUnavailable:
      return "speech_unavailable"
    case .speechAuthorizationDenied:
      return "speech_authorization_denied"
    case .speechAuthorizationRestricted:
      return "speech_authorization_restricted"
    case .unsupportedLocale:
      return "unsupported_locale"
    case .noAudioTrack:
      return "no_audio_track"
    case .transcriptionFailed:
      return "transcription_failed"
    case .exportFailed:
      return "export_failed"
    case .fileAccessFailed:
      return "file_access_failed"
    }
  }

  var flutterError: FlutterError {
    FlutterError(code: code, message: errorDescription, details: nil)
  }
}

/// Only finalized SpeechTranscriber passages are appended. Tentative hypotheses
/// are revisions, not extra speech; silence never ends the saved audio file.
@available(iOS 26.0, *)
struct BanteraFinalSpeechTranscript {
  private var passages: [String] = []
  private(set) var segments: [[String: Any]] = []

  mutating func receive(_ attributedText: AttributedString, isFinal: Bool) {
    guard isFinal else { return }
    let text = String(attributedText.characters).trimmingCharacters(in: .whitespacesAndNewlines)
    guard !text.isEmpty else { return }
    passages.append(text)
    for run in attributedText.runs {
      let word = String(attributedText[run.range].characters)
        .trimmingCharacters(in: .whitespacesAndNewlines)
      guard !word.isEmpty else { continue }
      let confidence = run[AttributeScopes.SpeechAttributes.ConfidenceAttribute.self] ?? 0
      segments.append(["text": word, "confidence": confidence])
    }
  }

  var text: String { passages.joined(separator: " ") }
}

private final class BanteraLegacySpeechRecognitionService {
  static func logSupportedLocales() {
    let supported = SFSpeechRecognizer.supportedLocales().sorted {
      localizedName(for: $0) < localizedName(for: $1)
    }

    print("[SFSpeechRecognizer, iOS 10+] Supported locales (\(supported.count)):")
    for locale in supported {
      print("[SFSpeechRecognizer, iOS 10+]   \(bcp47Identifier(for: locale)) — \(localizedName(for: locale))")
    }
  }

  /// Flutter payload aligned with `SpeechTranscriber` locale entries (`identifier`, `displayName`, `isInstalled`).
  static func supportedTranscriptionLocalePayload() -> [[String: Any]] {
    let supported = SFSpeechRecognizer.supportedLocales().sorted {
      localizedName(for: $0) < localizedName(for: $1)
    }
    return supported.map { locale in
      [
        "identifier": bcp47Identifier(for: locale),
        "displayName": localizedName(for: locale),
        "isInstalled": true,
      ]
    }
  }

  func ensureReady(localeIdentifier: String) async throws {
    try await ensureSpeechAuthorization()
    let resolved = try Self.resolveRecognizer(localeIdentifier: localeIdentifier)
    guard resolved.recognizer.isAvailable else {
      throw BanteraVideoProcessingError.speechUnavailable
    }
  }

  /// Per-word recognition output plus the engine path that produced it.
  private struct TranscriptionOutcome {
    let text: String
    let segments: [[String: Any]]
    let onDevice: Bool
  }

  /// - Parameter allowAutoCorrection: `true` (chat DMs / group messages) lets Apple's
  ///   network language model smooth the speaker's wording so the reader can understand
  ///   them — the normal, default transcription level. `false` (practice / cue play) keeps
  ///   an HONEST transcript that preserves the learner's actual pronunciation mistakes.
  func transcribeRecordedAudio(
    inputURL: URL,
    localeIdentifier: String,
    allowAutoCorrection: Bool
  ) async throws -> [String: Any] {
    try await ensureSpeechAuthorization()
    let resolved = try Self.resolveRecognizer(localeIdentifier: localeIdentifier)
    guard resolved.recognizer.isAvailable else {
      throw BanteraVideoProcessingError.speechUnavailable
    }

    let outcome = try await transcribe(
      url: inputURL,
      recognizer: resolved.recognizer,
      allowAutoCorrection: allowAutoCorrection
    )
    let text = outcome.text.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !text.isEmpty else {
      throw BanteraVideoProcessingError.transcriptionFailed(
        "No transcript could be generated. Check that the audio matches the chosen language."
      )
    }

    return [
      "transcriptText": text,
      "transcriptLanguage": Self.bcp47Identifier(for: resolved.locale),
      "transcriptLanguageCode": Self.languageCode(for: resolved.locale),
      // Per-word confidence + which engine produced it, so the comparison layer can
      // flag words the recognizer was unsure about instead of scoring them correct.
      "segments": outcome.segments,
      "recognitionMode": outcome.onDevice ? "onDevice" : "network",
    ]
  }

  private func ensureSpeechAuthorization() async throws {
    let status = await requestSpeechAuthorization()
    switch status {
    case .authorized:
      return
    case .denied:
      throw BanteraVideoProcessingError.speechAuthorizationDenied
    case .restricted:
      throw BanteraVideoProcessingError.speechAuthorizationRestricted
    case .notDetermined:
      throw BanteraVideoProcessingError.speechAuthorizationDenied
    @unknown default:
      throw BanteraVideoProcessingError.speechUnavailable
    }
  }

  private func requestSpeechAuthorization() async -> SFSpeechRecognizerAuthorizationStatus {
    await withCheckedContinuation { continuation in
      SFSpeechRecognizer.requestAuthorization { status in
        continuation.resume(returning: status)
      }
    }
  }

  static func supportsLocale(_ identifier: String) -> Bool {
    let normalized = normalizeIdentifier(identifier)
    return SFSpeechRecognizer.supportedLocales().contains {
      normalizeIdentifier(bcp47Identifier(for: $0)) == normalized ||
        languageCode(for: $0) == languageCode(fromIdentifier: identifier)
    }
  }

  fileprivate static func resolveRecognizer(localeIdentifier: String) throws -> (
    locale: Locale,
    recognizer: SFSpeechRecognizer
  ) {
    let normalizedIdentifier = Self.normalizeIdentifier(localeIdentifier)
    let supportedLocales = SFSpeechRecognizer.supportedLocales()

    let locale = supportedLocales.first {
      Self.normalizeIdentifier(Self.bcp47Identifier(for: $0)) == normalizedIdentifier ||
        Self.normalizeIdentifier($0.identifier) == normalizedIdentifier
    } ?? supportedLocales.first {
      Self.languageCode(for: $0) == Self.languageCode(fromIdentifier: localeIdentifier)
    }

    guard let locale, let recognizer = SFSpeechRecognizer(locale: locale) else {
      throw BanteraVideoProcessingError.unsupportedLocale(localeIdentifier)
    }

    return (locale, recognizer)
  }

  /// Auto-correction policy, keyed on the caller's intent:
  ///
  /// - `allowAutoCorrection == true` (chat DMs / group messages): use the default
  ///   recognizer path so Apple's network language model can smooth the speaker's
  ///   wording — readers need to understand what the other person said.
  /// - `allowAutoCorrection == false` (practice / cue play): when the locale has an
  ///   on-device model, transcribe strictly on-device. The network recognizer applies
  ///   heavier language-model "smoothing" that snaps a learner's mistakes back to the
  ///   expected words, so for an honest transcript we deliberately do NOT fall back to
  ///   it when on-device is available.
  ///
  /// Locales without an on-device model always use the network recognizer regardless,
  /// and the result is tagged so the caller can treat it as lower fidelity.
  private func transcribe(
    url: URL,
    recognizer: SFSpeechRecognizer,
    allowAutoCorrection: Bool
  ) async throws -> TranscriptionOutcome {
    let requiresOnDeviceRecognition =
      allowAutoCorrection ? false : recognizer.supportsOnDeviceRecognition
    return try await transcribe(
      url: url,
      recognizer: recognizer,
      requiresOnDeviceRecognition: requiresOnDeviceRecognition
    )
  }

  private func transcribe(
    url: URL,
    recognizer: SFSpeechRecognizer,
    requiresOnDeviceRecognition: Bool
  ) async throws -> TranscriptionOutcome {
    try await withCheckedThrowingContinuation { continuation in
      let request = SFSpeechURLRecognitionRequest(url: url)
      // The compatibility engine has no dependable utterance-boundary signal in
      // partial results. Never concatenate its cumulative/revised hypotheses.
      request.shouldReportPartialResults = false
      request.requiresOnDeviceRecognition = requiresOnDeviceRecognition

      let lock = NSLock()
      var didResume = false

      func finish(_ result: Result<TranscriptionOutcome, Error>) {
        lock.lock()
        defer { lock.unlock() }
        guard !didResume else { return }
        didResume = true
        switch result {
        case let .success(outcome):
          continuation.resume(returning: outcome)
        case let .failure(error):
          continuation.resume(throwing: error)
        }
      }

      _ = recognizer.recognitionTask(with: request) { result, error in
        if let error {
          finish(.failure(BanteraVideoProcessingError.transcriptionFailed(error.localizedDescription)))
          return
        }

        guard let result else { return }
        let best = result.bestTranscription
        let segments = best.segments.map { segment -> [String: Any] in
          ["text": segment.substring, "confidence": Double(segment.confidence)]
        }
        let outcome = TranscriptionOutcome(
          text: best.formattedString,
          segments: segments,
          onDevice: requiresOnDeviceRecognition
        )
        if result.isFinal { finish(.success(outcome)) }
      }
    }
  }

  private static func normalizeIdentifier(_ identifier: String) -> String {
    identifier
      .trimmingCharacters(in: .whitespacesAndNewlines)
      .replacingOccurrences(of: "_", with: "-")
      .lowercased()
  }

  private static func bcp47Identifier(for locale: Locale) -> String {
    normalizeIdentifier(locale.identifier)
  }

  private static func languageCode(for locale: Locale) -> String {
    if #available(iOS 16.0, *) {
      return locale.language.languageCode?.identifier.lowercased() ?? "und"
    }

    return locale.languageCode?.lowercased() ?? "und"
  }

  private static func languageCode(fromIdentifier identifier: String) -> String {
    normalizeIdentifier(identifier)
      .split(separator: "-")
      .first
      .map(String.init) ?? "und"
  }

  private static func localizedName(for locale: Locale) -> String {
    Locale.current.localizedString(forIdentifier: bcp47Identifier(for: locale))
      ?? locale.localizedString(forIdentifier: locale.identifier)
      ?? bcp47Identifier(for: locale)
  }
}

/// File conversion must use the pull-input API: the buffer-to-buffer overload
/// raises an Objective-C exception when sample rates differ (not a Swift Error).
/// Feed each source frame once and drain the resampler through end-of-stream.
enum BanteraTranscriptionAudioConverter {
  static func convert(from sourceURL: URL, to targetFormat: AVAudioFormat) throws -> URL {
    let source = try AVAudioFile(forReading: sourceURL)
    let sourceFormat = source.processingFormat
    guard sourceFormat.sampleRate > 0, targetFormat.sampleRate > 0,
          let converter = AVAudioConverter(from: sourceFormat, to: targetFormat),
          let output = AVAudioPCMBuffer(pcmFormat: targetFormat, frameCapacity: 4096) else {
      throw NSError(domain: "BanteraAudioConversion", code: 1)
    }
    let url = FileManager.default.temporaryDirectory
      .appendingPathComponent("bantera_audio_\(UUID().uuidString).caf")
    var succeeded = false
    defer { if !succeeded { try? FileManager.default.removeItem(at: url) } }
    let destination = try AVAudioFile(forWriting: url, settings: targetFormat.settings,
      commonFormat: targetFormat.commonFormat, interleaved: targetFormat.isInterleaved)
    var readError: Error?
    var totalFrames: Int64 = 0
    while true {
      var conversionError: NSError?
      let status = converter.convert(to: output, error: &conversionError) { requested, inputStatus in
        guard source.framePosition < source.length else {
          inputStatus.pointee = .endOfStream
          return nil
        }
        let count = AVAudioFrameCount(min(Int64(max(1, requested)), source.length - source.framePosition))
        guard let input = AVAudioPCMBuffer(pcmFormat: sourceFormat, frameCapacity: count) else {
          readError = NSError(domain: "BanteraAudioConversion", code: 2)
          inputStatus.pointee = .endOfStream
          return nil
        }
        do {
          try source.read(into: input, frameCount: count)
          guard input.frameLength > 0 else {
            inputStatus.pointee = .endOfStream
            return nil
          }
          inputStatus.pointee = .haveData
          return input
        } catch {
          readError = error
          inputStatus.pointee = .endOfStream
          return nil
        }
      }
      if let readError { throw readError }
      if let conversionError { throw conversionError }
      if status == .error { throw NSError(domain: "BanteraAudioConversion", code: 3) }
      if output.frameLength > 0 {
        try destination.write(from: output)
        totalFrames += Int64(output.frameLength)
      }
      if status == .endOfStream { break }
      // A file source never waits for future input. Avoid spinning on a broken file.
      if status == .inputRanDry && output.frameLength == 0 {
        throw NSError(domain: "BanteraAudioConversion", code: 4)
      }
    }
    guard totalFrames > 0 else { throw NSError(domain: "BanteraAudioConversion", code: 5) }
    succeeded = true
    return url
  }
}

/// One instance per local video. Extraction and speech analysis run in sequence.
/// Throttle audio buffers before crossing the platform channel.
final class BanteraLocalVideoProgress {
  private let emit: (String, Double, Double) -> Void
  private var stage = ""
  private var lastPosition = -1.0
  private var lastUpdate = 0.0

  init(emit: @escaping (String, Double, Double) -> Void) {
    self.emit = emit
  }

  func report(_ next: String, seconds: Double, duration: Double,
              now: Double = ProcessInfo.processInfo.systemUptime) {
    guard duration.isFinite, duration > 0, seconds.isFinite, seconds >= 0 else { return }
    let position = min(seconds, duration)
    if stage == next {
      guard position > lastPosition,
            position == duration || now - lastUpdate >= 0.3 else { return }
    }
    stage = next
    lastUpdate = now
    lastPosition = position
    emit(stage, position, duration)
  }
}

@available(iOS 26.0, *)
private final class BanteraVideoPreparationService {
  /// Practice uses final passages from the on-device file analyzer on supported
  /// devices/locales. Do not silently substitute another dialect or engine after
  /// transcription starts, or score a partial result after a processing error.
  func transcribeRecordedAttemptIfSupported(
    inputURL: URL,
    localeIdentifier: String
  ) async throws -> [String: Any]? {
    guard SpeechTranscriber.isAvailable,
          let locale = await SpeechTranscriber.supportedLocale(
            equivalentTo: Locale(identifier: localeIdentifier)
          ) else { return nil }
    let transcript = try await transcribeAudioFile(
      at: inputURL, locale: locale, recordedAttempt: true
    )
    return [
      "transcriptText": transcript.text,
      "transcriptLanguage": transcript.localeIdentifier,
      "transcriptLanguageCode": transcript.languageCode,
      "segments": transcript.segments,
      "recognitionMode": "onDevice",
    ]
  }

  func transcribeAudioForUpload(
    inputURL: URL,
    localeIdentifier: String
  ) async throws -> [String: Any] {
    let locale = try await resolveLocale(identifier: localeIdentifier)
    let asset = AVAsset(url: inputURL)
    // Use transcribe(asset:locale:) so the audio is extracted to Linear PCM
    // before being passed to SpeechTranscriber (same path as prepareVideoForUpload).
    let transcript = try await transcribe(asset: asset, locale: locale)

    return [
      "transcriptText": transcript.text,
      "transcriptLanguage": transcript.localeIdentifier,
      "transcriptLanguageCode": transcript.languageCode,
      "transcriptCues": transcript.cues.map(\.dictionary),
    ]
  }

  func prepareVideo(
    inputURL: URL,
    localeIdentifier: String,
    local: Bool,
    progress: BanteraLocalVideoProgress?
  ) async throws -> [String: Any] {
    let inputAsset = AVAsset(url: inputURL)
    let locale = try await resolveLocale(identifier: localeIdentifier)
    let transcript = try await transcribe(asset: inputAsset, locale: locale, progress: progress)
    // Local playback uses the Photos picker file directly. The repository
    // makes its own durable copy. Only uploads need an optimized export.
    let preparedOutput: PreparedOutput
    if local {
      preparedOutput = PreparedOutput(url: inputURL, shouldDeleteAfterUse: false)
    } else {
      preparedOutput = try await exportUploadVideo(from: inputURL, asset: inputAsset)
    }
    let metadata = try videoMetadata(for: AVAsset(url: preparedOutput.url), url: preparedOutput.url)

    return [
      "outputPath": preparedOutput.url.path,
      "fileName": preparedOutput.url.lastPathComponent,
      "transcriptText": transcript.text,
      "transcriptLanguage": transcript.localeIdentifier,
      "transcriptLanguageCode": transcript.languageCode,
      "transcriptCues": transcript.cues.map(\.dictionary),
      "durationMs": metadata.durationMs,
      "fileSizeBytes": metadata.fileSizeBytes,
      "videoWidth": metadata.width as Any,
      "videoHeight": metadata.height as Any,
      "contentType": metadata.contentType,
      "shouldDeleteAfterUse": preparedOutput.shouldDeleteAfterUse,
    ]
  }

  static func supportedLocalePayload() async -> [[String: Any]] {
    let supported = await SpeechTranscriber.supportedLocales.sorted {
      localizedName(for: $0) < localizedName(for: $1)
    }
    let installed = await SpeechTranscriber.installedLocales
    let installedIds = Set(installed.map { $0.identifier(.bcp47) })

    return supported.map { locale in
      [
        "identifier": locale.identifier(.bcp47),
        "displayName": Self.localizedName(for: locale),
        "isInstalled": installedIds.contains(locale.identifier(.bcp47)),
      ]
    }
  }

  /// Downloads and installs the on-device SpeechTranscriber language assets for
  /// [localeIdentifier] when needed, using the same path as transcription. Call
  /// before long-running work (e.g. AI dialogue generation) so transcription
  /// does not stall later waiting for the asset.
  func ensureTranscriptionModelInstalled(localeIdentifier: String) async throws {
    guard SpeechTranscriber.isAvailable else {
      throw BanteraVideoProcessingError.speechUnavailable
    }
    let locale = try await resolveLocale(identifier: localeIdentifier)
    _ = try await ensureTranscriptionAssetsDownloaded(for: locale)
  }

  private struct PreparedOutput {
    let url: URL
    let shouldDeleteAfterUse: Bool
  }

  private struct VideoMetadata {
    let durationMs: Int
    let width: Int?
    let height: Int?
    let fileSizeBytes: Int
    let contentType: String
  }

  private struct TranscriptCuePayload {
    var index: Int
    var startMs: Int
    var endMs: Int
    let text: String

    var dictionary: [String: Any] {
      [
        "index": index,
        "startMs": startMs,
        "endMs": endMs,
        "text": text,
      ]
    }
  }

  private struct PreparedTranscript {
    let text: String
    let localeIdentifier: String
    let languageCode: String
    let cues: [TranscriptCuePayload]
    var segments: [[String: Any]] = []
  }

  private func resolveLocale(identifier: String) async throws -> Locale {
    let supported = await SpeechTranscriber.supportedLocales
    if let exact = supported.first(where: {
      $0.identifier(.bcp47).caseInsensitiveCompare(identifier) == .orderedSame
        || $0.identifier.caseInsensitiveCompare(identifier) == .orderedSame
    }) {
      return exact
    }

    let requestedLanguage = identifier
      .replacingOccurrences(of: "_", with: "-")
      .split(separator: "-")
      .first?
      .lowercased()

    if let requestedLanguage,
       let fallback = supported.first(where: {
         $0.language.languageCode?.identifier.lowercased() == requestedLanguage
       }) {
      return fallback
    }

    throw BanteraVideoProcessingError.unsupportedLocale(identifier)
  }

  private func ensureTranscriptionAssetsDownloaded(
    for locale: Locale, includeConfidence: Bool = false
  ) async throws -> SpeechTranscriber {
    let transcriber = SpeechTranscriber(
      locale: locale,
      transcriptionOptions: [],
      reportingOptions: [],
      attributeOptions: includeConfidence ? [.audioTimeRange, .transcriptionConfidence] : [.audioTimeRange]
    )

    let installed = await SpeechTranscriber.installedLocales
    let installedIds = Set(installed.map { $0.identifier(.bcp47) })
    if !installedIds.contains(locale.identifier(.bcp47)) {
      if let installRequest = try await AssetInventory.assetInstallationRequest(supporting: [transcriber]) {
        try await installRequest.downloadAndInstall()
      }
    }
    return transcriber
  }

  private func transcribe(
    asset: AVAsset, locale: Locale, progress: BanteraLocalVideoProgress? = nil
  ) async throws -> PreparedTranscript {
    let rawAudioURL = try await extractAudioAsLinearPcmFile(from: asset, progress: progress)
    defer { try? FileManager.default.removeItem(at: rawAudioURL) }

    progress?.report("speech", seconds: 0, duration: asset.duration.seconds)
    return try await transcribeAudioFile(at: rawAudioURL, locale: locale, progress: progress)
  }

  private func transcribeAudioFile(
    at inputURL: URL,
    locale: Locale,
    recordedAttempt: Bool = false,
    progress: BanteraLocalVideoProgress? = nil
  ) async throws -> PreparedTranscript {
    guard SpeechTranscriber.isAvailable else {
      throw BanteraVideoProcessingError.speechUnavailable
    }

    let transcriber = try await ensureTranscriptionAssetsDownloaded(
      for: locale, includeConfidence: recordedAttempt
    )

    let readableInputURL: URL
    var shouldDeleteReadableInput = false
    do {
      _ = try AVAudioFile(forReading: inputURL)
      readableInputURL = inputURL
    } catch {
      do {
        readableInputURL = try await extractAudioAsLinearPcmFile(from: AVAsset(url: inputURL))
        shouldDeleteReadableInput = true
      } catch {
        throw BanteraVideoProcessingError.fileAccessFailed(
          "The recorded audio could not be opened for transcription."
        )
      }
    }
    defer {
      if shouldDeleteReadableInput { try? FileManager.default.removeItem(at: readableInputURL) }
    }

    let inputAudioFile: AVAudioFile
    do {
      inputAudioFile = try AVAudioFile(forReading: readableInputURL)
    } catch {
      throw BanteraVideoProcessingError.fileAccessFailed(
        "The recorded audio could not be opened for transcription."
      )
    }

    let requiredFormat = await SpeechAnalyzer.bestAvailableAudioFormat(
      compatibleWith: [transcriber],
      considering: nil
    )

    let audioURL: URL
    if let requiredFormat,
       !isEquivalentFormat(inputAudioFile.processingFormat, requiredFormat) {
      do {
        audioURL = try await convertAudioFile(from: readableInputURL, to: requiredFormat)
      } catch {
        audioURL = readableInputURL
      }
    } else {
      audioURL = readableInputURL
    }

    defer {
      if audioURL != readableInputURL { try? FileManager.default.removeItem(at: audioURL) }
    }

    let audioFile = try openTranscriptionAudioFile(
      primaryURL: audioURL,
      fallbackURL: readableInputURL
    )

    let audioSeconds = Double(audioFile.length) / audioFile.processingFormat.sampleRate
    let analyzer = SpeechAnalyzer(modules: [transcriber])
    try await analyzer.start(inputAudioFile: audioFile, finishAfterFile: true)

    var cues: [TranscriptCuePayload] = []
    var attempt = BanteraFinalSpeechTranscript()
    var processingError: Error?

    do {
      for try await result in transcriber.results {
        if recordedAttempt {
          attempt.receive(result.text, isFinal: result.isFinal)
          continue
        }
        progress?.report("speech", seconds: result.range.end.seconds, duration: audioSeconds)

        // Try to build per-sentence cues using per-character timing from the
        // Speech.TimeRangeAttribute attribute on each run. This is essential for
        // CJK languages where the whole result is one long string.
        let perCharCues = Self.cuesFromAttributedRuns(result.text)
        if !perCharCues.isEmpty {
          for var cue in perCharCues {
            cue.index = cues.count
            cues.append(cue)
          }
          continue
        }

        // Fallback for results with no per-run timing (alphabetic languages
        // already emit short results so each result becomes one cue).
        let cleaned = Self.cleanTranscriptSegment(String(result.text.characters))
        guard !cleaned.isEmpty else { continue }

        let timeRange = result.range
        guard timeRange.start.seconds.isFinite, timeRange.end.seconds.isFinite else { continue }

        let startMs = max(0, Int((timeRange.start.seconds * 1000).rounded()))
        var endMs = max(startMs + 1, Int((timeRange.end.seconds * 1000).rounded()))
        if endMs <= startMs { endMs = startMs + 1 }

        if let lastIndex = cues.indices.last, cues[lastIndex].text == cleaned {
          cues[lastIndex].endMs = max(cues[lastIndex].endMs, endMs)
          continue
        }

        cues.append(TranscriptCuePayload(index: cues.count, startMs: startMs, endMs: endMs, text: cleaned))
      }
    } catch {
      processingError = error
    }

    if recordedAttempt {
      if let processingError { throw processingError }
      guard !attempt.text.isEmpty else {
        throw BanteraVideoProcessingError.transcriptionFailed(
          "No transcript could be generated. Check that the audio matches the chosen language."
        )
      }
      return PreparedTranscript(
        text: attempt.text,
        localeIdentifier: locale.identifier(.bcp47),
        languageCode: Self.languageCode(for: locale),
        cues: [],
        segments: attempt.segments
      )
    }

    let normalizedCues = Self.normalizeTranscriptCues(cues)
    let transcript = normalizedCues
      .map(\.text)
      .joined(separator: "\n")
      .trimmingCharacters(in: .whitespacesAndNewlines)

    guard !transcript.isEmpty, !normalizedCues.isEmpty else {
      if let processingError {
        throw BanteraVideoProcessingError.transcriptionFailed(
          processingError.localizedDescription
        )
      }

      throw BanteraVideoProcessingError.transcriptionFailed(
        "No transcript could be generated. Check that the video audio matches the chosen language."
      )
    }

    return PreparedTranscript(
      text: transcript,
      localeIdentifier: locale.identifier(.bcp47),
      languageCode: Self.languageCode(for: locale),
      cues: normalizedCues
    )
  }

  private func extractAudioAsLinearPcmFile(
    from asset: AVAsset, progress: BanteraLocalVideoProgress? = nil
  ) async throws -> URL {
    let duration = progress == nil ? 0 : asset.duration.seconds
    progress?.report("audio", seconds: 0, duration: duration)
    let audioTracks: [AVAssetTrack]
    do {
      audioTracks = try await asset.loadTracks(withMediaType: .audio)
    } catch {
      throw BanteraVideoProcessingError.exportFailed(
        "Bantera could not read the selected video audio."
      )
    }

    guard let audioTrack = audioTracks.first else {
      throw BanteraVideoProcessingError.noAudioTrack
    }

    let outputURL = FileManager.default.temporaryDirectory
      .appendingPathComponent("bantera_audio_\(UUID().uuidString)")
      .appendingPathExtension("caf")

    let reader: AVAssetReader
    do {
      reader = try AVAssetReader(asset: asset)
    } catch {
      throw BanteraVideoProcessingError.exportFailed(
        "Bantera could not read the selected video audio."
      )
    }

    let outputSettings: [String: Any] = [
      AVFormatIDKey: kAudioFormatLinearPCM,
      AVSampleRateKey: 16_000.0,
      AVNumberOfChannelsKey: 1,
      AVLinearPCMBitDepthKey: 16,
      AVLinearPCMIsFloatKey: false,
      AVLinearPCMIsBigEndianKey: false,
      AVLinearPCMIsNonInterleaved: false,
    ]

    let trackOutput = AVAssetReaderTrackOutput(track: audioTrack, outputSettings: outputSettings)
    trackOutput.alwaysCopiesSampleData = false

    guard reader.canAdd(trackOutput) else {
      throw BanteraVideoProcessingError.exportFailed(
        "Bantera could not configure the video audio for transcription."
      )
    }
    reader.add(trackOutput)

    guard reader.startReading() else {
      throw BanteraVideoProcessingError.exportFailed(
        "Bantera could not start reading the video audio."
      )
    }

    let audioFormat = AVAudioFormat(
      commonFormat: .pcmFormatInt16,
      sampleRate: 16_000,
      channels: 1,
      interleaved: true
    )!

    var totalFrames: Int64 = 0
    do {
      let audioFile = try AVAudioFile(
        forWriting: outputURL,
        settings: audioFormat.settings,
        commonFormat: .pcmFormatInt16,
        interleaved: true
      )

      while let sampleBuffer = trackOutput.copyNextSampleBuffer() {
        guard CMSampleBufferDataIsReady(sampleBuffer) else { continue }

        let numSamples = CMSampleBufferGetNumSamples(sampleBuffer)
        guard numSamples > 0, let blockBuffer = CMSampleBufferGetDataBuffer(sampleBuffer) else {
          continue
        }

        var length = 0
        var dataPointer: UnsafeMutablePointer<Int8>?
        let status = CMBlockBufferGetDataPointer(
          blockBuffer,
          atOffset: 0,
          lengthAtOffsetOut: nil,
          totalLengthOut: &length,
          dataPointerOut: &dataPointer
        )

        guard status == kCMBlockBufferNoErr, let pointer = dataPointer else {
          continue
        }

        let frameCount = AVAudioFrameCount(numSamples)
        guard let pcmBuffer = AVAudioPCMBuffer(pcmFormat: audioFormat, frameCapacity: frameCount) else {
          continue
        }

        pcmBuffer.frameLength = frameCount
        if let int16Data = pcmBuffer.int16ChannelData {
          memcpy(int16Data[0], pointer, length)
        }

        do {
          try audioFile.write(from: pcmBuffer)
          totalFrames += Int64(frameCount)
          progress?.report("audio", seconds: Double(totalFrames) / audioFormat.sampleRate,
                           duration: duration)
        } catch {
          try? FileManager.default.removeItem(at: outputURL)
          throw error
        }
      }
    } catch {
      throw BanteraVideoProcessingError.fileAccessFailed(
        "Bantera could not create a temporary transcription audio file."
      )
    }

    if reader.status == .failed || totalFrames == 0 {
      try? FileManager.default.removeItem(at: outputURL)
      throw BanteraVideoProcessingError.transcriptionFailed(
        "The selected video does not contain usable speech audio."
      )
    }

    return outputURL
  }

  private func convertAudioFile(
    from sourceURL: URL,
    to targetFormat: AVAudioFormat
  ) async throws -> URL {
    try BanteraTranscriptionAudioConverter.convert(from: sourceURL, to: targetFormat)
  }

  private func openTranscriptionAudioFile(
    primaryURL: URL,
    fallbackURL: URL
  ) throws -> AVAudioFile {
    do {
      return try AVAudioFile(forReading: primaryURL)
    } catch {
      guard primaryURL != fallbackURL else {
        throw BanteraVideoProcessingError.fileAccessFailed(
          "The extracted audio could not be opened for transcription."
        )
      }

      do {
        return try AVAudioFile(forReading: fallbackURL)
      } catch {
        throw BanteraVideoProcessingError.fileAccessFailed(
          "The extracted audio could not be opened for transcription."
        )
      }
    }
  }

  private func isEquivalentFormat(
    _ lhs: AVAudioFormat,
    _ rhs: AVAudioFormat
  ) -> Bool {
    lhs.sampleRate == rhs.sampleRate &&
      lhs.channelCount == rhs.channelCount &&
      lhs.commonFormat == rhs.commonFormat &&
      lhs.isInterleaved == rhs.isInterleaved
  }

  private func exportUploadVideo(from inputURL: URL, asset: AVAsset) async throws -> PreparedOutput {
    let originalMetadata = try videoMetadata(for: asset, url: inputURL)
    let maxDimension = max(originalMetadata.width ?? 0, originalMetadata.height ?? 0)
    let presetName = preferredExportPreset(for: asset, maxDimension: maxDimension)

    guard let exporter = AVAssetExportSession(asset: asset, presetName: presetName) else {
      throw BanteraVideoProcessingError.exportFailed(
        "Bantera could not create a video export session for this file."
      )
    }

    exporter.shouldOptimizeForNetworkUse = true
    let outputFileType: AVFileType
    if exporter.supportedFileTypes.contains(.mp4) {
      outputFileType = .mp4
    } else if exporter.supportedFileTypes.contains(.mov) {
      outputFileType = .mov
    } else {
      outputFileType = exporter.supportedFileTypes.first ?? .mp4
    }

    let fileExtension = outputFileType == .mov ? "mov" : "mp4"
    let outputURL = FileManager.default.temporaryDirectory
      .appendingPathComponent("bantera_video_\(UUID().uuidString)")
      .appendingPathExtension(fileExtension)

    exporter.outputURL = outputURL
    exporter.outputFileType = outputFileType

    do {
      try await exporter.exportAsync()
    } catch {
      throw BanteraVideoProcessingError.exportFailed(
        "Bantera could not create an upload-ready copy of this video."
      )
    }

    let optimizedMetadata = try videoMetadata(for: AVAsset(url: outputURL), url: outputURL)
    if maxDimension <= 1280 && optimizedMetadata.fileSizeBytes >= originalMetadata.fileSizeBytes {
      try? FileManager.default.removeItem(at: outputURL)
      return PreparedOutput(url: inputURL, shouldDeleteAfterUse: false)
    }

    return PreparedOutput(url: outputURL, shouldDeleteAfterUse: true)
  }

  private func preferredExportPreset(for asset: AVAsset, maxDimension: Int) -> String {
    let presets = AVAssetExportSession.exportPresets(compatibleWith: asset)

    if maxDimension > 1280, presets.contains(AVAssetExportPreset1280x720) {
      return AVAssetExportPreset1280x720
    }
    if presets.contains(AVAssetExportPresetMediumQuality) {
      return AVAssetExportPresetMediumQuality
    }
    if presets.contains(AVAssetExportPreset1280x720) {
      return AVAssetExportPreset1280x720
    }
    if presets.contains(AVAssetExportPreset640x480) {
      return AVAssetExportPreset640x480
    }
    return AVAssetExportPresetHighestQuality
  }

  private func videoMetadata(for asset: AVAsset, url: URL) throws -> VideoMetadata {
    let resourceValues = try url.resourceValues(forKeys: [.fileSizeKey])
    let fileSize = resourceValues.fileSize ?? 0
    let durationMs = Int((max(asset.duration.seconds, 0) * 1000).rounded())

    let track = asset.tracks(withMediaType: .video).first
    let transformed = track?.naturalSize.applying(track?.preferredTransform ?? .identity)
    let width = transformed.map { Int(abs($0.width).rounded()) }
    let height = transformed.map { Int(abs($0.height).rounded()) }

    let contentType: String
    switch url.pathExtension.lowercased() {
    case "mov":
      contentType = "video/quicktime"
    case "m4v":
      contentType = "video/x-m4v"
    default:
      contentType = "video/mp4"
    }

    return VideoMetadata(
      durationMs: durationMs,
      width: width,
      height: height,
      fileSizeBytes: fileSize,
      contentType: contentType
    )
  }

  // Groups per-character runs into sentence-level cues using the accurate
  // Speech.TimeRangeAttribute timestamps on each run.
  // Splits at CJK/standard sentence-ending punctuation so each cue is one
  // complete thought with real start/end times — no proportional estimation.

  private static func cuesFromAttributedRuns(
    _ text: AttributedString
  ) -> [TranscriptCuePayload] {
    let sentenceEnders: Set<Character> = ["。", "！", "？", ".", "!", "?"]

    var cues: [TranscriptCuePayload] = []
    var buffer = ""
    var bufferStartMs: Int? = nil
    var bufferEndMs = 0
    var foundAnyTiming = false

    for run in text.runs {
      guard let timeRange = run[AttributeScopes.SpeechAttributes.TimeRangeAttribute.self] else { continue }
      foundAnyTiming = true

      let segment = String(text[run.range].characters)
      let trimmed = segment.trimmingCharacters(in: .whitespaces)

      buffer += segment

      if !trimmed.isEmpty {
        let startSec = timeRange.start.seconds
        let endSec   = CMTimeRangeGetEnd(timeRange).seconds
        if startSec.isFinite && endSec.isFinite {
          let startMs = max(0, Int((startSec * 1000).rounded()))
          let endMs   = max(startMs, Int((endSec * 1000).rounded()))
          if bufferStartMs == nil { bufferStartMs = startMs }
          bufferEndMs = endMs
        }
      }

      let shouldSplit = trimmed.last.map { sentenceEnders.contains($0) } ?? false
      if shouldSplit {
        let cueText = cleanTranscriptSegment(buffer)
        if !cueText.isEmpty, let startMs = bufferStartMs {
          cues.append(TranscriptCuePayload(
            index: 0,
            startMs: startMs,
            endMs: max(bufferEndMs, startMs + 1),
            text: cueText
          ))
        }
        buffer = ""
        bufferStartMs = nil
        bufferEndMs = 0
      }
    }

    // Flush any trailing text not ended by punctuation.
    let remaining = cleanTranscriptSegment(buffer)
    if !remaining.isEmpty, let startMs = bufferStartMs {
      cues.append(TranscriptCuePayload(
        index: 0,
        startMs: startMs,
        endMs: max(bufferEndMs, startMs + 1),
        text: remaining
      ))
    }

    return foundAnyTiming ? cues : []
  }

  private static func cleanTranscriptSegment(_ text: String) -> String {
    let flattened = text
      .components(separatedBy: .newlines)
      .map { $0.trimmingCharacters(in: .whitespaces) }
      .filter { !$0.isEmpty }
      .joined(separator: " ")

    let collapsed = flattened.replacingOccurrences(
      of: #"\s+"#,
      with: " ",
      options: .regularExpression
    )

    var cleaned = collapsed.trimmingCharacters(in: .whitespacesAndNewlines)
    while cleaned.hasSuffix(".") || cleaned.hasSuffix("。") {
      cleaned.removeLast()
    }

    return cleaned.trimmingCharacters(in: .whitespacesAndNewlines)
  }

  private static func normalizeTranscriptCues(
    _ cues: [TranscriptCuePayload]
  ) -> [TranscriptCuePayload] {
    guard !cues.isEmpty else {
      return []
    }

    var normalized: [TranscriptCuePayload] = []
    for cue in cues {
      let text = cleanTranscriptSegment(cue.text)
      guard !text.isEmpty else {
        continue
      }

      var startMs = max(0, cue.startMs)
      var endMs = max(startMs + 1, cue.endMs)

      if let last = normalized.last {
        startMs = max(startMs, last.endMs)
        endMs = max(endMs, startMs + 1)
      }

      if let lastIndex = normalized.indices.last,
         normalized[lastIndex].text == text {
        normalized[lastIndex].endMs = max(normalized[lastIndex].endMs, endMs)
        continue
      }

      normalized.append(
        TranscriptCuePayload(
          index: normalized.count,
          startMs: startMs,
          endMs: endMs,
          text: text
        )
      )
    }

    return normalized
  }

  private static func languageCode(for locale: Locale) -> String {
    if let languageCode = locale.language.languageCode?.identifier {
      return languageCode.lowercased()
    }

    return locale.identifier(.bcp47)
      .replacingOccurrences(of: "_", with: "-")
      .split(separator: "-")
      .first?
      .lowercased() ?? "und"
  }

  private static func localizedName(for locale: Locale) -> String {
    Locale.current.localizedString(forIdentifier: locale.identifier) ?? locale.identifier(.bcp47)
  }
}

private extension AVAssetExportSession {
  func exportAsync() async throws {
    try await withCheckedThrowingContinuation { continuation in
      exportAsynchronously {
        switch self.status {
        case .completed:
          continuation.resume()
        case .failed:
          continuation.resume(throwing: self.error ?? NSError(domain: "Bantera", code: -1))
        case .cancelled:
          continuation.resume(throwing: NSError(domain: "Bantera", code: -2))
        default:
          continuation.resume(throwing: NSError(domain: "Bantera", code: -3))
        }
      }
    }
  }
}

// Full-duplex PCM for Bantera AI. All player state is confined to the main queue.
final class BanteraAiAudioBridge: NSObject, FlutterStreamHandler {
  var ownsCallAudio: Bool { callKitManaged || phoneAudio != nil }
  private var callKitManaged = false
  private var phoneAudio: BanteraPhoneAudio?
  private var routeObserver: NSObjectProtocol?
  private var engine: AVAudioEngine?
  private var player: AVAudioPlayerNode?
  private var sink: FlutterEventSink?
  private var pending = 0
  private var queued: [(id: UUID, data: Data)] = []
  private var healthTimer: Timer?
  private var lastCapture = Date()
  private var usesSpeaker = true
  private var startResult: FlutterResult?
  private var captureBuffers = 0
  private var readiness = BanteraAudioReadiness()
  private var routeSignature = ""
  private var capturedFrames = 0
  private var playedFrames = 0
  private var conversionError = ""
  private var echoCancellationEnabled: Bool { phoneAudio?.echoCancellationEnabled == true }
  private var speakerNeedsEchoCancellation: Bool {
    AVAudioSession.sharedInstance().currentRoute.outputs.contains { $0.portType == .builtInSpeaker }
  }
  var diagnostics: String {
    "mode=\(AVAudioSession.sharedInstance().mode.rawValue) category=\(AVAudioSession.sharedInstance().category.rawValue) options=\(AVAudioSession.sharedInstance().categoryOptions.rawValue) outputs=\(AVAudioSession.sharedInstance().currentRoute.outputs.map { $0.portType.rawValue }.joined(separator: ",")) sessionRate=\(AVAudioSession.sharedInstance().sampleRate) unitRate=\(phoneAudio?.sampleRate ?? 0) ioBuffer=\(AVAudioSession.sharedInstance().ioBufferDuration) echoCancellation=\(echoCancellationEnabled) audioReady=\(readiness.ready) \(phoneAudio?.echoDiagnostics ?? "") micMode=\(AVCaptureDevice.activeMicrophoneMode.rawValue) voiceProcessing=\(phoneAudio != nil) speaker=\(speakerNeedsEchoCancellation) running=\(phoneAudio?.running ?? (engine?.isRunning == true)) captureBuffers=\(captureBuffers) capturedFrames=\(capturedFrames) playedFrames=\(phoneAudio?.renderedFrames ?? playedFrames) conversion=\(phoneAudio?.conversionError ?? conversionError)"
  }
  private var playbackGeneration = 0
  private var drain: FlutterResult?
  private var interruptionObserver: NSObjectProtocol?
  private let format = AVAudioFormat(commonFormat: .pcmFormatFloat32, sampleRate: 24000, channels: 1, interleaved: false)!

  init(messenger: FlutterBinaryMessenger) {
    super.init()
    FlutterEventChannel(name: "bantera/ai_audio/input", binaryMessenger: messenger).setStreamHandler(self)
    FlutterMethodChannel(name: "bantera/ai_audio", binaryMessenger: messenger).setMethodCallHandler { [weak self] call, result in
      guard let self else { return }
      // Voice-message playback may still finish while CallKit takes ownership.
      // Its delayed cleanup must never feed, reconfigure or stop live-call I/O.
      let playbackOnly = call.method.hasPrefix("playback:")
      let method = playbackOnly ? String(call.method.dropFirst(9)) : call.method
      if (playbackOnly || method == "startPlayback") && (self.callKitManaged || self.phoneAudio != nil) {
        result(FlutterError(code: "audio_owned_by_call", message: "Call audio is active.", details: nil))
        return
      }
      do {
        switch method {
        case "identifyLanguages":
          guard let texts = call.arguments as? [String], texts.count <= 250,
                texts.allSatisfy({ $0.count <= 4000 }) else { result([]); return }
          DispatchQueue.global(qos: .utility).async {
            let evidence: [[String: Any]] = texts.map { text in
              let recognizer = NLLanguageRecognizer()
              recognizer.processString(text)
              let hypotheses = recognizer.languageHypotheses(withMaximum: 3).map {
                ["language": $0.key.rawValue, "confidence": $0.value] as [String: Any]
              }
              let tagger = NLTagger(tagSchemes: [.language])
              tagger.string = text
              var languages = Set<String>()
              tagger.enumerateTags(in: text.startIndex..<text.endIndex, unit: .word,
                                   scheme: .language, options: [.omitWhitespace, .omitPunctuation]) { tag, _ in
                if let tag { languages.insert(tag.rawValue) }
                return true
              }
              return ["hypotheses": hypotheses, "languages": Array(languages)]
            }
            DispatchQueue.main.async { result(evidence) }
          }
        case "storagePath":
          var url = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent("bantera_ai", isDirectory: true)
          try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true, attributes: [.protectionKey: FileProtectionType.completeUntilFirstUserAuthentication])
          var values = URLResourceValues(); values.isExcludedFromBackup = true
          try url.setResourceValues(values)
          result(url.path)
        case "diagnostics": result(self.diagnostics)
        case "playedFrames": result(self.phoneAudio?.renderedFrames ?? self.playedFrames)
        case "start":
          let managed = (call.arguments as? [String: Any])?["callKitManaged"] as? Bool == true
          if managed { try self.prepareCallKitAudio() }
          else { try self.start() }
          if self.readiness.ready { result(nil) }
          else { self.startResult = result }
        case "startPlayback": try self.startPlayback(); result(nil)
        case "pausePlayback": try self.setPlaybackPaused(true); result(nil)
        case "resumePlayback": try self.setPlaybackPaused(false); result(nil)
        case "feed":
          if let bytes = call.arguments as? FlutterStandardTypedData { try self.feed(bytes.data) }
          result(nil)
        case "clear": self.clear(); result(nil)
        case "drain":
          self.drain?(nil); self.drain = nil
          if self.phoneAudio?.hasQueuedAudio == false || (self.phoneAudio == nil && self.pending == 0) { result(nil) } else { self.drain = result }
        case "speaker":
          // A rejected route change must not terminate a healthy call.
          do { result(try self.setSpeaker((call.arguments as? Bool) == true)) }
          catch { result(FlutterError(code: "route_unavailable", message: "Audio route is unavailable.", details: nil)) }
        case "stop": self.stop(); result(nil)
        default: result(FlutterMethodNotImplemented)
        }
      } catch { self.stop(); result(FlutterError(code: "audio_unavailable", message: "Audio is unavailable.", details: nil)) }
    }
    interruptionObserver = NotificationCenter.default.addObserver(forName: AVAudioSession.interruptionNotification, object: nil, queue: .main) { [weak self] note in
      guard let self, self.engine != nil || self.phoneAudio != nil,
        (note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt) == AVAudioSession.InterruptionType.began.rawValue else { return }
      self.conversionError = "session-interruption"
      self.sink?(FlutterError(code: "interrupted", message: "Audio was interrupted.", details: nil))
      self.stop()
    }
  }
  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? { sink = events; return nil }
  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    sink = nil
    // Flutter cancels the previous sink when a new listener attaches. CallKit
    // owns native lifetime even while Dart is waking/replacing its listener.
    if !callKitManaged { stop() }
    return nil
  }
  func setPlaybackPaused(_ paused: Bool) throws {
    guard !callKitManaged && phoneAudio == nil else { throw NSError(domain: "Audio", code: 6) }
    // AVAudioPlayerNode keeps its scheduled buffers and playback position.
    if paused { player?.pause() } else { player?.play() }
  }
  var isVoicePlaybackPaused: Bool { engine != nil && player?.isPlaying == false }
  func startPlayback() throws {
    guard !callKitManaged && phoneAudio == nil else { throw NSError(domain: "Audio", code: 6) }
    stop()
    playedFrames = 0
    let session = AVAudioSession.sharedInstance()
    try session.setCategory(.playback, mode: .spokenAudio)
    try session.setActive(true)
    let engine = AVAudioEngine(), player = AVAudioPlayerNode()
    self.engine = engine; self.player = player
    engine.attach(player)
    engine.connect(player, to: engine.mainMixerNode, format: format)
    engine.prepare()
    try engine.start()
    player.play()
  }
  // CallKit invokes this natively while activating the locked-screen call.
  // Dart later attaches its input stream without restarting/deactivating audio.
  func reserveCallKitAudio() {
    if callKitManaged { return }
    stop(deactivateSession: false)
    callKitManaged = true
  }
  func prepareCallKitAudio() throws {
    if callKitManaged && phoneAudio?.running == true { return }
    try start(callKitManaged: true)
  }
  func stopCallKitAudio() {
    if callKitManaged { stop() }
  }
  func start(callKitManaged: Bool = false) throws {
    stop(deactivateSession: !callKitManaged)
    self.callKitManaged = callKitManaged
    captureBuffers = 0; capturedFrames = 0; playedFrames = 0; conversionError = ""
    let session = AVAudioSession.sharedInstance()
    // Use the SAME duplex VoiceProcessingIO path for in-app calls and CallKit.
    // Default-mode echo-cancelled input can hold newer iPhones on Speaker.
    // VoiceProcessingIO cancels echo using the audio rendered by this very unit.
    if callKitManaged {
      // CallKit has already activated the prepared session. Reassigning its
      // category/options here can cancel a Speaker selection in the system UI.
      guard session.category == .playAndRecord, session.mode == .voiceChat else {
        throw NSError(domain: "Audio", code: 5)
      }
    } else {
      if #available(iOS 18.2, *), session.prefersEchoCancelledInput {
        try session.setPrefersEchoCancelledInput(false)
      }
      try configureCallSession()
    }
    if !callKitManaged {
      // Preferences are hints; always use the actual rate after activation.
      // CallKit has already activated its session and owns that lifecycle.
      try? session.setPreferredSampleRate(48000)
      try? session.setPreferredIOBufferDuration(0.02)
      try session.setActive(true)
      let builtInOnly = session.currentRoute.outputs.allSatisfy {
        $0.portType == .builtInReceiver || $0.portType == .builtInSpeaker
      }
      if builtInOnly { try session.overrideOutputAudioPort(.speaker) }
    }
    readiness.reset(now: ProcessInfo.processInfo.systemUptime)
    routeSignature = currentRouteSignature
    let phone = try BanteraPhoneAudio(sampleRate: session.sampleRate, onInput: { [weak self] data in
      guard let self, self.phoneAudio != nil else { return }
      self.captureBuffers += 1
      self.capturedFrames += data.count / 2
      self.lastCapture = Date()
      self.readiness.capture(frames: data.count / 2,
        now: ProcessInfo.processInfo.systemUptime,
        echoEnabled: self.echoCancellationEnabled,
        rendered: self.phoneAudio?.hasRendered == true)
      if self.readiness.ready {
        self.startResult?(nil); self.startResult = nil
        self.sink?(FlutterStandardTypedData(bytes: data))
      } else {
        // Keep the transport clock/VAD quiet while a real route settles.
        self.sink?(FlutterStandardTypedData(bytes: Data(count: data.count)))
      }
    }, onDrained: { [weak self] in
      guard let self, self.phoneAudio?.hasQueuedAudio == false else { return }
      self.drain?(nil); self.drain = nil
    })
    self.phoneAudio = phone
    phone.setOutputRoute(speaker: speakerNeedsEchoCancellation, discontinuity: true)
    try phone.start()
    routeObserver = NotificationCenter.default.addObserver(
      forName: AVAudioSession.routeChangeNotification, object: nil, queue: .main
    ) { [weak self] _ in
      guard let self, let phone = self.phoneAudio else { return }
      let signature = self.currentRouteSignature
      let changed = signature != self.routeSignature
      if changed {
        self.routeSignature = signature
        self.readiness.reset(now: ProcessInfo.processInfo.systemUptime)
      }
      do { try phone.updateSampleRate(AVAudioSession.sharedInstance().sampleRate) }
      catch { self.conversionError = "route-format"; self.failAudio(); return }
      phone.setOutputRoute(speaker: self.speakerNeedsEchoCancellation, discontinuity: changed)
      self.emitRoute()
    }
    emitRoute()
    lastCapture = Date()
    healthTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
      guard let self, let phone = self.phoneAudio else { return }
      if !phone.echoCancellationEnabled || Date().timeIntervalSince(self.lastCapture) > 5 ||
          self.readiness.timedOut(now: ProcessInfo.processInfo.systemUptime) { self.failAudio() }
    }
  }
  private var currentRouteSignature: String {
    let session = AVAudioSession.sharedInstance()
    return (session.currentRoute.inputs + session.currentRoute.outputs)
      .map { "\($0.portType.rawValue):\($0.uid)" }.joined(separator: "|") + "@\(session.sampleRate)"
  }
  private func configureCallSession() throws {
    let session = AVAudioSession.sharedInstance()
    // Never persist defaultToSpeaker: clearing the override must restore normal routing.
    let options: AVAudioSession.CategoryOptions = [.allowBluetoothHFP]
    if session.category != .playAndRecord || session.mode != .voiceChat || session.categoryOptions != options {
      try session.setCategory(.playAndRecord, mode: .voiceChat, options: options)
    }
  }
  func setSpeaker(_ enabled: Bool) throws -> Bool {
    guard phoneAudio != nil else { throw NSError(domain: "Audio", code: 4) }
    if !callKitManaged { try configureCallSession() }
    try AVAudioSession.sharedInstance().overrideOutputAudioPort(enabled ? .speaker : .none)
    emitRoute()
    return usesSpeaker
  }
  private func emitRoute() {
    usesSpeaker = speakerNeedsEchoCancellation
    sink?(["type": "route", "speaker": usesSpeaker])
  }
  private func failAudio() {
    sink?(FlutterError(code: "audio_unavailable", message: "Audio is unavailable.", details: nil))
    stop()
  }
  func feed(_ data: Data) throws {
    if let phoneAudio { try phoneAudio.feed(data); return }
    guard let engine else { throw NSError(domain: "Audio", code: 3) }
    guard engine.isRunning else { throw NSError(domain: "Audio", code: 3) }
    guard !data.isEmpty, data.count % 2 == 0 else { return }
    let item = (id: UUID(), data: data)
    queued.append(item)
    pending = queued.count
    schedule(item)
  }
  private func schedule(_ item: (id: UUID, data: Data)) {
    let data = item.data
    guard let player, data.count > 0, data.count % 2 == 0,
          let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: AVAudioFrameCount(data.count / 2)),
          let floats = buffer.floatChannelData?[0] else { return }
    buffer.frameLength = buffer.frameCapacity
    data.withUnsafeBytes { raw in
      for index in 0..<Int(buffer.frameLength) {
        let value = UInt16(raw[index * 2]) | UInt16(raw[index * 2 + 1]) << 8
        floats[index] = Float(Int16(bitPattern: value)) / 32768
      }
    }
    let version = playbackGeneration
    player.scheduleBuffer(buffer, completionCallbackType: .dataPlayedBack) { [weak self] _ in
      DispatchQueue.main.async {
        guard let self, self.playbackGeneration == version else { return }
        self.playedFrames += item.data.count / 2
        self.queued.removeAll { $0.id == item.id }
        self.pending = self.queued.count
        if self.pending == 0 { self.drain?(nil); self.drain = nil }
      }
    }
  }
  func clear() {
    if let phoneAudio { phoneAudio.clear(); drain?(nil); drain = nil; return }
    // Keep capture generation stable: clearing output must not disable microphone events.
    playbackGeneration += 1
    player?.stop(); queued.removeAll(); pending = 0; drain?(nil); drain = nil
    player?.play()
  }
  private func tearDownEngine() {
    playbackGeneration += 1
    engine?.stop()
    player?.stop(); engine = nil; player = nil
  }
  func stop(deactivateSession: Bool = true) {
    let ownedSession = engine != nil || phoneAudio != nil
    phoneAudio?.stop(); phoneAudio = nil
    if let routeObserver { NotificationCenter.default.removeObserver(routeObserver) }
    routeObserver = nil
    startResult?(FlutterError(code: "audio_unavailable", message: "Microphone could not start.", details: diagnostics))
    startResult = nil
    healthTimer?.invalidate(); healthTimer = nil
    tearDownEngine()
    queued.removeAll(); pending = 0; drain?(nil); drain = nil
    if ownedSession && !callKitManaged && deactivateSession {
      try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
    }
    callKitManaged = false
    readiness.reset(now: ProcessInfo.processInfo.systemUptime)
  }
  deinit {
    healthTimer?.invalidate()
    if let routeObserver { NotificationCenter.default.removeObserver(routeObserver) }
    if let interruptionObserver { NotificationCenter.default.removeObserver(interruptionObserver) }
  }
}

/// Enabled is not an acoustic convergence signal. Require actual, stable
/// duplex callbacks before exposing the call as ready; monitor enabled state
/// continuously and restart this gate only for a genuine route discontinuity.
struct BanteraAudioReadiness {
  private var since = 0.0
  private var frames = 0
  private(set) var ready = false
  mutating func reset(now: Double) { since = now; frames = 0; ready = false }
  mutating func capture(frames count: Int, now: Double, echoEnabled: Bool, rendered: Bool) {
    guard echoEnabled else { reset(now: now); return }
    frames += count
    ready = frames >= 6400 && now - since >= 0.35 && rendered
  }
  func timedOut(now: Double) -> Bool { !ready && now - since > 5 }
}

// All live-call PCM uses VoiceProcessingIO directly, with microphone capture and
// AI playback in the same unit so the system has the correct echo reference.
// AVAudioEngine is reserved for playback-only voice messages.
final class BanteraPhoneAudio {
  private var unit: AudioUnit?
  private(set) var running = false
  private(set) var sampleRate: Double
  private(set) var conversionError = ""
  private let lock = NSLock()
  private let echoGuard = BanteraEchoGuard(startupProtectionMilliseconds: 2500)
  var echoDiagnostics: String { echoGuard.diagnostics }
  private var speakerOutput = false
  private var renderCallbacks = 0
  var hasRendered: Bool {
    lock.lock(); defer { lock.unlock() }
    return renderCallbacks > 0
  }
  func setOutputRoute(speaker: Bool, discontinuity: Bool) {
    lock.lock()
    speakerOutput = speaker
    if discontinuity {
      renderCallbacks = 0
      captureGeneration += 1
      // Serialize the reset with captured PCM. Otherwise a queued buffer from
      // the old speaker route can seed the new guard or bypass it as receiver
      // input. Enqueue under the same lock used by the capture callback.
      captureQueue.async { [weak self] in
        self?.captureConverter.reset()
        self?.echoGuard.reset()
      }
    }
    lock.unlock()
  }
  private var capacity: Int
  private var samples: [Int16]
  private var readIndex = 0, writeIndex = 0, count = 0
  private var progress = PlaybackProgress()
  private var awaitingOutput = false
  private var playbackGeneration = 0
  private var captureGeneration = 0
  private let maximumFrames: UInt32 = 4096
  private let microphoneBuffer = UnsafeMutablePointer<Int16>.allocate(capacity: 4096)
  private let captureQueue = DispatchQueue(label: "bantera.ai.capture", qos: .userInitiated)
  private let captureQueueKey = DispatchSpecificKey<Bool>()
  private var captureConverter: PcmConverter
  private var playbackConverter: PcmConverter
  private let onInput: (Data) -> Void
  private let onDrained: () -> Void

  // Keep the Flutter listening counter in the network's 24 kHz frame units.
  // A route change resamples only queued audio, so completed frames stay intact.
  struct PlaybackProgress {
    private var completed = 0.0
    private var queued = 0.0
    var frames: Int { Int((completed + 0.0000001).rounded(.down)) }
    mutating func enqueue(_ frames: Int) { queued += Double(frames) }
    mutating func render(_ frames: Int, sampleRate: Double, drained: Bool) {
      let consumed = drained ? queued : min(queued, Double(frames) * 24000 / sampleRate)
      completed += consumed
      queued -= consumed
    }
    mutating func clear() { queued = 0 }
  }

  // Stateful conversion preserves filter history and fractional frames across
  // network chunks. Respect the converter's requested input size: returning an
  // entire large packet can leave samples unconsumed or truncate that packet.
  final class PcmConverter {
    private let inputFormat: AVAudioFormat
    private let outputFormat: AVAudioFormat
    private let converter: AVAudioConverter
    init(from sourceRate: Double, to targetRate: Double) throws {
      guard sourceRate.isFinite, targetRate.isFinite, sourceRate > 0, targetRate > 0,
        let input = AVAudioFormat(commonFormat: .pcmFormatInt16, sampleRate: sourceRate, channels: 1, interleaved: false),
        let output = AVAudioFormat(commonFormat: .pcmFormatInt16, sampleRate: targetRate, channels: 1, interleaved: false),
        let converter = AVAudioConverter(from: input, to: output) else { throw BanteraPhoneAudio.error(-1) }
      inputFormat = input; outputFormat = output; self.converter = converter
      converter.primeMethod = .none
    }
    func reset() { converter.reset() }
    func convert(_ data: Data) throws -> Data {
      guard data.count % 2 == 0,
        let output = AVAudioPCMBuffer(pcmFormat: outputFormat, frameCapacity: 4096) else { throw BanteraPhoneAudio.error(-1) }
      let frames = data.count / 2
      var position = 0
      var converted = Data()
      while true {
        var error: NSError?
        var allocationFailed = false
        let status = converter.convert(to: output, error: &error) { requested, state in
          guard position < frames else { state.pointee = .noDataNow; return nil }
          let length = min(Int(requested), frames - position)
          guard length > 0,
            let input = AVAudioPCMBuffer(pcmFormat: self.inputFormat, frameCapacity: AVAudioFrameCount(length)),
            let destination = input.int16ChannelData?[0] else {
            allocationFailed = true; state.pointee = .noDataNow; return nil
          }
          input.frameLength = AVAudioFrameCount(length)
          data.copyBytes(to: UnsafeMutableRawBufferPointer(start: destination, count: length * 2),
            from: (position * 2)..<((position + length) * 2))
          position += length
          state.pointee = .haveData
          return input
        }
        if let error { throw error }
        guard !allocationFailed, status != .error else { throw BanteraPhoneAudio.error(-1) }
        if output.frameLength > 0, let data = output.int16ChannelData?[0] {
          converted.append(Data(bytes: data, count: Int(output.frameLength) * 2))
        }
        if status == .inputRanDry || status == .endOfStream { return converted }
      }
    }
  }

  var echoCancellationEnabled: Bool {
    guard let unit else { return false }
    var bypass: UInt32 = 1
    var size: UInt32 = 4
    return AudioUnitGetProperty(unit, kAUVoiceIOProperty_BypassVoiceProcessing,
      kAudioUnitScope_Global, 0, &bypass, &size) == noErr && bypass == 0
  }
  var renderedFrames: Int {
    lock.lock(); defer { lock.unlock() }
    return progress.frames
  }
  var hasQueuedAudio: Bool {
    lock.lock(); defer { lock.unlock() }
    return count > 0 || awaitingOutput
  }

  init(sampleRate: Double, onInput: @escaping (Data) -> Void, onDrained: @escaping () -> Void) throws {
    self.onInput = onInput
    self.onDrained = onDrained
    self.sampleRate = sampleRate
    captureConverter = try PcmConverter(from: sampleRate, to: 16000)
    playbackConverter = try PcmConverter(from: 24000, to: sampleRate)
    capacity = Int(sampleRate * 90)
    samples = [Int16](repeating: 0, count: capacity)
    captureQueue.setSpecific(key: captureQueueKey, value: true)
    var description = AudioComponentDescription(componentType: kAudioUnitType_Output,
      componentSubType: kAudioUnitSubType_VoiceProcessingIO, componentManufacturer: kAudioUnitManufacturer_Apple,
      componentFlags: 0, componentFlagsMask: 0)
    guard let component = AudioComponentFindNext(nil, &description) else { throw Self.error(-1) }
    try Self.check(AudioComponentInstanceNew(component, &unit))
    guard let unit else { throw Self.error(-1) }
    do {
      var enabled: UInt32 = 1
      try Self.check(AudioUnitSetProperty(unit, kAudioOutputUnitProperty_EnableIO, kAudioUnitScope_Input, 1, &enabled, 4))
      try Self.check(AudioUnitSetProperty(unit, kAudioOutputUnitProperty_EnableIO, kAudioUnitScope_Output, 0, &enabled, 4))
      try configureFormat(unit)
      var maximum = maximumFrames
      try Self.check(AudioUnitSetProperty(unit, kAudioUnitProperty_MaximumFramesPerSlice, kAudioUnitScope_Global, 0, &maximum, 4))
      // The capture callback supplies microphoneBuffer to AudioUnitRender.
      var allocate: UInt32 = 0
      try Self.check(AudioUnitSetProperty(unit, kAudioUnitProperty_ShouldAllocateBuffer, kAudioUnitScope_Output, 1, &allocate, 4))
      var bypass: UInt32 = 0
      try Self.check(AudioUnitSetProperty(unit, kAUVoiceIOProperty_BypassVoiceProcessing, kAudioUnitScope_Global, 0, &bypass, 4))
      var render = AURenderCallbackStruct(inputProc: Self.render, inputProcRefCon: Unmanaged.passUnretained(self).toOpaque())
      var capture = AURenderCallbackStruct(inputProc: Self.capture, inputProcRefCon: Unmanaged.passUnretained(self).toOpaque())
      try Self.check(AudioUnitSetProperty(unit, kAudioUnitProperty_SetRenderCallback, kAudioUnitScope_Input, 0,
        &render, UInt32(MemoryLayout<AURenderCallbackStruct>.size)))
      try Self.check(AudioUnitSetProperty(unit, kAudioOutputUnitProperty_SetInputCallback, kAudioUnitScope_Global, 1,
        &capture, UInt32(MemoryLayout<AURenderCallbackStruct>.size)))
      try Self.check(AudioUnitInitialize(unit))
      try Self.disableAutomaticGainControl(unit)
    } catch {
      AudioComponentInstanceDispose(unit); self.unit = nil
      throw error
    }
  }

  private func configureFormat(_ unit: AudioUnit) throws {
    var stream = AudioStreamBasicDescription(mSampleRate: sampleRate, mFormatID: kAudioFormatLinearPCM,
      mFormatFlags: kAudioFormatFlagIsSignedInteger | kAudioFormatFlagIsPacked,
      mBytesPerPacket: 2, mFramesPerPacket: 1, mBytesPerFrame: 2, mChannelsPerFrame: 1, mBitsPerChannel: 16, mReserved: 0)
    let size = UInt32(MemoryLayout<AudioStreamBasicDescription>.size)
    try Self.check(AudioUnitSetProperty(unit, kAudioUnitProperty_StreamFormat, kAudioUnitScope_Input, 0, &stream, size))
    try Self.check(AudioUnitSetProperty(unit, kAudioUnitProperty_StreamFormat, kAudioUnitScope_Output, 1, &stream, size))
  }
  private static func disableAutomaticGainControl(_ unit: AudioUnit) throws {
    // Keep AEC and noise suppression, without amplifying settling speaker echo.
    var value: UInt32 = 0
    try check(AudioUnitSetProperty(unit, kAUVoiceIOProperty_VoiceProcessingEnableAGC,
      kAudioUnitScope_Global, 1, &value, 4))
    var size: UInt32 = 4
    try check(AudioUnitGetProperty(unit, kAUVoiceIOProperty_VoiceProcessingEnableAGC,
      kAudioUnitScope_Global, 1, &value, &size))
    guard value == 0 else { throw error(-2) }
  }
  private static func error(_ code: OSStatus) -> NSError { NSError(domain: "BanteraPhoneAudio", code: Int(code)) }
  private static func check(_ status: OSStatus) throws { if status != noErr { throw error(status) } }
  func start() throws {
    guard let unit else { throw Self.error(-1) }
    try Self.check(AudioOutputUnitStart(unit))
    guard echoCancellationEnabled else {
      AudioOutputUnitStop(unit)
      throw Self.error(-2)
    }
    running = true
  }
  func updateSampleRate(_ rate: Double) throws {
    guard rate.isFinite, rate > 0 else { throw Self.error(-1) }
    guard abs(rate - sampleRate) > 0.5 else { return }
    guard let unit else { throw Self.error(-1) }
    // Stop callbacks before replacing their format, buffers, or converters.
    try Self.check(AudioOutputUnitStop(unit))
    running = false
    lock.lock(); captureGeneration += 1; lock.unlock()
    try Self.check(AudioUnitUninitialize(unit))
    drainCaptureQueue()
    var remaining = [Int16]()
    lock.lock()
    remaining.reserveCapacity(count)
    for offset in 0..<count { remaining.append(samples[(readIndex + offset) % capacity]) }
    lock.unlock()
    let oldData = remaining.withUnsafeBytes { Data($0) }
    let resampled = try PcmConverter(from: sampleRate, to: rate).convert(oldData)
    let nextCapture = try PcmConverter(from: rate, to: 16000)
    let nextPlayback = try PcmConverter(from: 24000, to: rate)
    captureQueue.sync { captureConverter = nextCapture }
    playbackConverter = nextPlayback
    lock.lock()
    sampleRate = rate
    capacity = max(Int(rate * 90), resampled.count / 2 + 1)
    samples = [Int16](repeating: 0, count: capacity)
    readIndex = 0; writeIndex = 0; count = 0
    appendLocked(resampled)
    playbackGeneration += 1
    let version = playbackGeneration
    let finishOutput = count == 0 && awaitingOutput
    lock.unlock()
    try configureFormat(unit)
    try Self.check(AudioUnitInitialize(unit))
    try Self.disableAutomaticGainControl(unit)
    try start()
    // Any final buffer submitted on the old route is absent from the queue.
    // Its old drain callback is invalidated; finish it only once on this route.
    if finishOutput { scheduleDrain(version) }
  }
  func stop() {
    if let unit {
      AudioOutputUnitStop(unit)
      running = false
      lock.lock(); captureGeneration += 1; lock.unlock()
      AudioUnitUninitialize(unit)
      AudioComponentInstanceDispose(unit)
      self.unit = nil
    }
    drainCaptureQueue()
    clear()
  }
  private func drainCaptureQueue() {
    // A queued conversion can own the last reference. Its release may run
    // deinit here; synchronously waiting on this same queue would deadlock.
    if DispatchQueue.getSpecific(key: captureQueueKey) != true { captureQueue.sync { } }
  }
  deinit { stop(); microphoneBuffer.deallocate() }

  func feed(_ data: Data) throws {
    guard !data.isEmpty, data.count % 2 == 0 else { throw Self.error(-1) }
    let converted = try playbackConverter.convert(data)
    lock.lock(); defer { lock.unlock() }
    guard converted.count / 2 <= capacity - count else { throw Self.error(-1) }
    appendLocked(converted)
    progress.enqueue(data.count / 2)
    awaitingOutput = count > 0
    playbackGeneration += 1
  }
  private func appendLocked(_ data: Data) {
    let incoming = data.count / 2
    data.withUnsafeBytes { bytes in
      for index in 0..<incoming {
        samples[writeIndex] = Int16(littleEndian: bytes.loadUnaligned(fromByteOffset: index * 2, as: Int16.self))
        writeIndex = (writeIndex + 1) % capacity
      }
    }
    count += incoming
  }
  func clear() {
    playbackConverter.reset()
    lock.lock()
    readIndex = 0; writeIndex = 0; count = 0; awaitingOutput = false; playbackGeneration += 1
    progress.clear()
    lock.unlock()
  }

  private func scheduleDrain(_ version: Int) {
    DispatchQueue.main.async { [weak self] in
      guard let self else { return }
      // Rendering submits a buffer before the hardware finishes playing it.
      let session = AVAudioSession.sharedInstance()
      let delay = session.outputLatency + session.ioBufferDuration
      DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
        guard let self, self.running else { return }
        self.lock.lock()
        let complete = self.count == 0 && self.playbackGeneration == version && self.awaitingOutput
        if complete { self.awaitingOutput = false }
        self.lock.unlock()
        if complete { self.onDrained() }
      }
    }
  }
  private static let render: AURenderCallback = { context, _, _, _, frames, buffers in
    let owner = Unmanaged<BanteraPhoneAudio>.fromOpaque(context).takeUnretainedValue()
    guard let buffers, let data = buffers.pointee.mBuffers.mData else { return noErr }
    let output = data.assumingMemoryBound(to: Int16.self)
    owner.lock.lock()
    let available = min(Int(frames), owner.count)
    for index in 0..<available {
      output[index] = owner.samples[owner.readIndex]
      owner.readIndex = (owner.readIndex + 1) % owner.capacity
    }
    if available < Int(frames) { output.advanced(by: available).update(repeating: 0, count: Int(frames) - available) }
    owner.count -= available
    owner.renderCallbacks += 1
    let rate = owner.sampleRate
    let version = owner.playbackGeneration
    let drained = available > 0 && owner.count == 0
    if available > 0 { owner.progress.render(available, sampleRate: owner.sampleRate, drained: drained) }
    owner.lock.unlock()
    owner.echoGuard.appendRender(UnsafeBufferPointer(start: output, count: Int(frames)), sampleRate: rate)
    buffers.pointee.mBuffers.mDataByteSize = frames * 2
    if drained { owner.scheduleDrain(version) }
    return noErr
  }

  private static let capture: AURenderCallback = { context, flags, time, _, frames, _ in
    let owner = Unmanaged<BanteraPhoneAudio>.fromOpaque(context).takeUnretainedValue()
    guard frames <= owner.maximumFrames, let unit = owner.unit else { return noErr }
    owner.lock.lock()
    let generation = owner.captureGeneration
    let speaker = owner.speakerOutput
    owner.lock.unlock()
    // AudioUnitRender may invoke output rendering. Never hold our lock across it.
    var buffer = AudioBufferList(mNumberBuffers: 1,
      mBuffers: AudioBuffer(mNumberChannels: 1, mDataByteSize: frames * 2, mData: owner.microphoneBuffer))
    let status = AudioUnitRender(unit, flags, time, 1, frames, &buffer)
    guard status == noErr else { return status }
    let bytes = Data(bytes: owner.microphoneBuffer, count: Int(frames) * 2)
    owner.lock.lock()
    guard owner.captureGeneration == generation else { owner.lock.unlock(); return noErr }
    owner.captureQueue.async { [weak owner] in
      guard let owner else { return }
      owner.lock.lock()
      let current = owner.captureGeneration == generation
      owner.lock.unlock()
      guard current else { return }
      do {
        let converted = try owner.captureConverter.convert(bytes)
        let filtered = owner.echoGuard.processCapture(converted, speaker: speaker)
        DispatchQueue.main.async { [weak owner] in
          guard let owner, owner.running, owner.captureGeneration == generation, !converted.isEmpty else { return }
          owner.onInput(filtered)
        }
      } catch {
        DispatchQueue.main.async { [weak owner] in
          guard let owner, owner.captureGeneration == generation else { return }
          owner.conversionError = "capture-resample"
        }
      }
    }
    owner.lock.unlock()
    return noErr
  }
}


/// Offline amplitude analysis only: never activates or changes the audio session.
private final class BanteraWaveformBridge {
  private let channel: FlutterMethodChannel
  private let queue = DispatchQueue(label: "bantera.waveform", qos: .utility)
  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: "bantera/audio_waveform", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "extract", let args = call.arguments as? [String: Any],
            let path = args["path"] as? String else { result(FlutterMethodNotImplemented); return }
      self?.queue.async {
        let peaks = (try? Self.extract(path)) ?? []
        DispatchQueue.main.async { result(peaks) }
      }
    }
  }
  static func extract(_ path: String) throws -> [Double] {
    let file = try AVAudioFile(forReading: URL(fileURLWithPath: path), commonFormat: .pcmFormatFloat32, interleaved: false)
    let format = file.processingFormat
    guard file.length > 0, format.sampleRate > 0, format.channelCount <= 8,
          Double(file.length) / format.sampleRate <= 600,
          let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: 4096) else { return [] }
    var peaks = [Double](repeating: 0, count: 64)
    var position: Int64 = 0
    let deadline = Date().addingTimeInterval(10)
    while position < file.length {
      guard Date() < deadline else { return [] }
      try file.read(into: buffer)
      guard buffer.frameLength > 0, let samples = buffer.floatChannelData else { break }
      for frame in 0..<Int(buffer.frameLength) {
        let bucket = min(63, Int((position + Int64(frame)) * 64 / file.length))
        for c in 0..<Int(format.channelCount) {
          let value = abs(Double(samples[c][frame]))
          if value.isFinite { peaks[bucket] = max(peaks[bucket], min(1, value)) }
        }
      }
      position += Int64(buffer.frameLength)
    }
    return peaks
  }
}
