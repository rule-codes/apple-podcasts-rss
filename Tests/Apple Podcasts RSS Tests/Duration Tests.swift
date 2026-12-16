import Apple_Podcasts_RSS
import Testing

enum `Duration Tests` {}

extension `Duration Tests` {
    @Suite
    struct `Apple Podcasts RSS duration parsing` {

        @Test
        func `hours, minutes and seconds parse into their components`() throws {
            let duration = try Apple.Podcasts.RSS.Duration("1:30:45")

            #expect(duration.hours == 1)
            #expect(duration.minutes == 30)
            #expect(duration.seconds == 45)
            #expect(duration.totalSeconds == 5445)
        }

        @Test
        func `minutes and seconds parse without hours`() throws {
            let duration = try Apple.Podcasts.RSS.Duration("45:30")

            #expect(duration.hours == nil)
            #expect(duration.minutes == 45)
            #expect(duration.seconds == 30)
            #expect(duration.totalSeconds == 2730)
        }

        @Test
        func `plain seconds parse as a total number of seconds`() throws {
            #expect(try Apple.Podcasts.RSS.Duration("90").totalSeconds == 90)
            #expect(try Apple.Podcasts.RSS.Duration("3665") == Apple.Podcasts.RSS.Duration(hours: 1, minutes: 1, seconds: 5))
        }

        @Test
        func `more than three components are refused`() {
            #expect(throws: Apple.Podcasts.RSS.Duration.Error.tooManyComponents(4)) {
                try Apple.Podcasts.RSS.Duration("1:2:3:4")
            }
        }

        @Test
        func `an empty value is refused`() {
            #expect(throws: Apple.Podcasts.RSS.Duration.Error.invalidComponent("")) {
                try Apple.Podcasts.RSS.Duration("")
            }
        }

        @Test
        func `an empty component is refused`() {
            #expect(throws: Apple.Podcasts.RSS.Duration.Error.invalidComponent("")) {
                try Apple.Podcasts.RSS.Duration("1::30")
            }
        }

        @Test
        func `a non-digit component is refused`() {
            #expect(throws: Apple.Podcasts.RSS.Duration.Error.invalidComponent("3a")) {
                try Apple.Podcasts.RSS.Duration("1:3a")
            }
            #expect(throws: Apple.Podcasts.RSS.Duration.Error.invalidComponent("-5")) {
                try Apple.Podcasts.RSS.Duration("-5")
            }
        }
    }
}

extension `Duration Tests` {
    @Suite struct `A duration written as text` {
        @Test func `hours, minutes and seconds take two digits each`() {
            #expect(String(Apple.Podcasts.RSS.Duration(hours: 0, minutes: 5, seconds: 7)) == "00:05:07")
            #expect(String(Apple.Podcasts.RSS.Duration(hours: 12, minutes: 30, seconds: 45)) == "12:30:45")
        }

        @Test func `a duration without hours is minutes and seconds`() {
            #expect(String(Apple.Podcasts.RSS.Duration(minutes: 3, seconds: 9)) == "03:09")
        }
    }
}
