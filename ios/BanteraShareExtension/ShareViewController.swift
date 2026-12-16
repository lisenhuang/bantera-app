import SwiftUI
import UIKit
import UniformTypeIdentifiers
import UserNotifications

final class ShareViewController: UIViewController {
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard children.isEmpty, let context = extensionContext else { return }
        let root = PracticeShareView(context: context) { [weak self] completion in
            // Share extensions aren't guaranteed an application in the responder chain.
            // Match Stereo Shift and Morphiqo, with a manual fallback when unavailable.
            var responder: UIResponder? = self
            while let current = responder {
                if let application = current as? UIApplication {
                    application.open(PracticeVideoInbox.handoffURL, options: [:], completionHandler: completion)
                    return
                }
                responder = current.next
            }
            completion(false)
        }
        let host = UIHostingController(rootView: root)
        addChild(host)
        host.view.frame = view.bounds
        host.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(host.view)
        host.didMove(toParent: self)
    }
}

private final class ShareInput {
    private let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)

    deinit { try? FileManager.default.removeItem(at: directory) }

    func publish(_ items: [NSExtensionItem]) async throws {
        let links = try await InstagramLink.links(in: items)
        let movies = try await attachedMovies(in: items.flatMap { $0.attachments ?? [] })
        try PracticeVideoInbox.shared().publish(links: links, movies: movies)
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
}

private struct PracticeShareView: View {
    let context: NSExtensionContext
    let openApp: (@escaping (Bool) -> Void) -> Void
    @State private var message: LocalizedStringKey?
    @State private var handoff = PracticeVideoHandoff.preparing
    @State private var notified = false
    @State private var task: Task<Void, Never>?

    var body: some View {
        VStack(spacing: 20) {
            Text(verbatim: "Bantera").font(.headline)
            switch handoff {
            case .preparing:
                if let message {
                    Text(message)
                    Button("share.close") { finish() }
                } else {
                    ProgressView("share.loading")
                    Button("share.cancel") { finish(cancelled: true) }
                }
            case .opening(let id):
                ProgressView("share.opening")
                    .task(id: id) {
                        try? await Task.sleep(for: .seconds(4))
                        guard !Task.isCancelled else { return }
                        handoff.resolve(id, opened: false)
                    }
            case .manual:
                ViewThatFits(in: .vertical) {
                    fallback.fixedSize(horizontal: false, vertical: true)
                    ScrollView { fallback }
                }
                .task { await notifyIfAllowed() }
                Button("share.done") { finish() }
            case .finished:
                EmptyView()
            }
        }
        .multilineTextAlignment(.center)
        .buttonStyle(.bordered)
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            guard task == nil else { return }
            task = Task {
                do {
                    try await ShareInput().publish(context.inputItems as? [NSExtensionItem] ?? [])
                    try Task.checkCancellation()
                    launch()
                } catch InstagramImportError.invalidMedia {
                    message = "share.noVideos"
                } catch {
                    if !Task.isCancelled { message = "share.failed" }
                }
            }
        }
        .onDisappear { task?.cancel() }
    }

    private var fallback: some View {
        VStack(spacing: 20) {
            Text("share.openManually")
            Button("share.open") { launch() }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .tint(Color(red: 0.42, green: 0.31, blue: 0.90))
        }
    }

    private func launch() {
        guard let id = handoff.begin() else { return }
        openApp { opened in
            guard handoff == .opening(id) else { return }
            handoff.resolve(id, opened: opened)
            if opened { context.completeRequest(returningItems: nil, completionHandler: nil) }
        }
    }

    private func finish(cancelled: Bool = false) {
        guard handoff != .finished else { return }
        handoff = .finished
        task?.cancel()
        if cancelled {
            context.cancelRequest(withError: CocoaError(.userCancelled))
        } else {
            context.completeRequest(returningItems: nil, completionHandler: nil)
        }
    }

    private func notifyIfAllowed() async {
        guard !notified else { return }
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
        notified = true
        try? await center.add(request)
    }
}
