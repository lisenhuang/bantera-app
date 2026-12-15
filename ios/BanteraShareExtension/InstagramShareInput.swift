import UIKit
import UniformTypeIdentifiers

extension InstagramLink {
    /// Hosts may send a URL, a text representation or just an attributed title.
    static func links(in items: [NSExtensionItem]) async throws -> [URL] {
        let detector = try NSDataDetector(types: NSTextCheckingResult.CheckingType.link.rawValue)
        var links = [URL]()
        for item in items {
            for provider in item.attachments ?? [] {
                for type in [UTType.url, .plainText, .text] where provider.hasItemConformingToTypeIdentifier(type.identifier) {
                    try Task.checkCancellation()
                    let found: [URL] = await withCheckedContinuation { continuation in
                        provider.loadItem(forTypeIdentifier: type.identifier, options: nil) { value, _ in
                            continuation.resume(returning: extract(from: value, detector: detector))
                        }
                    }
                    if !found.isEmpty {
                        links += found
                        break
                    }
                }
            }
            links += extract(from: item.attributedContentText, detector: detector)
            links += extract(from: item.attributedTitle, detector: detector)
        }
        var seen = Set<URL>()
        return links.filter { seen.insert($0).inserted }
    }

    private static func extract(from value: Any?, detector: NSDataDetector) -> [URL] {
        var links = [URL]()
        let text: String
        switch value {
        case let url as URL:
            return sharedURL(url).map { [$0] } ?? []
        case let attributed as NSAttributedString:
            attributed.enumerateAttribute(.link, in: NSRange(location: 0, length: attributed.length)) { link, _, _ in
                let url = link as? URL ?? (link as? String).flatMap(URL.init(string:))
                if let shared = url.flatMap(sharedURL) { links.append(shared) }
            }
            text = attributed.string
        case let string as String:
            text = string
        case let data as Data:
            text = String(decoding: data, as: UTF8.self)
        default:
            return []
        }
        links += detector.matches(in: text, range: NSRange(text.startIndex..., in: text))
            .compactMap { $0.url.flatMap(sharedURL) }
        return links
    }
}
