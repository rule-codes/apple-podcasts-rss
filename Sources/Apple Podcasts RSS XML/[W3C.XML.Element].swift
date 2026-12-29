#if W3CXML
    public import Apple_Podcasts_RSS
    import Cardinal
    import IETF_RFC_3986
    import IETF_RFC_5322
    public import W3C_XML

    extension [W3C.XML.Element] {
        public init(_ channel: Apple.PodcastsRSS.Channel) {
            self.init()
            if let author = channel.author { append(W3C.XML.Element("itunes:author", text: author)) }
            if let block = channel.block { append(W3C.XML.Element("itunes:block", text: block ? "Yes" : "No")) }
            if let subtitle = channel.subtitle { append(W3C.XML.Element("itunes:subtitle", text: subtitle)) }
            if let summary = channel.summary { append(W3C.XML.Element("itunes:summary", text: summary)) }
            if let explicit = channel.explicit { append(W3C.XML.Element("itunes:explicit", text: explicit ? "true" : "false")) }
            if let owner = channel.owner { append(W3C.XML.Element(owner)) }
            if let kind = channel.type { append(W3C.XML.Element("itunes:type", text: kind.rawValue)) }
            if let keywords = channel.keywords { append(W3C.XML.Element("itunes:keywords", text: keywords.joined(separator: ","))) }
            if let image = channel.image { append(W3C.XML.Element("itunes:image", href: image)) }
            for category in channel.categories { append(W3C.XML.Element(category)) }
        }

        public init(_ item: Apple.PodcastsRSS.Item) {
            self.init()
            if let author = item.author { append(W3C.XML.Element("itunes:author", text: author)) }
            if let subtitle = item.subtitle { append(W3C.XML.Element("itunes:subtitle", text: subtitle)) }
            if let summary = item.summary { append(W3C.XML.Element("itunes:summary", text: summary)) }
            if let explicit = item.explicit { append(W3C.XML.Element("itunes:explicit", text: explicit ? "true" : "false")) }
            if let duration = item.duration { append(W3C.XML.Element("itunes:duration", text: Swift.String(duration))) }
            if let image = item.image { append(W3C.XML.Element("itunes:image", href: image)) }
            if let season = item.season { append(W3C.XML.Element("itunes:season", text: "\(UInt(season))")) }
            if let episode = item.episode { append(W3C.XML.Element("itunes:episode", text: "\(UInt(episode))")) }
            if let title = item.title { append(W3C.XML.Element("itunes:title", text: title)) }
            if let kind = item.kind { append(W3C.XML.Element("itunes:episodeType", text: kind.rawValue)) }
        }
    }
#endif
