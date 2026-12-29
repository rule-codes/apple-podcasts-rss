#if W3CXML
    public import Apple_Podcasts_RSS
    import Cardinal
    import IETF_RFC_3986
    import IETF_RFC_5322
    public import W3C_XML

    extension W3C.XML.Element {
        public init(_ owner: Apple.PodcastsRSS.Owner) {
            self.init(
                name: "itunes:owner",
                content: [
                    .element(W3C.XML.Element("itunes:name", text: owner.name)),
                    .element(W3C.XML.Element("itunes:email", text: owner.email.address)),
                ]
            )
        }

        public init(_ category: Apple.PodcastsRSS.Category) {
            self.init(
                name: "itunes:category",
                attributes: [W3C.XML.Attribute(name: "text", value: category.text)],
                content: category.subcategory.map { subcategory in
                    [
                        .element(
                            W3C.XML.Element(
                                name: "itunes:category",
                                attributes: [W3C.XML.Attribute(name: "text", value: subcategory)]
                            )
                        )
                    ]
                } ?? []
            )
        }

        init(_ name: W3C.XML.Name, text: Swift.String) {
            self.init(name: name, content: [.text(text)])
        }

        init(_ name: W3C.XML.Name, href: IETF.RFC.`3986`.URI) {
            self.init(name: name, attributes: [W3C.XML.Attribute(name: "href", value: href.value)])
        }
    }
#endif
