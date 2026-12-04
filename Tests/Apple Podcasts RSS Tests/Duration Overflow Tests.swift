import Testing

@testable import Apple_Podcasts_RSS

enum `Duration Overflow Tests` {}

extension `Duration Overflow Tests` {
    @Suite
    struct `Duration overflow` {
        @Test(arguments: ["99999999999999999999", "1:99999999999999999999", "6000000000000000:0:0"])
        func `a duration too large for unsigned seconds is refused`(_ text: String) {
            #expect(throws: Apple.Podcasts.RSS.Duration.Error.self) {
                try Apple.Podcasts.RSS.Duration(text)
            }
        }

        @Test
        func `the largest representable duration still parses`() throws {
            let duration = try Apple.Podcasts.RSS.Duration(String(UInt.max))
            #expect(duration.totalSeconds == .max)
        }
    }
}
