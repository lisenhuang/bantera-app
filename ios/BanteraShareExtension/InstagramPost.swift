import Foundation

enum InstagramLink {
    /// Keep only the post identity, without tracking parameters or a carousel index.
    static func canonicalURL(_ url: URL) -> URL? {
        guard let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              components.scheme?.lowercased() == "https",
              let host = components.host?.lowercased(),
              ["instagram.com", "www.instagram.com", "m.instagram.com"].contains(host),
              components.user == nil, components.password == nil,
              components.port == nil || components.port == 443 else { return nil }
        var parts = url.path.split(separator: "/")
        // Instagram's canonical metadata sometimes includes the owner's username.
        if parts.count == 3, parts[0].range(of: "^[A-Za-z0-9_.]+$", options: .regularExpression) != nil {
            parts.removeFirst()
        }
        guard parts.count == 2, ["p", "reel", "reels", "tv"].contains(String(parts[0])),
              parts[1].range(of: "^[A-Za-z0-9_-]+$", options: .regularExpression) != nil else { return nil }
        let kind = parts[0] == "reels" ? "reel" : String(parts[0])
        return URL(string: "https://www.instagram.com/\(kind)/\(parts[1])/")
    }
}

// Video-only adaptation of Stereo Shift's public embed and post parser.
// Each carousel child contributes at most one video, regardless of quality variants.
struct InstagramVideo: Equatable, Sendable {
    let url: URL
    let thumbnailURL: URL?
}

enum InstagramImportError: Error {
    case invalidLink, unavailable, tooLarge, invalidMedia, loginRequired, rateLimited
}

enum InstagramPost {
    static func allowsPageURL(_ url: URL) -> Bool {
        url.scheme?.lowercased() == "https" &&
            ["instagram.com", "www.instagram.com", "m.instagram.com"].contains(url.host?.lowercased() ?? "") &&
            url.user == nil && url.password == nil && (url.port == nil || url.port == 443)
    }

    static func allowsMediaURL(_ url: URL) -> Bool {
        guard url.scheme?.lowercased() == "https", let host = url.host?.lowercased(),
              url.user == nil, url.password == nil, url.port == nil || url.port == 443 else { return false }
        return ["cdninstagram.com", "fbcdn.net"].contains { host == $0 || host.hasSuffix("." + $0) }
    }

    static func candidates(in html: String, postURL: URL) throws -> [InstagramVideo] {
        let tags = matches("<meta\\b[^>]*>", in: html)
        var metadata: [String: String] = [:]
        for tag in tags {
            let attributes = htmlAttributes(in: tag)
            if let key = attributes["property"] ?? attributes["name"], let value = attributes["content"] {
                metadata[key.lowercased()] = value
            }
        }
        // Embedded media identifies the exact post even when Open Graph tags are absent.
        if let embedded = try embeddedCandidate(in: html, postURL: postURL) { return embedded }
        // Ignore previews for other posts and generic login pages.
        guard let canonical = InstagramLink.canonicalURL(postURL),
              let pageURL = metadata["og:url"].flatMap(URL.init(string:)),
              InstagramLink.canonicalURL(pageURL) == canonical else {
            throw InstagramImportError.unavailable
        }
        for key in ["og:video:secure_url", "og:video:url", "og:video"] {
            if let url = metadata[key].flatMap(URL.init(string:)), allowsMediaURL(url) {
                return [InstagramVideo(url: url, thumbnailURL: nil)]
            }
        }
        return []
    }

    private static func embeddedCandidate(in html: String, postURL: URL) throws -> [InstagramVideo]? {
        guard let shortcode = InstagramLink.canonicalURL(postURL)?.lastPathComponent else { return nil }
        let pattern = #"<script\b[^>]*>([\s\S]*?)</script\s*>"#
        guard let regex = try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive]) else { return nil }
        var remainingNodes = 50_000
        for match in regex.matches(in: html, range: NSRange(html.startIndex..., in: html)) {
            guard let range = Range(match.range(at: 1), in: html) else { continue }
            let script = String(html[range])
            guard script.contains(shortcode), let data = script.data(using: .utf8),
                  let root = try? JSONSerialization.jsonObject(with: data) else { continue }
            if let candidate = try candidates(inJSON: root, shortcode: shortcode, remainingNodes: &remainingNodes) {
                return candidate
            }
        }
        return nil
    }

    static func candidates(inJSON root: Any, postURL: URL) throws -> [InstagramVideo]? {
        guard let shortcode = InstagramLink.canonicalURL(postURL)?.lastPathComponent else { return nil }
        var remainingNodes = 50_000
        return try candidates(inJSON: root, shortcode: shortcode, remainingNodes: &remainingNodes)
    }

    private static func candidates(inJSON root: Any, shortcode: String, remainingNodes: inout Int) throws -> [InstagramVideo]? {
        var stack: [(Any, Int)] = [(root, 0)]
        while let (node, depth) = stack.popLast(), remainingNodes > 0 {
            remainingNodes -= 1
            guard depth < 40 else { continue }
            if let object = node as? [String: Any] {
                // Related posts can share the same page payload. Never select
                // a media URL unless its enclosing post matches the shared code.
                if (object["code"] as? String ?? object["shortcode"] as? String) == shortcode {
                    if object["if_not_gated_logged_out"] is NSNull, object["gating_ruling"] is [String: Any] {
                        throw InstagramImportError.loginRequired
                    }
                    // Children belong to the verified parent post; their shortcodes differ.
                    let children = object["carousel_media"] as? [[String: Any]]
                        ?? ((object["edge_sidecar_to_children"] as? [String: Any])?["edges"] as? [[String: Any]])?
                            .compactMap { $0["node"] as? [String: Any] }
                    if let children {
                        var seen = Set<URL>()
                        return children.prefix(30).compactMap(singleCandidate).filter { seen.insert($0.url).inserted }
                    }
                    guard object["media_type"] as? Int != 8,
                          object["__typename"] as? String != "GraphSidecar" else { throw InstagramImportError.unavailable }
                    if let media = singleCandidate(object) { return [media] }
                    if object["media_type"] != nil || object["is_video"] != nil || object["__typename"] as? String == "GraphImage" {
                        return []
                    }
                }
                stack.append(contentsOf: object.values.map { ($0, depth + 1) })
            } else if let array = node as? [Any] {
                stack.append(contentsOf: array.map { ($0, depth + 1) })
            } else if let string = node as? String, string.contains(shortcode),
                      let data = string.data(using: .utf8),
                      let nested = try? JSONSerialization.jsonObject(with: data) {
                stack.append((nested, depth + 1))
            }
        }
        return nil
    }

    private static func singleCandidate(_ object: [String: Any]) -> InstagramVideo? {
        guard object["media_type"] as? Int != 1, object["is_video"] as? Bool != false,
              object["__typename"] as? String != "GraphImage" else { return nil }
        let videos = object["video_versions"] as? [[String: Any]] ?? []
        let urls = videos.compactMap { $0["url"] as? String } + [object["video_url"] as? String].compactMap { $0 }
        guard let video = urls.compactMap({ URL(string: $0) }).first(where: allowsMediaURL) else { return nil }
        let images = (object["image_versions2"] as? [String: Any])?["candidates"] as? [[String: Any]] ?? []
        let thumbnails = images.filter { ($0["width"] as? Int ?? 0) >= 240 }
            .sorted { ($0["width"] as? Int ?? 0) < ($1["width"] as? Int ?? 0) }
            .compactMap { $0["url"] as? String }
        let fallback = [images.first?["url"] as? String, object["display_url"] as? String].compactMap { $0 }
        let thumbnail = (thumbnails + fallback).compactMap { URL(string: $0) }.first(where: allowsMediaURL)
        return InstagramVideo(url: video, thumbnailURL: thumbnail)
    }

    /// Rich embeds carry a JSON string inside a script. Decode only the shared post.
    static func publicEmbedCandidates(in html: String, postURL: URL) throws -> [InstagramVideo]? {
        guard let shortcode = InstagramLink.canonicalURL(postURL)?.lastPathComponent else {
            throw InstagramImportError.invalidLink
        }
        let container = matches(#"<div\b[^>]*\bdata-permalink\s*=[^>]*>"#, in: html)
            .lazy.map { htmlAttributes(in: $0) }.first { $0["class"]?.split(separator: " ").contains("Embed") == true }
        guard let container else { return nil }
        guard let permalink = container["data-permalink"].flatMap(URL.init(string:)).flatMap(InstagramLink.canonicalURL),
              permalink.lastPathComponent == shortcode else { throw InstagramImportError.unavailable }

        if container["data-media-type"] == "GraphImage" { return [] }
        guard let kind = container["data-media-type"], ["GraphVideo", "GraphSidecar"].contains(kind),
              let key = html.range(of: #""contextJSON"\s*:\s*""#, options: .regularExpression) else {
            throw InstagramImportError.unavailable
        }
        // Find the closing quote of the JSON string, skipping escaped bytes.
        let bytes = html.utf8
        var end = key.upperBound
        while end < bytes.endIndex {
            let byte = bytes[end]
            bytes.formIndex(after: &end)
            if byte == 0x22 { break }
            if byte == 0x5c, end < bytes.endIndex { bytes.formIndex(after: &end) }
        }
        let start = bytes.index(before: key.upperBound)
        guard let json = try? JSONDecoder().decode(String.self, from: Data(bytes[start..<end])),
              let payload = try? JSONSerialization.jsonObject(with: Data(json.utf8)) as? [String: Any],
              let context = payload["context"] as? [String: Any], context["shortcode"] as? String == shortcode,
              context["type"] as? String == kind else { throw InstagramImportError.unavailable }

        guard let graph = payload["gql_data"] as? [String: Any],
              let media = graph["shortcode_media"] as? [String: Any] else { return nil }
        guard media["shortcode"] as? String == shortcode, media["__typename"] as? String == kind else {
            throw InstagramImportError.unavailable
        }
        // A Reel embed can have only a poster while the public post supplies the video.
        if kind == "GraphVideo" { return singleCandidate(media).map { [$0] } }
        return try candidates(inJSON: media, postURL: postURL)
    }

    private static func htmlAttributes(in tag: String) -> [String: String] {
        let pattern = #"([A-Za-z_:][-A-Za-z0-9_:.]*)\s*=\s*(?:"([^"]*)"|'([^']*)')"#
        guard let regex = try? NSRegularExpression(pattern: pattern) else { return [:] }
        var attributes: [String: String] = [:]
        for match in regex.matches(in: tag, range: NSRange(tag.startIndex..., in: tag)) {
            guard let keyRange = Range(match.range(at: 1), in: tag),
                  let valueRange = Range(match.range(at: match.range(at: 2).location == NSNotFound ? 3 : 2), in: tag) else { continue }
            attributes[String(tag[keyRange]).lowercased()] = decodeEntities(String(tag[valueRange]))
        }
        return attributes
    }

    private static func matches(_ pattern: String, in text: String) -> [String] {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive]) else { return [] }
        return regex.matches(in: text, range: NSRange(text.startIndex..., in: text)).compactMap {
            Range($0.range, in: text).map { String(text[$0]) }
        }
    }

    private static func decodeEntities(_ text: String) -> String {
        var result = text
        for entity in matches("&#(?:[xX][0-9a-fA-F]+|[0-9]+);", in: text) {
            let digits = String(entity.dropFirst(2).dropLast())
            let isHex = digits.lowercased().hasPrefix("x")
            if let code = UInt32(isHex ? String(digits.dropFirst()) : digits, radix: isHex ? 16 : 10),
               let scalar = UnicodeScalar(code) {
                result = result.replacingOccurrences(of: entity, with: String(scalar))
            }
        }
        return result.replacingOccurrences(of: "&quot;", with: "\"")
            .replacingOccurrences(of: "&apos;", with: "'")
            .replacingOccurrences(of: "&amp;", with: "&")
    }
}
