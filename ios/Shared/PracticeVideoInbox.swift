import Foundation

/// The extension publishes a complete share before asking iOS to wake Runner.
/// The wake-up URL never supplies a path, post identifier or media URL.
struct PracticeVideoInbox {
    static let notificationID = "bantera.practice.video.ready"
    static let handoffURL = URL(string: "bantera://practice/video")!
    let directory: URL

    static func shared() throws -> Self {
        guard let root = FileManager.default.containerURL(
            forSecurityApplicationGroupIdentifier: "group.bantera.lisenhuang.com"
        ) else { throw CocoaError(.fileNoSuchFile) }
        let folder = root.appendingPathComponent("Library/Caches/PracticeVideoInbox", isDirectory: true)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        return Self(directory: folder)
    }

    /// Keep links and their optional fallback movies together as one queue entry.
    /// The host's item providers expire as soon as the extension completes.
    func publish(links: [URL], movies: [URL]) throws {
        try Task.checkCancellation()
        let posts = links.prefix(20).compactMap(InstagramLink.sharedURL)
        guard !posts.isEmpty || !movies.isEmpty else { throw InstagramImportError.invalidMedia }
        if posts.isEmpty, movies.count == 1 {
            return try publish(movies[0], instagram: false)
        }

        let manager = FileManager.default
        let id = UUID().uuidString
        let staging = directory.appendingPathComponent(".\(id)", isDirectory: true)
        try manager.createDirectory(at: staging, withIntermediateDirectories: false)
        defer { try? manager.removeItem(at: staging) }
        try JSONEncoder().encode(posts).write(to: staging.appendingPathComponent("links.json"))
        for (index, file) in movies.enumerated() {
            try Task.checkCancellation()
            let name = "\(index).\(file.pathExtension)"
            try manager.moveItem(at: file, to: staging.appendingPathComponent(name))
        }
        try Task.checkCancellation()
        try manager.moveItem(at: staging, to: directory.appendingPathComponent("\(id).share", isDirectory: true))
    }

    static func contents(of folder: URL) throws -> (links: [URL], movies: [URL]) {
        let data = try Data(contentsOf: folder.appendingPathComponent("links.json"))
        let links = try JSONDecoder().decode([URL].self, from: data).prefix(20).compactMap(InstagramLink.sharedURL)
        let movies = try FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil)
            .filter { ["mp4", "mov", "m4v"].contains($0.pathExtension) }
            .sorted { $0.lastPathComponent.compare($1.lastPathComponent, options: .numeric) == .orderedAscending }
        return (links, movies)
    }

    func publish(_ file: URL, instagram: Bool) throws {
        try Task.checkCancellation()
        let manager = FileManager.default
        let id = UUID().uuidString
        let staging = directory.appendingPathComponent(".\(id)")
        defer { try? manager.removeItem(at: staging) }
        try manager.moveItem(at: file, to: staging)
        // A movie from Photos can be years older than a previous share.
        try manager.setAttributes([.modificationDate: Date()], ofItemAtPath: staging.path)
        let prefix = instagram ? "Instagram" : "Video"
        let name = "\(prefix)-\(id.prefix(8)).\(file.pathExtension)"
        try Task.checkCancellation()
        try manager.moveItem(at: staging, to: directory.appendingPathComponent(name))
    }

    enum ClaimError: Error { case presentationBusy }

    /// Moving into Runner's temporary directory claims the share exactly once.
    /// Only request a retry when there is actually a share waiting.
    func take(whenReady ready: Bool = true) throws -> URL? {
        let manager = FileManager.default
        let items = try manager.contentsOfDirectory(
            at: directory, includingPropertiesForKeys: [.contentModificationDateKey], options: .skipsHiddenFiles
        ).filter { ["mp4", "mov", "m4v", "share"].contains($0.pathExtension) }
        func timestamp(_ url: URL) -> Date {
            (try? url.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate) ?? .distantPast
        }
        guard let file = items.min(by: { timestamp($0) < timestamp($1) }) else { return nil }
        guard ready else { throw ClaimError.presentationBusy }
        let target = manager.temporaryDirectory.appendingPathComponent(file.lastPathComponent)
        try manager.moveItem(at: file, to: target)
        return target
    }
}

/// A host may decline, never reply, or reply after the user retries. Only the
/// current attempt can finish the share. A retry never republishes the input.
enum PracticeVideoHandoff: Equatable {
    case preparing
    case opening(UUID)
    case manual
    case finished

    mutating func begin() -> UUID? {
        guard self == .preparing || self == .manual else { return nil }
        let id = UUID()
        self = .opening(id)
        return id
    }

    mutating func resolve(_ id: UUID, opened: Bool) {
        guard self == .opening(id) else { return }
        self = opened ? .finished : .manual
    }
}
