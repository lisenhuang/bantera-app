import AVFoundation
import Foundation
import ImageIO

/// Same on-device resolution order and limits as Stereo Shift. Keep the
/// ephemeral session alive through preview selection and the final download.
final class InstagramVideoImporter: Sendable {
    private let session: URLSession

    init() {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.httpMaximumConnectionsPerHost = 4
        configuration.timeoutIntervalForRequest = 30
        configuration.timeoutIntervalForResource = 180
        session = URLSession(configuration: configuration)
    }

    deinit { session.invalidateAndCancel() }

    func resolve(_ url: URL) async throws -> [InstagramVideo] {
        guard let post = InstagramLink.canonicalURL(url) else { throw InstagramImportError.invalidLink }
        do {
            let embed = try await page(post.appendingPathComponent("embed", isDirectory: true))
            if let videos = try InstagramPost.publicEmbedCandidates(in: embed, postURL: post) {
                return videos
            }
        } catch InstagramImportError.unavailable {
            // Some posts only expose video in the public post HTML.
        }
        let html = try await page(post)
        return try InstagramPost.candidates(in: html, postURL: post)
    }

    private func page(_ url: URL) async throws -> String {
        let (file, mime) = try await fetch(url, media: false, limitMB: 4)
        defer { try? FileManager.default.removeItem(at: file) }
        guard mime == "text/html", let html = try? String(contentsOf: file, encoding: .utf8) else {
            throw InstagramImportError.unavailable
        }
        return html
    }

    func thumbnail(_ url: URL) async throws -> CGImage {
        let (file, mime) = try await fetch(url, media: true, limitMB: 8)
        defer { try? FileManager.default.removeItem(at: file) }
        guard mime.hasPrefix("image/"), let source = CGImageSourceCreateWithURL(file as CFURL, nil),
              let image = CGImageSourceCreateThumbnailAtIndex(source, 0, [
                kCGImageSourceCreateThumbnailFromImageAlways: true,
                kCGImageSourceCreateThumbnailWithTransform: true,
                kCGImageSourceThumbnailMaxPixelSize: 320,
                kCGImageSourceShouldCacheImmediately: true
              ] as CFDictionary) else { throw InstagramImportError.invalidMedia }
        return image
    }

    func download(_ video: InstagramVideo) async throws -> URL {
        let (file, mime) = try await fetch(video.url, media: true, limitMB: 250)
        defer { try? FileManager.default.removeItem(at: file) }
        guard mime.hasPrefix("video/") || mime == "application/octet-stream" else {
            throw InstagramImportError.invalidMedia
        }
        // AVFoundation needs a movie extension instead of URLSession's .tmp.
        let destination = file.deletingPathExtension().appendingPathExtension(mime == "video/quicktime" ? "mov" : "mp4")
        try FileManager.default.moveItem(at: file, to: destination)
        return destination
    }

    static func validate(_ file: URL) async throws {
        let asset = AVURLAsset(url: file)
        let tracks = try await asset.loadTracks(withMediaType: .video)
        let duration = try await asset.load(.duration)
        guard !tracks.isEmpty, duration.seconds.isFinite, duration.seconds > 0 else {
            throw InstagramImportError.invalidMedia
        }
    }

    private func fetch(_ url: URL, media: Bool, limitMB: Int64) async throws -> (URL, String) {
        try Task.checkCancellation()
        let limit = limitMB * 1_024 * 1_024
        let delegate = InstagramDownloadGuard(limit: limit, media: media)
        guard delegate.allows(url) else { throw InstagramImportError.unavailable }
        var request = URLRequest(url: url)
        request.setValue(media ? "video/*, image/*" : "text/html", forHTTPHeaderField: "Accept")
        let file: URL
        let response: URLResponse
        do {
            (file, response) = try await session.download(for: request, delegate: delegate)
        } catch {
            if delegate.exceededLimit { throw InstagramImportError.tooLarge }
            throw error
        }
        do {
            try Task.checkCancellation()
            guard let http = response as? HTTPURLResponse, let finalURL = http.url, delegate.allows(finalURL) else {
                throw InstagramImportError.unavailable
            }
            if http.statusCode == 429 { throw InstagramImportError.rateLimited }
            if !media, http.statusCode == 401 || finalURL.path.hasPrefix("/accounts/login") {
                throw InstagramImportError.loginRequired
            }
            guard (200...299).contains(http.statusCode) else { throw InstagramImportError.unavailable }
            let size = try file.resourceValues(forKeys: [.fileSizeKey]).fileSize ?? 0
            guard size <= limit else { throw InstagramImportError.tooLarge }
            return (file, response.mimeType ?? "")
        } catch {
            try? FileManager.default.removeItem(at: file)
            throw error
        }
    }
}

private final class InstagramDownloadGuard: NSObject, URLSessionTaskDelegate, @unchecked Sendable {
    private let limit: Int64
    private let media: Bool
    private let lock = NSLock()
    private var oversized = false
    private var observation: NSKeyValueObservation?
    var exceededLimit: Bool { lock.withLock { oversized } }

    init(limit: Int64, media: Bool) {
        self.limit = limit
        self.media = media
    }

    func allows(_ url: URL) -> Bool {
        media ? InstagramPost.allowsMediaURL(url) : InstagramPost.allowsPageURL(url)
    }

    // Async downloads don't deliver didWriteData. Observe both reported and actual sizes.
    func urlSession(_ session: URLSession, didCreateTask task: URLSessionTask) {
        observation = task.progress.observe(\.fractionCompleted, options: [.initial, .new]) { [weak self, weak task] _, _ in
            guard let self, let task else { return }
            if task.countOfBytesReceived > self.limit || task.countOfBytesExpectedToReceive > self.limit {
                self.lock.withLock { self.oversized = true }
                task.cancel()
            }
        }
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, willPerformHTTPRedirection response: HTTPURLResponse,
                    newRequest request: URLRequest, completionHandler: @escaping (URLRequest?) -> Void) {
        completionHandler(request.url.map(allows) == true ? request : nil)
    }
}
