#if W3CXML
    public import Apple_Podcasts_RSS
    import Cardinal
    import IETF_RFC_3986
    import IETF_RFC_5322
    public import W3C_XML

    extension [W3C.XML.Element] {
        public init(_ channel: Apple.Podcasts.RSS.Channel) {
            var elements: [W3C.XML.Element?] = [
                channel.author.map { W3C.XML.Element(itunes: "author", $0) },
                channel.block.map { W3C.XML.Element(itunes: "block", $0 ? "Yes" : "No") },
                channel.subtitle.map { W3C.XML.Element(itunes: "subtitle", $0) },
                channel.summary.map { W3C.XML.Element(itunes: "summary", $0) },
                channel.explicit.map { W3C.XML.Element(itunes: "explicit", $0 ? "true" : "false") },
                channel.owner.map(W3C.XML.Element.init),
                channel.type.map { kind in W3C.XML.Element(itunes: "type", kind.rawValue) },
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
                item.kind.map { kind in W3C.XML.Element(itunes: "episodeType", kind.rawValue) },
            ]
            self = elements.compactMap(\.self)
        }
    }
#endif
