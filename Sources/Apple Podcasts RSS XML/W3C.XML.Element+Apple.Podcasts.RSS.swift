#if W3CXML
    public import Apple_Podcasts_RSS
    import Cardinal
    import IETF_RFC_3986
    import IETF_RFC_5322
    public import W3C_XML

    extension W3C.XML.Namespace {
        public static let itunes = W3C.XML.Namespace(prefix: "itunes", uri: "http://www.itunes.com/dtds/podcast-1.0.dtd")
    }

    extension [W3C.XML.Element] {
        public init(_ channel: Apple.Podcasts.RSS.Channel) {
            var elements: [W3C.XML.Element?] = [
                channel.author.map { W3C.XML.Element(itunes: "author", $0) },
                channel.block.map { W3C.XML.Element(itunes: "block", $0 ? "Yes" : "No") },
                channel.subtitle.map { W3C.XML.Element(itunes: "subtitle", $0) },
                channel.summary.map { W3C.XML.Element(itunes: "summary", $0) },
                channel.explicit.map { W3C.XML.Element(itunes: "explicit", $0 ? "true" : "false") },
                channel.owner.map(W3C.XML.Element.init),
                channel.type.map { podcastType in W3C.XML.Element(itunes: "type", podcastType.rawValue) },
                channel.keywords.map { W3C.XML.Element(itunes: "keywords", $0.joined(separator: ",")) },
                channel.image.map { W3C.XML.Element(itunes: "image", href: $0) },
            ]
            elements += channel.categories.map(W3C.XML.Element.init)
            self = elements.compactMap(\.self)
        }

        public init(_ item: Apple.Podcasts.RSS.Item) {
            let elements: [W3C.XML.Element?] = [
                item.author.map { W3C.XML.Element(itunes: "author", $0) },
                item.subtitle.map { W3C.XML.Element(itunes: "subtitle", $0) },
                item.summary.map { W3C.XML.Element(itunes: "summary", $0) },
                item.explicit.map { W3C.XML.Element(itunes: "explicit", $0 ? "true" : "false") },
                item.duration.map { W3C.XML.Element(itunes: "duration", Swift.String($0)) },
                item.image.map { W3C.XML.Element(itunes: "image", href: $0) },
                item.season.map { W3C.XML.Element(itunes: "season", "\(UInt($0))") },
                item.episode.map { W3C.XML.Element(itunes: "episode", "\(UInt($0))") },
                item.title.map { W3C.XML.Element(itunes: "title", $0) },
                item.episodeType.map { episodeType in W3C.XML.Element(itunes: "episodeType", episodeType.rawValue) },
            ]
            self = elements.compactMap(\.self)
        }
    }

    extension W3C.XML.Element {
        public init(_ owner: Apple.Podcasts.RSS.Owner) {
            self.init(
                name: W3C.XML.Name(local: "owner", prefix: "itunes"),
                content: [
                    .element(W3C.XML.Element(itunes: "name", owner.name)),
                    .element(W3C.XML.Element(itunes: "email", owner.email.address)),
                ]
            )
        }

        public init(_ category: Apple.Podcasts.RSS.Category) {
            self.init(
                name: W3C.XML.Name(local: "category", prefix: "itunes"),
                attributes: [W3C.XML.Attribute(name: "text", value: category.text)],
                content: category.subcategory.map { subcategory in
                    [
                        .element(
                            W3C.XML.Element(
                                name: W3C.XML.Name(local: "category", prefix: "itunes"),
                                attributes: [W3C.XML.Attribute(name: "text", value: subcategory)]
                            )
                        )
                    ]
                } ?? []
            )
        }

        init(itunes name: Swift.String, _ text: Swift.String) {
            self.init(name: W3C.XML.Name(local: name, prefix: "itunes"), content: [.text(text)])
        }

        init(itunes name: Swift.String, href: IETF.RFC.`3986`.URI) {
            self.init(name: W3C.XML.Name(local: name, prefix: "itunes"), attributes: [W3C.XML.Attribute(name: "href", value: href.value)])
        }
    }
#endif
