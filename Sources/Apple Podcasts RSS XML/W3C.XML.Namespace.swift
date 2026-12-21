#if W3CXML
    public import Apple_Podcasts_RSS
    import Cardinal
    import IETF_RFC_3986
    import IETF_RFC_5322
    public import W3C_XML

    extension W3C.XML.Namespace {
        public static let itunes = W3C.XML.Namespace(prefix: "itunes", uri: "http://www.itunes.com/dtds/podcast-1.0.dtd")
    }
#endif
