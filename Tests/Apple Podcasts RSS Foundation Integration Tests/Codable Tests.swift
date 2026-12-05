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
            let channel = Apple.Podcasts.RSS.Channel(
                author: "John Doe",
                owner: Apple.Podcasts.RSS.Owner(
                    name: "Jane Smith",
                    email: try IETF.RFC.`5322`.Mailbox("jane@example.com")
                ),
                image: try IETF.RFC.`3986`.URI("https://example.com/art.jpg"),
                categories: [Apple.Podcasts.RSS.Category(text: "Technology", subcategory: "Podcasting")],
                type: .episodic
            )

            let decoded = try JSONDecoder().decode(
                Apple.Podcasts.RSS.Channel.self,
                from: try JSONEncoder().encode(channel)
            )

            #expect(decoded == channel)
        }

        @Test
        func `a podcast episode survives a JSON round trip`() throws {
            let episode = Apple.Podcasts.RSS.Item(
                duration: Apple.Podcasts.RSS.Duration(hours: 1, minutes: 30, seconds: 45),
                episodeType: .full,
                season: 1,
                episode: 5
            )

            let decoded = try JSONDecoder().decode(
                Apple.Podcasts.RSS.Item.self,
                from: try JSONEncoder().encode(episode)
            )

            #expect(decoded == episode)
        }
    }
}
