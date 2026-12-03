import ITunes
import RFC_3986
import RFC_5322
import Testing

enum `ITunes Tests` {}

extension `ITunes Tests` {
    @Suite
    struct `ITunes podcast tags` {
        @Test
        func `a podcast channel carries an owner, artwork and categories`() throws {
            let channel = ITunes.Channel(
                author: "John Doe",
                owner: ITunes.Owner(
                    name: "Jane Smith",
                    email: try IETF.RFC.`5322`.Mailbox("jane@example.com")
                ),
                image: try IETF.RFC.`3986`.URI("https://example.com/art.jpg"),
                categories: [
                    ITunes.Category(text: "Technology", subcategory: "Podcasting")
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
            let episode = ITunes.Item(
                duration: ITunes.Duration(hours: 0, minutes: 45, seconds: 30),
                episodeType: .full,
                season: 1,
                episode: 5
            )

            #expect(episode.duration?.totalSeconds == 2730)
            #expect(episode.episodeType == .full)
            #expect(episode.season == 1)
            #expect(episode.episode == 5)
        }

        @Test
        func `a duration is written as a total number of seconds`() {
            let duration: ITunes.Duration = 3665

            #expect(duration.hours == 1)
            #expect(duration.minutes == 1)
            #expect(duration.seconds == 5)
            #expect(duration.totalSeconds == 3665)
        }

        @available(macOS 13, iOS 16, tvOS 16, watchOS 9, *)
        @Test
        func `a duration converts to and from a Swift duration`() {
            let duration = ITunes.Duration(Swift::Duration.seconds(3665))

            #expect(duration.hours == 1)
            #expect(duration.minutes == 1)
            #expect(duration.seconds == 5)
            #expect(ITunes.Duration(hours: 1, minutes: 30, seconds: 45).swiftDuration == .seconds(5445))
        }
    }
}
