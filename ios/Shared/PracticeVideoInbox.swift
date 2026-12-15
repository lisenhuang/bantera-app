import Foundation

/// The share extension and Runner have separate sandboxes. Only completed,
/// validated movies are published here. No URL or filename comes from a deep link.
struct PracticeVideoInbox {
    static let notificationID = "bantera.practice.video.ready"
    let directory: URL

    static func shared() throws -> Self {
        guard let root = FileManager.default.containerURL(
            forSecurityApplicationGroupIdentifier: "group.bantera.lisenhuang.com"
        ) else { throw CocoaError(.fileNoSuchFile) }
        let folder = root.appendingPathComponent("Library/Caches/PracticeVideoInbox", isDirectory: true)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        return Self(directory: folder)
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

    /// Moving into Runner's temporary directory claims the share exactly once.
    func take() throws -> URL? {
        let manager = FileManager.default
        let items = try manager.contentsOfDirectory(
            at: directory, includingPropertiesForKeys: [.contentModificationDateKey], options: .skipsHiddenFiles
        ).filter { ["mp4", "mov", "m4v"].contains($0.pathExtension) }
        func timestamp(_ url: URL) -> Date {
            (try? url.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate) ?? .distantPast
        }
        guard let file = items.min(by: { timestamp($0) < timestamp($1) }) else { return nil }
        let target = manager.temporaryDirectory.appendingPathComponent(file.lastPathComponent)
        try manager.moveItem(at: file, to: target)
        return target
    }
}
