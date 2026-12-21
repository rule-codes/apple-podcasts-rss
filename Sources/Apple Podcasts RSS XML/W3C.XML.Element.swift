#if W3CXML
    public import Apple_Podcasts_RSS
    import Cardinal
    import IETF_RFC_3986
    import IETF_RFC_5322
    public import W3C_XML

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
