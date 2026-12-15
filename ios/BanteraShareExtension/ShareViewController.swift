import AVFoundation
import SwiftUI
import UIKit
import UniformTypeIdentifiers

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

private enum SharedVideo {
    case instagram(InstagramVideo)
    case movie(URL)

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
        let providers = items.flatMap { $0.attachments ?? [] }
        var texts = items.compactMap { $0.attributedContentText?.string }
        for provider in providers {
            try Task.checkCancellation()
            for type in [UTType.url, .plainText] where provider.hasItemConformingToTypeIdentifier(type.identifier) {
                if type == .url && provider.hasItemConformingToTypeIdentifier(UTType.fileURL.identifier) { continue }
                let text: String = await withCheckedContinuation { continuation in
                    provider.loadItem(forTypeIdentifier: type.identifier, options: nil) { item, _ in
                        let text = (item as? URL)?.absoluteString ?? (item as? String)
                            ?? (item as? Data).flatMap { String(data: $0, encoding: .utf8) }
                        continuation.resume(returning: text ?? "")
                    }
                }
                texts.append(text)
            }
        }
        let detector = try NSDataDetector(types: NSTextCheckingResult.CheckingType.link.rawValue)
        var seen = Set<URL>()
        let links = texts.flatMap { text in
            detector.matches(in: text, range: NSRange(text.startIndex..., in: text))
                .compactMap { $0.url.flatMap(InstagramLink.canonicalURL) }
        }.filter { seen.insert($0).inserted }

        // Prefer the post itself over any preview supplied by the host.
        var videos = [SharedVideo]()
        if !links.isEmpty {
            var failure: Error?
            var seenVideos = Set<URL>()
            for link in links.prefix(20) {
                try Task.checkCancellation()
                do {
                    let matches = try await importer.resolve(link)
                    videos += matches.filter { seenVideos.insert($0.url).inserted }.map(SharedVideo.instagram)
                } catch {
                    failure = error
                }
            }
            if videos.isEmpty, let failure { throw failure }
            return videos
        }

        // Instagram and other share hosts may supply actual movies instead of links.
        for provider in providers {
            try Task.checkCancellation()
            guard let type = [UTType.movie, .video].first(where: {
                provider.hasItemConformingToTypeIdentifier($0.identifier)
            }) else { continue }
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            do {
                let file = try await copyMovie(provider, type: type)
                try await InstagramVideoImporter.validate(file)
                videos.append(.movie(file))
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
    @State private var finished = false
    @State private var task: Task<Void, Never>?

    var body: some View {
        VStack(spacing: 20) {
            Text(verbatim: "Bantera").font(.headline)
            if let message {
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
            Button(message == nil ? LocalizedStringKey("share.cancel") : "share.close") {
                finish(cancelled: message == nil)
            }
            .buttonStyle(.bordered)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            guard task == nil else { return }
            task = Task { await load() }
        }
        .onDisappear { task?.cancel() }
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
            // Share extensions may be denied an app switch. The file is already
            // queued, so manual launch and automatic launch use the same path.
            message = "share.saved"
            context.open(URL(string: "bantera://practice/video")!) { opened in
                if opened { Task { @MainActor in finish(cancelled: false) } }
            }
        } catch {
            showError(error)
        }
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
