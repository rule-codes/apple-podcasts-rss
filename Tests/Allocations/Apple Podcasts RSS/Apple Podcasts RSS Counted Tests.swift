#if (os(macOS) || os(Linux)) && !DEBUG
    import Apple_Podcasts_RSS
    import Benchmark
    import IETF_RFC_5322
    import Testing

    extension Allocations {
        @Test
        func `Duration.init(_:) reads a Swift duration in place`() {
            Self.record("Apple.PodcastsRSS.Duration.init(_: Swift::Duration)", expected: 0) {
                do {
                    Benchmark.consume(try Apple.PodcastsRSS.Duration(Swift::Duration.seconds(3665)))
                } catch {
                    Issue.record("the counted call is refused")
                }
            }
        }

        @Test
        func `Owner.init(name:email:) keeps what it is given`() throws {
            let email = try IETF.RFC.`5322`.Mailbox("jane@example.com")
            Self.record("Apple.PodcastsRSS.Owner.init(name:email:)", expected: 0) {
                Benchmark.consume(Apple.PodcastsRSS.Owner(name: "Jane Smith", email: email))
            }
        }
    }
#endif
