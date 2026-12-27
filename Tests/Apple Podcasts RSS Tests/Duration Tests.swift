import Apple_Podcasts_RSS
import Testing

enum `Duration Tests` {}

extension `Duration Tests` {
    @Suite
    struct `Apple Podcasts RSS duration parsing` {

        @Test
        func `hours, minutes and seconds parse into their components`() throws {
            let duration = try Apple.PodcastsRSS.Duration("1:30:45")

            #expect(duration.hours == 1)
            #expect(duration.minutes == 30)
            #expect(duration.seconds == 45)
            #expect(duration.totalSeconds == 5445)
        }

        @Test
        func `minutes and seconds parse without hours`() throws {
            let duration = try Apple.PodcastsRSS.Duration("45:30")

            #expect(duration.hours == nil)
            #expect(duration.minutes == 45)
            #expect(duration.seconds == 30)
            #expect(duration.totalSeconds == 2730)
        }

        @Test
        func `plain seconds parse as a total number of seconds`() throws {
            #expect(try Apple.PodcastsRSS.Duration("90").totalSeconds == 90)
            #expect(try Apple.PodcastsRSS.Duration("3665") == Apple.PodcastsRSS.Duration(hours: 1, minutes: 1, seconds: 5))
        }

        @Test
        func `more than three components are refused`() {
            #expect(throws: Apple.PodcastsRSS.Duration.Error.tooManyComponents(4)) {
                try Apple.PodcastsRSS.Duration("1:2:3:4")
            }
        }

        @Test
        func `an empty value is refused`() {
            #expect(throws: Apple.PodcastsRSS.Duration.Error.invalidComponent("")) {
                try Apple.PodcastsRSS.Duration("")
            }
        }

        @Test
        func `an empty component is refused`() {
            #expect(throws: Apple.PodcastsRSS.Duration.Error.invalidComponent("")) {
                try Apple.PodcastsRSS.Duration("1::30")
            }
        }

        @Test
        func `a non-digit component is refused`() {
            #expect(throws: Apple.PodcastsRSS.Duration.Error.invalidComponent("3a")) {
                try Apple.PodcastsRSS.Duration("1:3a")
            }
            #expect(throws: Apple.PodcastsRSS.Duration.Error.invalidComponent("-5")) {
                try Apple.PodcastsRSS.Duration("-5")
            }
        }
    }
}

extension `Duration Tests` {
    @Suite struct `A duration written as text` {
        @Test func `hours, minutes and seconds take two digits each`() throws {
            #expect(try String(Apple.PodcastsRSS.Duration(hours: 0, minutes: 5, seconds: 7)) == "00:05:07")
            #expect(try String(Apple.PodcastsRSS.Duration(hours: 12, minutes: 30, seconds: 45)) == "12:30:45")
            #expect(try String(Apple.PodcastsRSS.Duration(hours: 10, minutes: 9, seconds: 10)) == "10:09:10")
        }

        @Test func `a duration without hours is minutes and seconds`() throws {
            #expect(try String(Apple.PodcastsRSS.Duration(minutes: 3, seconds: 9)) == "03:09")
        }
    }
}
