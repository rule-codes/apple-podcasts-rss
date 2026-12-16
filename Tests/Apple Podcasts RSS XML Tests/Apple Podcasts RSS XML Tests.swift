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
                let channel = Apple.Podcasts.RSS.Channel(
                    author: "A & B",
                    owner: Apple.Podcasts.RSS.Owner(name: "A", email: try IETF.RFC.`5322`.Mailbox("a@example.com")),
                    image: try IETF.RFC.`3986`.URI("https://example.com/art.jpg"),
                    categories: [Apple.Podcasts.RSS.Category(text: "Technology", subcategory: "Software How-To")],
                    explicit: false,
                    block: false,
                    type: .episodic,
                    subtitle: "Short",
                    summary: "Long",
                    keywords: ["swift", "ios"]
                )
                let written = Self.encoded([W3C.XML.Element](channel))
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
                let item = Apple.Podcasts.RSS.Item(
                    duration: Apple.Podcasts.RSS.Duration(hours: 0, minutes: 5, seconds: 7),
                    episodeType: .trailer,
                    season: 1,
                    episode: 42
                )
                let written = Self.encoded([W3C.XML.Element](item))
                #expect(
                    written
                        == "<x xmlns:itunes=\"http://www.itunes.com/dtds/podcast-1.0.dtd\"><itunes:duration>00:05:07</itunes:duration><itunes:season>1</itunes:season>"
                        + "<itunes:episode>42</itunes:episode><itunes:episodeType>trailer</itunes:episodeType></x>"
                )
            }

            static func encoded(_ elements: [W3C.XML.Element]) -> Swift.String {
                let root = W3C.XML.Element(name: "x", content: elements.map(W3C.XML.Content.element), namespaces: [.itunes])
                return Swift.String(decoding: W3C.XML.Document(root: root).encode(), as: UTF8.self)
            }

            @Test func `the namespace is Apple's podcast namespace`() {
                #expect(W3C.XML.Namespace.itunes.description == "xmlns:itunes=\"http://www.itunes.com/dtds/podcast-1.0.dtd\"")
            }
        }
    }
#endif
