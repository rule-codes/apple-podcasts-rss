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
        func `a podcast episode survives a JSON round trip`() throws {
            let episode = Apple.PodcastsRSS.Item(
                duration: Apple.PodcastsRSS.Duration(hours: 1, minutes: 30, seconds: 45),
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
    }
}
