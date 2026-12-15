import AVFoundation
import SwiftUI
import UIKit
import UniformTypeIdentifiers
import UserNotifications

final class ShareViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        guard let context = extensionContext else { return }
        let host = UIHostingController(rootView: PracticeShareView(context: context))
        addChild(host)
        host.view.frame = view.bounds
        host.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(host.view)
        host.didMove(toParent: self)
    }
}

private extension SharedVideo {
    func thumbnail(using importer: InstagramVideoImporter) async throws -> CGImage? {
        switch self {
        case .instagram(let video):
            guard let url = video.thumbnailURL else { return nil }
            return try await importer.thumbnail(url)
        case .movie(let file):
            let generator = AVAssetImageGenerator(asset: AVURLAsset(url: file))
            generator.appliesPreferredTrackTransform = true
            generator.maximumSize = CGSize(width: 320, height: 320)
            return try await generator.image(at: .zero).image
        }
    }
}

private final class ShareInput {
    let importer = InstagramVideoImporter()
    private let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)

    deinit { try? FileManager.default.removeItem(at: directory) }

    func videos(in items: [NSExtensionItem]) async throws -> [SharedVideo] {
        let links = try await InstagramLink.links(in: items)
        return try await SharedVideo.load(links: links, resolve: importer.resolve) {
            try await attachedMovies(in: items.flatMap { $0.attachments ?? [] })
        }
    }

    private func attachedMovies(in providers: [NSItemProvider]) async throws -> [URL] {
        var videos = [URL]()
        for provider in providers {
            try Task.checkCancellation()
            guard let type = [UTType.movie, .video].first(where: {
                provider.hasItemConformingToTypeIdentifier($0.identifier)
            }) else { continue }
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            do {
                let file = try await copyMovie(provider, type: type)
                try await InstagramVideoImporter.validate(file)
                videos.append(file)
            } catch {
                // A broken attachment must not hide other valid videos.
                try Task.checkCancellation()
            }
        }
        return videos
    }

    private func copyMovie(_ provider: NSItemProvider, type: UTType) async throws -> URL {
        let target = directory.appendingPathComponent(UUID().uuidString)
        return try await withCheckedThrowingContinuation { continuation in
            provider.loadFileRepresentation(forTypeIdentifier: type.identifier) { file, error in
                do {
                    if let error { throw error }
                    guard let file else { throw InstagramImportError.invalidMedia }
                    let ext = file.pathExtension.lowercased()
                    let destination = target.appendingPathExtension(["mp4", "m4v", "mov"].contains(ext) ? ext : "mov")
                    // The provider's temporary URL expires as soon as this callback returns.
                    try FileManager.default.copyItem(at: file, to: destination)
                    continuation.resume(returning: destination)
                } catch {
                    continuation.resume(throwing: error)
                }
            }
        }
    }

    func publish(_ video: SharedVideo) async throws {
        let inbox = try PracticeVideoInbox.shared()
        switch video {
        case .movie(let file):
            try inbox.publish(file, instagram: false)
        case .instagram(let video):
            let file = try await importer.download(video)
            defer { try? FileManager.default.removeItem(at: file) }
            try await InstagramVideoImporter.validate(file)
            try inbox.publish(file, instagram: true)
        }
    }
}

private struct PracticeShareView: View {
    let context: NSExtensionContext
    @State private var input = ShareInput()
    @State private var videos = [SharedVideo]()
    @State private var selection: Int?
    @State private var message: LocalizedStringKey?
    @State private var saved = false
    @State private var attemptedOpen = false
    @State private var finished = false
    @State private var task: Task<Void, Never>?

    var body: some View {
        VStack(spacing: 20) {
            Text(verbatim: "Bantera").font(.headline)
            if saved {
                ViewThatFits(in: .vertical) {
                    savedVideo.fixedSize(horizontal: false, vertical: true)
                    ScrollView { savedVideo }
                }
            } else if let message {
                Text(message).multilineTextAlignment(.center)
            } else if videos.count > 1 && selection == nil {
                Text("share.choose").font(.title3.bold())
                ScrollView {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 130))], spacing: 12) {
                        ForEach(videos.indices, id: \.self) { index in
                            Button {
                                guard selection == nil else { return }
                                selection = index
                                task = Task { await save(videos[index]) }
                            } label: {
                                VideoTile(video: videos[index], importer: input.importer, number: index + 1)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            } else {
                ProgressView("share.loading")
            }
            if !saved {
                Button(message == nil ? LocalizedStringKey("share.cancel") : "share.close") {
                    finish(cancelled: message == nil)
                }
                .buttonStyle(.bordered)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            guard task == nil else { return }
            task = Task { await load() }
        }
        .onDisappear { task?.cancel() }
    }

    private var savedVideo: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.circle.fill")
                .font(.largeTitle)
                .foregroundStyle(.green)
                .accessibilityHidden(true)
            if attemptedOpen {
                Text("share.openManually")
                Button("share.done") { finish(cancelled: false) }
            } else {
                Text("share.saved")
                Button("share.open") {
                    // Show the fallback even if the host never replies to the request.
                    attemptedOpen = true
                    Task {
                        if await context.open(URL(string: "bantera://practice/video")!) {
                            finish(cancelled: false)
                        }
                    }
                }
            }
        }
        .multilineTextAlignment(.center)
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
        .tint(Color(red: 0.42, green: 0.31, blue: 0.90))
    }

    private func finish(cancelled: Bool) {
        guard !finished else { return }
        finished = true
        task?.cancel()
        if cancelled {
            context.cancelRequest(withError: CocoaError(.userCancelled))
        } else {
            context.completeRequest(returningItems: nil, completionHandler: nil)
        }
    }

    private func load() async {
        do {
            videos = try await input.videos(in: context.inputItems as? [NSExtensionItem] ?? [])
            try Task.checkCancellation()
            if videos.isEmpty {
                message = "share.noVideos"
            } else if videos.count == 1 {
                await save(videos[0])
            }
        } catch {
            showError(error)
        }
    }

    private func save(_ video: SharedVideo) async {
        do {
            try await input.publish(video)
            try Task.checkCancellation()
            saved = true
            await notifyIfAllowed()
        } catch {
            showError(error)
        }
    }

    private func notifyIfAllowed() async {
        let center = UNUserNotificationCenter.current()
        let settings = await center.notificationSettings()
        guard !Task.isCancelled, settings.authorizationStatus == .authorized,
              settings.alertSetting == .enabled else { return }
        let content = UNMutableNotificationContent()
        content.body = NSLocalizedString("share.saved", comment: "Tap to open the shared video in Bantera")
        // One quiet, generic banner. Never include the URL, filename or transcript.
        let request = UNNotificationRequest(
            identifier: PracticeVideoInbox.notificationID, content: content, trigger: nil
        )
        try? await center.add(request)
    }

    private func showError(_ error: Error) {
        guard !Task.isCancelled else { return }
        switch error {
        case InstagramImportError.tooLarge:
            message = "share.tooLarge"
        case InstagramImportError.invalidMedia:
            message = "share.noVideos"
        default:
            message = "share.failed"
        }
    }
}

private struct VideoTile: View {
    let video: SharedVideo
    let importer: InstagramVideoImporter
    let number: Int
    @State private var image: CGImage?

    var body: some View {
        ZStack {
            Color.secondary.opacity(0.12)
            if let image {
                Image(decorative: image, scale: 1).resizable().scaledToFit()
            } else {
                Image(systemName: "film").font(.largeTitle)
            }
        }
        .frame(height: 160)
        .overlay(alignment: .bottomLeading) {
            Label(String(number), systemImage: "play.fill")
                .font(.caption.bold()).padding(8)
                .background(.regularMaterial, in: Capsule()).padding(6)
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .task { image = try? await video.thumbnail(using: importer) }
    }
}
