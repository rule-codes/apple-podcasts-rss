public import IETF_RFC_3986
import Product_Macro

extension Apple.PodcastsRSS {

    @Memberwise
    @frozen public struct Channel: Hashable {

        @Default(nil)
        public let author: String?

        @Default(nil)
        public let owner: Owner?

        @Default(nil)
        public let image: IETF.RFC.`3986`.URI?

        @Default([])
        public let categories: [Category]

        @Default(nil)
        public let explicit: Bool?

        @Default(nil)
        public let block: Bool?

        @Default(nil)
        public let type: Kind?

        @Default(nil)
        public let subtitle: String?

        @Default(nil)
        public let summary: String?

        @Default(nil)
        public let keywords: [String]?
    }
}
