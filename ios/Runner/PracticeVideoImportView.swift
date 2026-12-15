import AVFoundation
import SwiftUI
import UIKit

/// Runner owns network requests, selection and validation. Flutter serializes
/// imports and checks that practice can be presented both before and after this sheet.
@available(iOS 26.0, *)
struct PracticeVideoImportView: View {
    let folder: URL
    let complete: (URL?) -> Void
    @State private var importer = InstagramVideoImporter()
    @State private var videos = [SharedVideo]()
    @State private var selection: Int?
    @State private var message: LocalizedStringKey?
    @State private var finished = false
    @State private var task: Task<Void, Never>?

    static func present(_ folder: URL, from presenter: UIViewController, completion: @escaping (URL?) -> Void) {
        let view = PracticeVideoImportView(folder: folder) { [weak presenter] movie in
            try? FileManager.default.removeItem(at: folder)
            presenter?.dismiss(animated: true) { completion(movie) }
        }
        let host = UIHostingController(rootView: view)
        host.isModalInPresentation = true
        presenter.present(host, animated: true)
    }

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
                                VideoTile(video: videos[index], importer: importer, number: index + 1)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            } else {
                ProgressView("share.loading")
            }
            Button(message == nil ? LocalizedStringKey("share.cancel") : "share.close") {
                finish(nil)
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

    private func finish(_ movie: URL?) {
        guard !finished else { return }
        finished = true
        task?.cancel()
        complete(movie)
    }

    private func load() async {
        do {
            let input = try PracticeVideoInbox.contents(of: folder)
            videos = try await SharedVideo.load(links: input.links, resolve: importer.resolve) { input.movies }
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
            switch video {
            case .movie(let file):
                try accept(file, prefix: "Video")
            case .instagram(let video):
                let file = try await importer.download(video)
                defer { try? FileManager.default.removeItem(at: file) }
                try await InstagramVideoImporter.validate(file)
                try accept(file, prefix: "Instagram")
            }
        } catch {
            showError(error)
        }
    }

    private func accept(_ file: URL, prefix: String) throws {
        try Task.checkCancellation()
        let name = "\(prefix)-\(UUID().uuidString.prefix(8)).\(file.pathExtension)"
        let target = FileManager.default.temporaryDirectory.appendingPathComponent(name)
        try FileManager.default.moveItem(at: file, to: target)
        finish(target)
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

@available(iOS 26.0, *)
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

@available(iOS 26.0, *)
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
