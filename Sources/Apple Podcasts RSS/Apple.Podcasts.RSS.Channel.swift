public import IETF_RFC_3986

extension Apple.Podcasts.RSS {

    @frozen public struct Channel: Hashable, Sendable {

        public let author: String?

        public let owner: Owner?

        public let image: IETF.RFC.`3986`.URI?

        public let categories: [Category]

        public let explicit: Bool?

        public let block: Bool?

        public let type: PodcastType?

        public let subtitle: String?

        public let summary: String?

        public let keywords: [String]?

        public init(
            author: String? = nil,
            owner: Owner? = nil,
            image: IETF.RFC.`3986`.URI? = nil,
            categories: [Category] = [],
            explicit: Bool? = nil,
            block: Bool? = nil,
            type: PodcastType? = nil,
            subtitle: String? = nil,
            summary: String? = nil,
            keywords: [String]? = nil
        ) {
            self.author = author
            self.owner = owner
            self.image = image
            self.categories = categories
            self.explicit = explicit
            self.block = block
            self.type = type
            self.subtitle = subtitle
            self.summary = summary
            self.keywords = keywords
        }
    }
}
