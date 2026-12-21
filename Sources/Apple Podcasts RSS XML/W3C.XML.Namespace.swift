#if W3CXML
    public import W3C_XML

    extension W3C.XML.Namespace {
        public static let itunes = W3C.XML.Namespace(prefix: "itunes", uri: "http://www.itunes.com/dtds/podcast-1.0.dtd")
    }
#endif
