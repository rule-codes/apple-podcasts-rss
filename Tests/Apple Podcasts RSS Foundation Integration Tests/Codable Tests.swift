import Apple_Podcasts_RSS
import Apple_Podcasts_RSS_Foundation_Integration
import Foundation
import IETF_RFC_3986
import IETF_RFC_5322
import Testing

enum `Codable Tests` {}

extension `Codable Tests` {
    @Suite
    struct `Apple Podcasts RSS through Foundation Codable` {
        @Test
        func `a podcast channel survives a JSON round trip`() throws {
            let channel = Apple.PodcastsRSS.Channel(
                author: "John Doe",
                owner: Apple.PodcastsRSS.Owner(
                    name: "Jane Smith",
                    email: try IETF.RFC.`5322`.Mailbox("jane@example.com")
                ),
                image: try IETF.RFC.`3986`.URI("https://example.com/art.jpg"),
                categories: [Apple.PodcastsRSS.Category(text: "Technology", subcategory: "Podcasting")],
                type: .episodic
            )

            let decoded = try JSONDecoder().decode(
                Apple.PodcastsRSS.Channel.self,
                from: try JSONEncoder().encode(channel)
            )

            #expect(decoded == channel)
        }

        @Test
        func `a channel without categories decodes to none`() throws {
            let channel = try JSONDecoder().decode(Apple.PodcastsRSS.Channel.self, from: Data("{}".utf8))

            #expect(channel.categories.isEmpty)
        }

        @Test
        func `a tag that is missing or null is read as none, and none is not written`() throws {
            let channel = Apple.PodcastsRSS.Channel()
            let null =
                #"{"author":null,"owner":null,"image":null,"categories":null,"explicit":null,"block":null,"type":null,"#
                + #""subtitle":null,"summary":null,"keywords":null}"#
            #expect(try JSONDecoder().decode(Apple.PodcastsRSS.Channel.self, from: Data("{}".utf8)) == channel)
            #expect(try JSONDecoder().decode(Apple.PodcastsRSS.Channel.self, from: Data(null.utf8)) == channel)
            #expect(try Self.encoded(channel) == #"{"categories":[]}"#)
            let item = Apple.PodcastsRSS.Item()
            let nothing =
                #"{"author":null,"duration":null,"explicit":null,"episodeType":null,"season":null,"episode":null,"#
                + #""title":null,"subtitle":null,"summary":null,"image":null}"#
            #expect(try JSONDecoder().decode(Apple.PodcastsRSS.Item.self, from: Data("{}".utf8)) == item)
            #expect(try JSONDecoder().decode(Apple.PodcastsRSS.Item.self, from: Data(nothing.utf8)) == item)
            #expect(try Self.encoded(item) == "{}")
            #expect(
                try JSONDecoder().decode(Apple.PodcastsRSS.Duration.self, from: Data(#"{"minutes":5,"seconds":7}"#.utf8))
                    == Apple.PodcastsRSS.Duration(minutes: 5, seconds: 7)
            )
            #expect(
                try JSONDecoder().decode(Apple.PodcastsRSS.Duration.self, from: Data(#"{"hours":null,"minutes":5,"seconds":7}"#.utf8))
                    == Apple.PodcastsRSS.Duration(minutes: 5, seconds: 7)
            )
            #expect(
                try JSONDecoder().decode(Apple.PodcastsRSS.Category.self, from: Data(#"{"text":"Arts","subcategory":null}"#.utf8))
                    == Apple.PodcastsRSS.Category(text: "Arts")
            )
            #expect(try Self.encoded(Apple.PodcastsRSS.Category(text: "Arts")) == #"{"text":"Arts"}"#)
        }

        @Test
        func `a tag of the wrong type is refused`() {
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(Apple.PodcastsRSS.Channel.self, from: Data(#"{"author":1}"#.utf8))
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(Apple.PodcastsRSS.Item.self, from: Data(#"{"season":-1}"#.utf8))
            }
        }

        @Test
        func `a podcast episode survives a JSON round trip`() throws {
            let episode = Apple.PodcastsRSS.Item(
                duration: try Apple.PodcastsRSS.Duration(hours: 1, minutes: 30, seconds: 45),
                kind: .full,
                season: 1,
                episode: 5
            )

            let decoded = try JSONDecoder().decode(
                Apple.PodcastsRSS.Item.self,
                from: try JSONEncoder().encode(episode)
            )

            #expect(decoded == episode)
        }

        static func encoded(_ value: some Encodable) throws -> String {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
            return String(decoding: try encoder.encode(value), as: UTF8.self)
        }

        @Test
        func `a channel with every tag is written under its own keys and read back`() throws {
            let channel = Apple.PodcastsRSS.Channel(
                author: "John Doe",
                owner: Apple.PodcastsRSS.Owner(name: "Jane Smith", email: try IETF.RFC.`5322`.Mailbox("jane@example.com")),
                image: try IETF.RFC.`3986`.URI("https://example.com/art.jpg"),
                categories: [Apple.PodcastsRSS.Category(text: "Technology", subcategory: "Podcasting")],
                explicit: true,
                block: false,
                type: .serial,
                subtitle: "Short",
                summary: "Long",
                keywords: ["swift", "ios"]
            )
            let written = try Self.encoded(channel)
            #expect(
                written
                    == #"{"author":"John Doe","block":false,"categories":[{"subcategory":"Podcasting","text":"Technology"}],"#
                    + #""explicit":true,"image":"https://example.com/art.jpg","keywords":["swift","ios"],"#
                    + #""owner":{"email":"jane@example.com","name":"Jane Smith"},"subtitle":"Short","summary":"Long","type":"serial"}"#
            )
            #expect(try JSONDecoder().decode(Apple.PodcastsRSS.Channel.self, from: Data(written.utf8)) == channel)
        }

        @Test
        func `an episode with every tag is written under its own keys and read back`() throws {
            let episode = Apple.PodcastsRSS.Item(
                author: "John Doe",
                duration: try Apple.PodcastsRSS.Duration(hours: 1, minutes: 30, seconds: 45),
                explicit: false,
                kind: .bonus,
                season: 2,
                episode: 5,
                title: "Title",
                subtitle: "Short",
                summary: "Long",
                image: try IETF.RFC.`3986`.URI("https://example.com/art.jpg")
            )
            let written = try Self.encoded(episode)
            #expect(
                written
                    == #"{"author":"John Doe","duration":{"hours":1,"minutes":30,"seconds":45},"episode":5,"episodeType":"bonus","#
                    + #""explicit":false,"image":"https://example.com/art.jpg","season":2,"subtitle":"Short","summary":"Long","title":"Title"}"#
            )
            #expect(try JSONDecoder().decode(Apple.PodcastsRSS.Item.self, from: Data(written.utf8)) == episode)
        }

        @Test
        func `a kind Apple does not define is refused with its name`() {
            #expect {
                try JSONDecoder().decode(Apple.PodcastsRSS.Channel.self, from: Data(#"{"type":"weekly"}"#.utf8))
            } throws: { error in
                guard case .dataCorrupted(let context)? = error as? DecodingError else { return false }
                return context.debugDescription == "Podcast type must be episodic or serial, got weekly"
            }
            #expect {
                try JSONDecoder().decode(Apple.PodcastsRSS.Item.self, from: Data(#"{"episodeType":"teaser"}"#.utf8))
            } throws: { error in
                guard case .dataCorrupted(let context)? = error as? DecodingError else { return false }
                return context.debugDescription == "Episode type must be full, trailer or bonus, got teaser"
            }
        }

        @Test
        func `a duration of more seconds than an unsigned integer holds is refused`() {
            let text = #"{"hours":\#(UInt.max),"minutes":0,"seconds":0}"#
            #expect(throws: Apple.PodcastsRSS.Duration.Error.tooLong) {
                try JSONDecoder().decode(Apple.PodcastsRSS.Duration.self, from: Data(text.utf8))
            }
        }
    }
}
