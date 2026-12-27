import Apple_Podcasts_RSS
import IETF_RFC_3986
import IETF_RFC_5322
import Testing

enum `Apple Podcasts RSS Tests` {}

extension `Apple Podcasts RSS Tests` {
    @Suite
    struct `Apple Podcasts RSS podcast tags` {
        @Test
        func `a podcast channel carries an owner, artwork and categories`() throws {
            let channel = Apple.PodcastsRSS.Channel(
                author: "John Doe",
                owner: Apple.PodcastsRSS.Owner(
                    name: "Jane Smith",
                    email: try IETF.RFC.`5322`.Mailbox("jane@example.com")
                ),
                image: try IETF.RFC.`3986`.URI("https://example.com/art.jpg"),
                categories: [
                    Apple.PodcastsRSS.Category(text: "Technology", subcategory: "Podcasting")
                ],
                explicit: false,
                type: .episodic
            )

            #expect(channel.author == "John Doe")
            #expect(channel.owner?.name == "Jane Smith")
            #expect(channel.categories.count == 1)
            #expect(channel.type == .episodic)
        }

        @Test
        func `a podcast episode carries a duration, season and episode number`() throws {
            let episode = Apple.PodcastsRSS.Item(
                duration: try Apple.PodcastsRSS.Duration(hours: 0, minutes: 45, seconds: 30),
                kind: .full,
                season: 1,
                episode: 5
            )

            #expect(episode.duration?.totalSeconds == 2730)
            #expect(episode.kind == .full)
            #expect(episode.season == 1)
            #expect(episode.episode == 5)
        }

        @Test
        func `a duration is written as a total number of seconds`() {
            let duration: Apple.PodcastsRSS.Duration = 3665

            #expect(duration.hours == 1)
            #expect(duration.minutes == 1)
            #expect(duration.seconds == 5)
            #expect(duration.totalSeconds == 3665)
        }

        @available(macOS 13, iOS 16, tvOS 16, watchOS 9, *)
        @Test
        func `a duration converts to and from a Swift duration`() throws {
            let duration = try Apple.PodcastsRSS.Duration(Swift::Duration.seconds(3665))

            #expect(duration.hours == 1)
            #expect(duration.minutes == 1)
            #expect(duration.seconds == 5)
            #expect(try Apple.PodcastsRSS.Duration(hours: 1, minutes: 30, seconds: 45).swift == .seconds(5445))
        }
    }
}
