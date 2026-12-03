import Foundation
import ITunes
import ITunes_Foundation_Integration
import RFC_3986
import RFC_5322
import Testing

enum `Codable Tests` {}

extension `Codable Tests` {
    @Suite
    struct `ITunes through Foundation Codable` {
        @Test
        func `a podcast channel survives a JSON round trip`() throws {
            let channel = ITunes.Channel(
                author: "John Doe",
                owner: ITunes.Owner(
                    name: "Jane Smith",
                    email: try IETF.RFC.`5322`.Mailbox("jane@example.com")
                ),
                image: try IETF.RFC.`3986`.URI("https://example.com/art.jpg"),
                categories: [ITunes.Category(text: "Technology", subcategory: "Podcasting")],
                type: .episodic
            )

            let decoded = try JSONDecoder().decode(
                ITunes.Channel.self,
                from: try JSONEncoder().encode(channel)
            )

            #expect(decoded == channel)
        }

        @Test
        func `a podcast episode survives a JSON round trip`() throws {
            let episode = ITunes.Item(
                duration: ITunes.Duration(hours: 1, minutes: 30, seconds: 45),
                episodeType: .full,
                season: 1,
                episode: 5
            )

            let decoded = try JSONDecoder().decode(
                ITunes.Item.self,
                from: try JSONEncoder().encode(episode)
            )

            #expect(decoded == episode)
        }
    }
}
