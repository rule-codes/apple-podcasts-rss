#if W3CXML
    import Apple_Podcasts_RSS
    import Apple_Podcasts_RSS_XML
    import IETF_RFC_3986
    import IETF_RFC_5322
    import Testing
    import W3C_XML

    enum `XML Tests` {}

    extension `XML Tests` {
        @Suite struct `The itunes tags written as XML` {
            @Test func `a channel writes its tags in order, an image as href and a subcategory nested`() throws {
                let channel = Apple.PodcastsRSS.Channel(
                    author: "A & B",
                    owner: Apple.PodcastsRSS.Owner(name: "A", email: try IETF.RFC.`5322`.Mailbox("a@example.com")),
                    image: try IETF.RFC.`3986`.URI("https://example.com/art.jpg"),
                    categories: [Apple.PodcastsRSS.Category(text: "Technology", subcategory: "Software How-To")],
                    explicit: false,
                    block: false,
                    type: .episodic,
                    subtitle: "Short",
                    summary: "Long",
                    keywords: ["swift", "ios"]
                )
                let written = try Self.encoded([W3C.XML.Element](channel))
                #expect(
                    written
                        == "<x xmlns:itunes=\"http://www.itunes.com/dtds/podcast-1.0.dtd\"><itunes:author>A &amp; B</itunes:author><itunes:block>No</itunes:block>"
                        + "<itunes:subtitle>Short</itunes:subtitle><itunes:summary>Long</itunes:summary>"
                        + "<itunes:explicit>false</itunes:explicit>"
                        + "<itunes:owner><itunes:name>A</itunes:name><itunes:email>a@example.com</itunes:email></itunes:owner>"
                        + "<itunes:type>episodic</itunes:type><itunes:keywords>swift,ios</itunes:keywords>"
                        + "<itunes:image href=\"https://example.com/art.jpg\"/>"
                        + "<itunes:category text=\"Technology\"><itunes:category text=\"Software How-To\"/></itunes:category></x>"
                )
            }

            @Test func `an item writes only the tags it has`() throws {
                let item = Apple.PodcastsRSS.Item(
                    duration: try Apple.PodcastsRSS.Duration(hours: 0, minutes: 5, seconds: 7),
                    kind: .trailer,
                    season: 1,
                    episode: 42
                )
                let written = try Self.encoded([W3C.XML.Element](item))
                #expect(
                    written
                        == "<x xmlns:itunes=\"http://www.itunes.com/dtds/podcast-1.0.dtd\"><itunes:duration>00:05:07</itunes:duration><itunes:season>1</itunes:season>"
                        + "<itunes:episode>42</itunes:episode><itunes:episodeType>trailer</itunes:episodeType></x>"
                )
            }

            @Test func `an item writes every tag in order`() throws {
                let item = Apple.PodcastsRSS.Item(
                    author: "A",
                    duration: try Apple.PodcastsRSS.Duration(minutes: 5, seconds: 7),
                    explicit: true,
                    kind: .full,
                    season: 1,
                    episode: 2,
                    title: "T",
                    subtitle: "Short",
                    summary: "Long",
                    image: try IETF.RFC.`3986`.URI("https://example.com/art.jpg")
                )
                #expect(
                    try Self.encoded([W3C.XML.Element](item))
                        == "<x xmlns:itunes=\"http://www.itunes.com/dtds/podcast-1.0.dtd\"><itunes:author>A</itunes:author>"
                        + "<itunes:subtitle>Short</itunes:subtitle><itunes:summary>Long</itunes:summary><itunes:explicit>true</itunes:explicit>"
                        + "<itunes:duration>05:07</itunes:duration><itunes:image href=\"https://example.com/art.jpg\"/><itunes:season>1</itunes:season>"
                        + "<itunes:episode>2</itunes:episode><itunes:title>T</itunes:title><itunes:episodeType>full</itunes:episodeType></x>"
                )
                #expect(
                    try Self.encoded([W3C.XML.Element](Apple.PodcastsRSS.Item(explicit: false)))
                        == "<x xmlns:itunes=\"http://www.itunes.com/dtds/podcast-1.0.dtd\"><itunes:explicit>false</itunes:explicit></x>"
                )
            }

            @Test func `a blocked, explicit channel says Yes and true, and an empty one writes nothing`() throws {
                #expect(
                    try Self.encoded([W3C.XML.Element](Apple.PodcastsRSS.Channel(explicit: true, block: true)))
                        == "<x xmlns:itunes=\"http://www.itunes.com/dtds/podcast-1.0.dtd\"><itunes:block>Yes</itunes:block><itunes:explicit>true</itunes:explicit></x>"
                )
                #expect([W3C.XML.Element](Apple.PodcastsRSS.Item()).isEmpty)
            }

            @Test func `a category without a subcategory is an empty element`() throws {
                let category = Apple.PodcastsRSS.Category(text: "Arts")
                #expect(
                    try Self.encoded([W3C.XML.Element(category)])
                        == "<x xmlns:itunes=\"http://www.itunes.com/dtds/podcast-1.0.dtd\"><itunes:category text=\"Arts\"/></x>"
                )
            }

            static func encoded(_ elements: [W3C.XML.Element]) throws -> Swift.String {
                let root = W3C.XML.Element(name: "x", content: elements.map(W3C.XML.Content.element), namespaces: [.itunes])
                return Swift.String(decoding: try W3C.XML.Document(root: root).encode(), as: UTF8.self)
            }

            @Test func `the namespace is Apple's podcast namespace`() throws {
                #expect(try Self.encoded([]) == "<x xmlns:itunes=\"http://www.itunes.com/dtds/podcast-1.0.dtd\"/>")
            }
        }
    }
#endif
