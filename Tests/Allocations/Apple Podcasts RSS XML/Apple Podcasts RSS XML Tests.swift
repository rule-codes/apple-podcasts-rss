#if (os(macOS) || os(Linux)) && !DEBUG
    import Apple_Podcasts_RSS
    import Apple_Podcasts_RSS_XML
    import Benchmark
    import IETF_RFC_5322
    import Testing
    import W3C_XML

    // CEILING: the element holds its text attribute in an array.
    extension Allocations {
        @Test
        func `W3C.XML.Element.init(_:) keeps the attribute of a category`() {
            let category = Apple.PodcastsRSS.Category(text: "a")
            Self.record("W3C.XML.Element.init(_: Apple.PodcastsRSS.Category)", expected: 1) {
                Benchmark.consume(W3C.XML.Element(category))
            }
        }

        @Test
        func `W3C.XML.Element.init(_:) keeps the name and the address of an owner`() throws {
            let owner = Apple.PodcastsRSS.Owner(name: "a", email: try IETF.RFC.`5322`.Mailbox("a@example.com"))
            Self.record("W3C.XML.Element.init(_: Apple.PodcastsRSS.Owner)", expected: 4) {
                Benchmark.consume(W3C.XML.Element(owner))
            }
        }
    }
#endif
