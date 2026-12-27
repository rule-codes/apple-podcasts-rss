import Apple_Podcasts_RSS
import Testing

enum `Duration Overflow Tests` {}

extension `Duration Overflow Tests` {
    @Suite
    struct `Duration overflow` {
        @Test(arguments: ["99999999999999999999", "1:99999999999999999999", "6000000000000000:0:0"])
        func `a duration too large for unsigned seconds is refused`(_ text: String) {
            #expect(throws: Apple.PodcastsRSS.Duration.Error.self) {
                try Apple.PodcastsRSS.Duration(text)
            }
        }

        @Test
        func `the largest representable duration still parses`() throws {
            let duration = try Apple.PodcastsRSS.Duration(String(UInt.max))
            #expect(duration.totalSeconds == .max)
        }

        @Test
        func `components whose sum passes the largest number of seconds are refused, and one second less is kept`() throws {
            let hours = UInt.max / 3600
            let rest = UInt.max % 3600
            let largest = try Apple.PodcastsRSS.Duration(
                hours: Cardinal(hours),
                minutes: Cardinal(rest / 60),
                seconds: Cardinal(rest % 60)
            )
            #expect(largest.totalSeconds == Cardinal(UInt.max))
            #expect(largest == Apple.PodcastsRSS.Duration(totalSeconds: Cardinal(UInt.max)))
            #expect(throws: Apple.PodcastsRSS.Duration.Error.tooLong) {
                try Apple.PodcastsRSS.Duration(
                    hours: Cardinal(hours),
                    minutes: Cardinal(rest / 60),
                    seconds: Cardinal(rest % 60 + 1)
                )
            }
            #expect(throws: Apple.PodcastsRSS.Duration.Error.tooLong) {
                try Apple.PodcastsRSS.Duration(hours: Cardinal(hours + 1), minutes: 0, seconds: 0)
            }
            #expect(throws: Apple.PodcastsRSS.Duration.Error.tooLong) {
                try Apple.PodcastsRSS.Duration(minutes: Cardinal(UInt.max / 60 + 1), seconds: 0)
            }
            #expect(throws: Apple.PodcastsRSS.Duration.Error.tooLong) {
                try Apple.PodcastsRSS.Duration(hours: Cardinal(hours), minutes: Cardinal(UInt.max / 60), seconds: 0)
            }
        }

        @Test
        func `the largest number of seconds passes through a Swift duration and back`() throws {
            let largest = Apple.PodcastsRSS.Duration(totalSeconds: Cardinal(UInt.max))
            #expect(largest.swift == Swift::Duration.seconds(UInt.max))
            #expect(try Apple.PodcastsRSS.Duration(largest.swift) == largest)
        }

        @Test
        func `a Swift duration that is negative or too long is refused, and a fraction is dropped`() throws {
            let negative = Swift::Duration.seconds(-1)
            #expect(throws: Apple.PodcastsRSS.Duration.Error.negative(negative)) {
                try Apple.PodcastsRSS.Duration(negative)
            }
            #expect(throws: Apple.PodcastsRSS.Duration.Error.tooLong) {
                try Apple.PodcastsRSS.Duration(Swift::Duration.seconds(UInt.max) + .seconds(1))
            }
            #expect(try Apple.PodcastsRSS.Duration(.milliseconds(1999)).totalSeconds == 1)
            #expect(try Apple.PodcastsRSS.Duration(.zero).totalSeconds == 0)
        }
    }
}
