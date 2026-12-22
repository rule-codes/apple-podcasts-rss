extension Apple.PodcastsRSS {

    @frozen public struct Category: Hashable {
        public let text: String
        public let subcategory: String?

        public init(text: String, subcategory: String? = nil) {
            self.text = text
            self.subcategory = subcategory
        }
    }
}
