import Foundation

enum InstagramLink {
    private static let postKinds = ["p", "reel", "reels", "tv"]

    /// A share token is a redirect, not the shortcode of the destination post.
    static func sharedURL(_ url: URL) -> URL? {
        if let post = canonicalURL(url) { return post }
        guard InstagramPost.allowsPageURL(url) else { return nil }
        let parts = url.path.split(separator: "/")
        guard parts.first == "share",
              parts.count == 2 || (parts.count == 3 && postKinds.contains(String(parts[1]))),
              let token = parts.last, token != "share",
              token.range(of: "^[A-Za-z0-9_-]+$", options: .regularExpression) != nil else { return nil }
        return URL(string: "https://www.instagram.com/" + parts.joined(separator: "/"))
    }

    /// Keep only the post identity, without tracking parameters or a carousel index.
    static func canonicalURL(_ url: URL) -> URL? {
        guard InstagramPost.allowsPageURL(url) else { return nil }
        var parts = url.path.split(separator: "/")
        guard parts.first != "share" else { return nil }
        // Instagram's canonical metadata sometimes includes the owner's username.
        if parts.count == 3, parts[0].range(of: "^[A-Za-z0-9_.]+$", options: .regularExpression) != nil {
            parts.removeFirst()
        }
        guard parts.count == 2, postKinds.contains(String(parts[0])),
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

enum SharedVideo: Equatable, Sendable {
    case instagram(InstagramVideo)
    case movie(URL)

    /// Prefer the original post, but keep usable movie attachments if its lookup fails.
    static func load(
        links: [URL],
        resolve: (URL) async throws -> [InstagramVideo],
        attachments: () async throws -> [URL]
    ) async throws -> [SharedVideo] {
        var videos = [SharedVideo]()
        var seen = Set<URL>()
        var lookupError: Error?
        for link in links.prefix(20) {
            try Task.checkCancellation()
            do {
                let matches = try await resolve(link)
                videos += matches.filter { seen.insert($0.url).inserted }.map(SharedVideo.instagram)
            } catch {
                lookupError = error
            }
        }
        try Task.checkCancellation()
        if !videos.isEmpty { return videos }
        let files = try await attachments()
        if files.isEmpty, let lookupError { throw lookupError }
        return files.map(SharedVideo.movie)
    }
}

enum InstagramPost {
    static func resolve(
        _ url: URL, page: (URL) async throws -> (html: String, finalURL: URL)
    ) async throws -> [InstagramVideo] {
        guard let link = InstagramLink.sharedURL(url) else { throw InstagramImportError.invalidLink }
        let post: URL
        if let canonical = InstagramLink.canonicalURL(link) {
            post = canonical
        } else {
            let destination = try await page(link).finalURL
            guard let canonical = InstagramLink.canonicalURL(destination) else {
                throw InstagramImportError.unavailable
            }
            post = canonical
        }
        do {
            let embed = try await page(post.appendingPathComponent("embed", isDirectory: true))
            if let videos = try publicEmbedCandidates(in: embed.html, postURL: post) { return videos }
        } catch InstagramImportError.unavailable, InstagramImportError.loginRequired {
            // An embed may be unavailable even when the post itself is public.
        }
        let html = try await page(post).html
        return try candidates(in: html, postURL: post)
    }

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
        let embedded = try embeddedCandidate(in: html, postURL: postURL)
        if let embedded, !embedded.isEmpty { return embedded }
        // Ignore previews for other posts and generic login pages.
        guard let canonical = InstagramLink.canonicalURL(postURL),
              let pageURL = metadata["og:url"].flatMap(URL.init(string:)),
              InstagramLink.canonicalURL(pageURL)?.lastPathComponent == canonical.lastPathComponent else {
            if let embedded { return embedded }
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
        var foundPhoto = false
        for match in regex.matches(in: html, range: NSRange(html.startIndex..., in: html)) {
            if remainingNodes == 0 { break }
            guard let range = Range(match.range(at: 1), in: html) else { continue }
            let script = String(html[range])
            guard script.contains(shortcode), let data = script.data(using: .utf8),
                  let root = try? JSONSerialization.jsonObject(with: data) else { continue }
            if let candidate = try candidates(inJSON: root, shortcode: shortcode, remainingNodes: &remainingNodes) {
                if !candidate.isEmpty { return candidate }
                foundPhoto = true
            }
        }
        return foundPhoto ? [] : nil
    }

    static func candidates(inJSON root: Any, postURL: URL) throws -> [InstagramVideo]? {
        guard let shortcode = InstagramLink.canonicalURL(postURL)?.lastPathComponent else { return nil }
        var remainingNodes = 50_000
        return try candidates(inJSON: root, shortcode: shortcode, remainingNodes: &remainingNodes)
    }

    private static func candidates(inJSON root: Any, shortcode: String, remainingNodes: inout Int) throws -> [InstagramVideo]? {
        var stack: [(Any, Int)] = [(root, 0)]
        var foundPhoto = false
        while let (node, depth) = stack.popLast(), remainingNodes > 0 {
            remainingNodes -= 1
            guard depth < 40 else { continue }
            if let object = node as? [String: Any] {
                // Related posts can share the same page payload. Never select
                // a media URL unless its enclosing post matches the shared code.
                if (object["code"] as? String ?? object["shortcode"] as? String) == shortcode {
                    if object["copyright_blocked"] as? Bool == true { throw InstagramImportError.unavailable }
                    if object["if_not_gated_logged_out"] is NSNull, object["gating_ruling"] is [String: Any] {
                        throw InstagramImportError.loginRequired
                    }
                    // Children belong to the verified parent post; their shortcodes differ.
                    let children = object["carousel_media"] as? [[String: Any]]
                        ?? ((object["edge_sidecar_to_children"] as? [String: Any])?["edges"] as? [[String: Any]])?
                            .compactMap { $0["node"] as? [String: Any] }
                    if let children {
                        var seen = Set<URL>()
                        let videos = children.prefix(30).compactMap(singleCandidate).filter { seen.insert($0.url).inserted }
                        // A poster-only embed can have the real movie URLs on the post page.
                        if !videos.isEmpty { return videos }
                        if !children.isEmpty && !children.contains(where: isVideo) {
                            foundPhoto = true
                        }
                        continue
                    }
                    if object["media_type"] as? Int == 8 || object["__typename"] as? String == "GraphSidecar" {
                        continue
                    }
                    if let media = singleCandidate(object) { return [media] }
                    // A photo may just be the poster. Keep looking for a full record of this post.
                    if object["media_type"] as? Int == 1 || object["is_video"] as? Bool == false ||
                        object["__typename"] as? String == "GraphImage" {
                        foundPhoto = true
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
        return foundPhoto ? [] : nil
    }

    private static func isVideo(_ object: [String: Any]) -> Bool {
        object["media_type"] as? Int == 2 || object["is_video"] as? Bool == true ||
            object["__typename"] as? String == "GraphVideo"
    }

    private static func singleCandidate(_ object: [String: Any]) -> InstagramVideo? {
        guard object["copyright_blocked"] as? Bool != true else { return nil }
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

        if container["data-media-type"] == "GraphImage" {
            // Some Reels expose only their poster in the embed.
            return ["reel", "tv"].contains(postURL.pathComponents.dropFirst().first ?? "") ? nil : []
        }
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

        guard context["copyright_blocked"] as? Bool != true,
              let graph = payload["gql_data"] as? [String: Any],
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
