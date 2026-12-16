import Foundation
import UIKit
import UniformTypeIdentifiers
import XCTest
@testable import Runner

final class InstagramVideoTests: XCTestCase {
    private let post = URL(string: "https://www.instagram.com/p/ABC/")!

    func testShareTokensAreNotPostShortcodes() throws {
        for path in ["share/Tok_1-a", "share/reel/Tok_1-a", "share/p/Tok_1-a", "share/reels/Tok_1-a", "share/tv/Tok_1-a"] {
            let url = try XCTUnwrap(URL(string: "https://m.instagram.com/\(path)/?igsh=tracking#fragment"))
            XCTAssertNil(InstagramLink.canonicalURL(url))
            XCTAssertEqual(InstagramLink.sharedURL(url)?.absoluteString, "https://www.instagram.com/\(path)")
        }
        for link in ["https://www.instagram.com/share/", "https://instagram.com/share/me/Token",
                     "https://www.instagram.com/share/p/Token/more", "https://instagram.com/share/../",
                     "https://www.instagram.com.evil.test/share/Token", "https://evil.test@instagram.com/share/Token",
                     "http://instagram.com/share/Token", "https://instagram.com:8080/share/Token"] {
            XCTAssertNil(InstagramLink.sharedURL(try XCTUnwrap(URL(string: link))), link)
        }
    }

    func testReadsShareURLTextAndAttributedTitleOnceEach() async throws {
        let share = try XCTUnwrap(URL(string: "https://www.instagram.com/share/Token_1"))
        let item = NSExtensionItem()
        item.attachments = [
            NSItemProvider(item: share as NSURL, typeIdentifier: UTType.url.identifier),
            NSItemProvider(item: NSAttributedString(string: "Watch \(post)"), typeIdentifier: UTType.text.identifier)
        ]
        item.attributedContentText = NSAttributedString(string: "\(share)?igsh=tracking")
        let other = try XCTUnwrap(URL(string: "https://www.instagram.com/share/reel/Other-2"))
        item.attributedTitle = NSAttributedString(string: "Watch this", attributes: [.link: other])
        let links = try await InstagramLink.links(in: [item])
        XCTAssertEqual(links, [share, post, other])

        let titleOnly = NSExtensionItem()
        titleOnly.attributedTitle = NSAttributedString(string: "Reel \(share)")
        let titleLinks = try await InstagramLink.links(in: [titleOnly])
        XCTAssertEqual(titleLinks, [share])
    }

    func testShareRedirectUsesRealPostAndFallsBackWhenEmbedRequiresLogin() async throws {
        for path in ["share/Tok_1", "share/reel/Tok_1"] {
            let link = try XCTUnwrap(URL(string: "https://www.instagram.com/\(path)?igsh=tracking"))
            var requests = [String]()
            let videos = try await InstagramPost.resolve(link) { url in
                requests.append(url.absoluteString)
                if requests.count == 1 {
                    return ("", URL(string: "https://instagram.com/creator/reel/ABC/?igsh=tracking")!)
                }
                if url.lastPathComponent == "embed" { throw InstagramImportError.loginRequired }
                return (#"<script>{"code":"ABC","video_url":"https://cdninstagram.com/real.mp4"}</script>"#, url)
            }
            XCTAssertEqual(requests, ["https://www.instagram.com/\(path)",
                                      "https://www.instagram.com/reel/ABC/embed/",
                                      "https://www.instagram.com/reel/ABC/"])
            XCTAssertEqual(videos.map(\.url.lastPathComponent), ["real.mp4"])
        }
    }

    func testShareRedirectRequiresAnInstagramPost() async throws {
        let share = URL(string: "https://instagram.com/share/Token")!
        for destination in ["https://example.com/reel/ABC/", "https://instagram.com/accounts/login/",
                            "https://instagram.com/share/reel/AnotherToken", "https://instagram.com/explore/"] {
            var calls = 0
            do {
                _ = try await InstagramPost.resolve(share) { _ in
                    calls += 1
                    return ("", URL(string: destination)!)
                }
                XCTFail("Unexpected redirect accepted")
            } catch InstagramImportError.unavailable {}
            XCTAssertEqual(calls, 1)
        }
    }

    func testReelWithImageEmbedChecksPublicPostAndRejectsBlockedMedia() async throws {
        let reel = URL(string: "https://www.instagram.com/reel/ABC/")!
        let videos = try await InstagramPost.resolve(reel) { url in
            if url.lastPathComponent == "embed" {
                return (#"<div class="Embed" data-permalink="https://instagram.com/p/ABC/" data-media-type="GraphImage">"#, url)
            }
            XCTAssertEqual(url, reel)
            return (#"<script>{"code":"ABC","is_video":false,"video_url":"https://cdninstagram.com/full.mp4"}</script>"#, url)
        }
        XCTAssertEqual(videos.map(\.url.lastPathComponent), ["full.mp4"])
        let blocked = #"<script>{"code":"ABC","copyright_blocked":true,"video_url":"https://cdninstagram.com/blocked.mp4"}</script>"#
        XCTAssertThrowsError(try InstagramPost.candidates(in: blocked, postURL: reel))
    }

    func testAttachedMovieSurvivesMissingOrUnavailableInstagramVideo() async throws {
        let movie = URL(fileURLWithPath: "/tmp/shared.mov")
        let failed = try await SharedVideo.load(links: [post], resolve: { _ in
            throw InstagramImportError.unavailable
        }, attachments: { [movie] })
        XCTAssertEqual(failed, [.movie(movie)])
        let empty = try await SharedVideo.load(links: [post], resolve: { _ in [] }, attachments: { [movie] })
        XCTAssertEqual(empty, [.movie(movie)])
    }

    func testResolvedPostDoesNotAlsoLoadItsPreviewAttachment() async throws {
        let clip = InstagramVideo(url: URL(string: "https://cdninstagram.com/full.mp4")!, thumbnailURL: nil)
        let videos = try await SharedVideo.load(links: [post], resolve: { _ in [clip, clip] }) {
            XCTFail("The host preview must not be offered alongside the post")
            return []
        }
        XCTAssertEqual(videos, [.instagram(clip)])
    }

    func testPostLinksStripTrackingAndRejectUntrustedOrigins() {
        let link = URL(string: "https://m.instagram.com/artist.name/reels/A_b-1/?igsh=tracking&img_index=2")!
        XCTAssertEqual(InstagramLink.canonicalURL(link)?.absoluteString, "https://www.instagram.com/reel/A_b-1/")
        for text in ["http://instagram.com/p/ABC/", "https://instagram.com.evil.test/p/ABC/",
                     "https://instagram.com@evil.test/p/ABC/", "https://instagram.com/stories/me/123/",
                     "https://instagram.com:8443/p/ABC/"] {
            XCTAssertNil(InstagramLink.canonicalURL(URL(string: text)!))
        }
        for text in ["https://fbcdn.net.evil.test/v", "file:///tmp/movie.mp4", "https://localhost/v",
                     "http://cdninstagram.com/v", "https://cdninstagram.com:8080/v"] {
            XCTAssertFalse(InstagramPost.allowsMediaURL(URL(string: text)!))
        }
    }

    func testOneVideoAmongPhotosAndQualityVariantsIsOneChoice() throws {
        let html = #"""
        <script type="application/json">{"items":[
            {"code":"OTHER","video_url":"https://cdninstagram.com/unrelated.mp4"},
            {"code":"ABC","media_type":8,"carousel_media":[
                {"media_type":1,"display_url":"https://cdninstagram.com/one.jpg"},
                {"media_type":2,"video_versions":[
                  {"url":"https:\/\/video.xx.fbcdn.net\/clip.mp4?x=1\u0026y=2"},
                  {"url":"https://video.xx.fbcdn.net/small.mp4"}]},
                {"is_video":true,"display_url":"https://cdninstagram.com/poster.jpg"},
                {"video_url":"https://untrusted.example/clip.mp4"}
            ]}
        ]}</script>
        """#
        let matches = try InstagramPost.candidates(in: html, postURL: post)
        XCTAssertEqual(matches.map(\.url.absoluteString), ["https://video.xx.fbcdn.net/clip.mp4?x=1&y=2"])
    }

    func testRichEmbedOffersOnlyDistinctVideosInPostOrderWithThumbnails() throws {
        let payload = #"""
        {"context":{"shortcode":"ABC","type":"GraphSidecar"},
         "gql_data":{"shortcode_media":{"shortcode":"ABC","__typename":"GraphSidecar",
           "edge_sidecar_to_children":{"edges":[
             {"node":{"video_url":"https://video.xx.fbcdn.net/b.mp4","display_url":"https://cdninstagram.com/thumb.jpg"}},
             {"node":{"is_video":false,"display_url":"https://cdninstagram.com/photo.jpg"}},
             {"node":{"video_url":"https://video.xx.fbcdn.net/b.mp4"}},
             {"node":{"video_url":"https://cdninstagram.com/a.mp4"}}
           ]}}}}
        """#
        let quoted = String(decoding: try JSONEncoder().encode(payload), as: UTF8.self)
        let embed = """
        <div class="Embed" data-permalink="https://instagram.com/p/ABC/" data-media-type="GraphSidecar">
        <script>window.data = {"contextJSON":\(quoted)};</script>
        """
        let choices = try XCTUnwrap(InstagramPost.publicEmbedCandidates(in: embed, postURL: post))
        XCTAssertEqual(choices.map(\.url.lastPathComponent), ["b.mp4", "a.mp4"])
        XCTAssertEqual(choices[0].thumbnailURL?.lastPathComponent, "thumb.jpg")
        XCTAssertThrowsError(try InstagramPost.publicEmbedCandidates(
            in: embed.replacingOccurrences(of: "/p/ABC/", with: "/p/OTHER/"), postURL: post))
    }

    func testPhotoOnlyAndReelPosterHaveNoVideos() throws {
        let photo = #"<div class="Embed" data-permalink="https://instagram.com/p/ABC/" data-media-type="GraphImage">"#
        XCTAssertEqual(try InstagramPost.publicEmbedCandidates(in: photo, postURL: post), [])
        let carousel: [String: Any] = ["code": "ABC", "carousel_media": [
            ["display_url": "https://cdninstagram.com/photo.jpg"],
            ["display_url": "https://cdninstagram.com/cover.jpg"]
        ]]
        XCTAssertEqual(try InstagramPost.candidates(inJSON: carousel, postURL: post), [])
        let reel = URL(string: "https://www.instagram.com/reel/ABC/")!
        let html = """
        <meta property="og:url" content="\(reel)">
        <meta property="og:image" content="https://cdninstagram.com/poster.jpg">
        """
        XCTAssertEqual(try InstagramPost.candidates(in: html, postURL: reel), [])
    }

    func testIncompleteVideoPreviewDoesNotHideTheFullPostOrOpenGraphVideo() throws {
        let preview = #"<script>{"code":"ABC","media_type":2,"is_video":true}</script>"#
        let full = #"<script>{"shortcode":"ABC","video_url":"https://cdninstagram.com/full.mp4"}</script>"#
        let tags = #"""
        <meta property="og:url" content="https://www.instagram.com/reel/ABC/">
        <meta property="og:video" content="https://cdninstagram.com/movie.mp4">
        """#
        XCTAssertEqual(try InstagramPost.candidates(in: preview + full, postURL: post).first?.url.lastPathComponent, "full.mp4")
        XCTAssertEqual(try InstagramPost.candidates(in: preview + tags, postURL: post).first?.url.lastPathComponent, "movie.mp4")
        XCTAssertThrowsError(try InstagramPost.candidates(in: preview + tags.replacingOccurrences(of: "/ABC/", with: "/DEF/"), postURL: post))
        let gate = #"<script>{"code":"ABC","if_not_gated_logged_out":null,"gating_ruling":{}}</script>"#
        XCTAssertThrowsError(try InstagramPost.candidates(in: preview + gate + tags, postURL: post)) {
            XCTAssertEqual($0 as? InstagramImportError, .loginRequired)
        }
    }

    func testPhotoPreviewDoesNotHideVideoOrLoginGateForTheSamePost() throws {
        let poster = #"<script>{"code":"ABC","media_type":1,"is_video":false}</script>"#
        let video = #"<script>{"shortcode":"ABC","video_url":"https://cdninstagram.com/full.mp4"}</script>"#
        let tags = #"""
        <meta property="og:url" content="https://instagram.com/reel/ABC/">
        <meta property="og:video" content="https://cdninstagram.com/tag.mp4">
        """#
        let gate = #"<script>{"code":"ABC","if_not_gated_logged_out":null,"gating_ruling":{}}</script>"#
        XCTAssertEqual(try InstagramPost.candidates(in: poster + video, postURL: post).first?.url.lastPathComponent, "full.mp4")
        XCTAssertEqual(try InstagramPost.candidates(in: poster + tags, postURL: post).first?.url.lastPathComponent, "tag.mp4")
        XCTAssertEqual(try InstagramPost.candidates(in: poster, postURL: post), [])
        XCTAssertEqual(try InstagramPost.candidates(in: poster + tags.replacingOccurrences(of: "ABC", with: "XYZ"), postURL: post), [])
        XCTAssertThrowsError(try InstagramPost.candidates(in: poster + gate + tags, postURL: post)) {
            XCTAssertEqual($0 as? InstagramImportError, .loginRequired)
        }
        let records: [[String: Any]] = [
            ["code": "ABC", "video_url": "https://cdninstagram.com/full.mp4"],
            ["code": "ABC", "is_video": false]
        ]
        XCTAssertEqual(try InstagramPost.candidates(inJSON: records, postURL: post)?.first?.url.lastPathComponent, "full.mp4")
    }

    func testCarouselWithOnlyVideoPostersNeedsPostPageFallback() throws {
        let carousel: [String: Any] = ["code": "ABC", "carousel_media": [
            ["media_type": 1, "display_url": "https://cdninstagram.com/photo.jpg"],
            ["is_video": true, "display_url": "https://cdninstagram.com/poster.jpg"]
        ]]
        XCTAssertNil(try InstagramPost.candidates(inJSON: carousel, postURL: post))
    }

    func testOpenGraphFallbackRequiresMatchingPostAndHonorsLoginGate() throws {
        let html = """
        <meta property="og:url" content="https://instagram.com/p/ABC/">
        <meta content="https://video.xx.fbcdn.net/clip.mp4?x=1&amp;y=&#50;" property="og:video:secure_url">
        """
        XCTAssertEqual(try InstagramPost.candidates(in: html, postURL: post).first?.url.query, "x=1&y=2")
        XCTAssertThrowsError(try InstagramPost.candidates(in: html, postURL: URL(string: "https://instagram.com/p/OTHER/")!))
        let gated = #"<script>{"code":"ABC","if_not_gated_logged_out":null,"gating_ruling":{}}</script>"#
        XCTAssertThrowsError(try InstagramPost.candidates(in: html + gated, postURL: post)) {
            XCTAssertEqual($0 as? InstagramImportError, .loginRequired)
        }
    }

    func testHandoffTimeoutAllowsRetryAndIgnoresLateResponses() throws {
        var handoff = PracticeVideoHandoff.preparing
        let initial = try XCTUnwrap(handoff.begin())
        XCTAssertNil(handoff.begin())
        handoff.resolve(initial, opened: false)
        XCTAssertEqual(handoff, .manual)
        let retry = try XCTUnwrap(handoff.begin())
        handoff.resolve(initial, opened: true)
        XCTAssertEqual(handoff, .opening(retry))
        handoff.resolve(retry, opened: true)
        handoff.resolve(retry, opened: false)
        XCTAssertEqual(handoff, .finished)
        XCTAssertNil(handoff.begin())
    }

    func testHandoffQueuesThePostBeforeLookupAndDoesNotExposeItInTheURL() throws {
        let fm = FileManager.default
        let folder = fm.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? fm.removeItem(at: folder) }
        let inbox = PracticeVideoInbox(directory: folder)
        let tracked = URL(string: "https://instagram.com/share/reel/Token?igsh=tracking")!
        let untrusted = URL(string: "https://example.org/reel/ABC/")!
        XCTAssertThrowsError(try inbox.publish(links: [untrusted], movies: []))
        XCTAssertNil(try inbox.take())
        try inbox.publish(links: [tracked, untrusted, post], movies: [])

        XCTAssertEqual(PracticeVideoInbox.handoffURL.absoluteString, "bantera://practice/video")
        let claim = try XCTUnwrap(PracticeVideoInbox(directory: folder).take())
        defer { try? fm.removeItem(at: claim) }
        XCTAssertEqual(claim.pathExtension, "share")
        let input = try PracticeVideoInbox.contents(of: claim)
        XCTAssertEqual(input.links.map(\.absoluteString), ["https://www.instagram.com/share/reel/Token", post.absoluteString])
        XCTAssertTrue(input.movies.isEmpty)
        XCTAssertNil(try inbox.take())
    }

    func testHandoffPreservesFallbackMoviesAsOneShareAndCleansUpIncompleteWrites() async throws {
        let fm = FileManager.default
        let folder = fm.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? fm.removeItem(at: folder) }
        let inbox = PracticeVideoInbox(directory: folder)
        let missing = folder.appendingPathComponent(".missing.mov")
        XCTAssertThrowsError(try inbox.publish(links: [post], movies: [missing]))
        XCTAssertTrue(try fm.contentsOfDirectory(atPath: folder.path).isEmpty)

        let movies = try (0...11).map { index in
            let movie = folder.appendingPathComponent(".source-\(index).mov")
            try Data([UInt8(index)]).write(to: movie)
            return movie
        }
        try inbox.publish(links: [post], movies: movies)
        let claim = try XCTUnwrap(inbox.take())
        defer { try? fm.removeItem(at: claim) }
        let input = try PracticeVideoInbox.contents(of: claim)
        let fallback = try await SharedVideo.load(links: input.links, resolve: { _ in
            throw InstagramImportError.unavailable
        }, attachments: { input.movies })
        XCTAssertEqual(fallback, input.movies.map(SharedVideo.movie))
        XCTAssertEqual(try input.movies.map { try Data(contentsOf: $0) }, (0...11).map { Data([UInt8($0)]) })
        XCTAssertNil(try inbox.take())
    }

    func testBusyPresenterLeavesShareQueuedButDoesNotRetryAnEmptyInbox() throws {
        let fm = FileManager.default
        let folder = fm.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? fm.removeItem(at: folder) }
        let inbox = PracticeVideoInbox(directory: folder)
        XCTAssertNil(try inbox.take(whenReady: false))
        try inbox.publish(links: [post], movies: [])
        XCTAssertThrowsError(try inbox.take(whenReady: false)) { error in
            XCTAssertEqual(error as? PracticeVideoInbox.ClaimError, .presentationBusy)
        }
        let item = try XCTUnwrap(inbox.take(whenReady: true))
        defer { try? fm.removeItem(at: item) }
        XCTAssertEqual(try PracticeVideoInbox.contents(of: item).links, [post])
        XCTAssertNil(try inbox.take(whenReady: false))
    }

    func testOnlyCompletedSharesAreConsumedOnceAndSurviveReopening() throws {
        let fm = FileManager.default
        let folder = fm.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? fm.removeItem(at: folder) }
        let inbox = PracticeVideoInbox(directory: folder)
        let source = folder.appendingPathComponent(".partial.mp4")
        try Data([1, 2, 3]).write(to: source)
        XCTAssertNil(try inbox.take())
        try inbox.publish(source, instagram: true)
        let result = try XCTUnwrap(PracticeVideoInbox(directory: folder).take())
        defer { try? fm.removeItem(at: result) }
        XCTAssertEqual(result.pathExtension, "mp4")
        XCTAssertTrue(result.lastPathComponent.hasPrefix("Instagram-"))
        XCTAssertEqual(try Data(contentsOf: result), Data([1, 2, 3]))
        XCTAssertNil(try inbox.take())
    }

    func testShareOrderFollowsPublicationInsteadOfOriginalFileDates() throws {
        let fm = FileManager.default
        let folder = fm.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? fm.removeItem(at: folder) }
        let inbox = PracticeVideoInbox(directory: folder)
        for index in [2, 1] {
            let file = folder.appendingPathComponent(".clip.mov")
            try Data([UInt8(index)]).write(to: file)
            try fm.setAttributes([.modificationDate: Date(timeIntervalSince1970: Double(index))], ofItemAtPath: file.path)
            try inbox.publish(file, instagram: false)
        }
        for index in [2, 1] {
            let file = try XCTUnwrap(inbox.take())
            defer { try? fm.removeItem(at: file) }
            XCTAssertEqual(try Data(contentsOf: file), Data([UInt8(index)]))
        }
    }
}
