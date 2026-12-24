public import Cardinal
public import IETF_RFC_3986
import Product_Macro

extension Apple.PodcastsRSS {

    @Memberwise
    @frozen public struct Item: Hashable {

        @Default(nil)
        public let author: String?

        @Default(nil)
        public let duration: Duration?

        @Default(nil)
        public let explicit: Bool?

        @Default(nil)
        public let kind: Kind?

        @Default(nil)
        public let season: Cardinal?

        @Default(nil)
        public let episode: Cardinal?

        @Default(nil)
        public let title: String?

        @Default(nil)
        public let subtitle: String?

        @Default(nil)
        public let summary: String?

        @Default(nil)
        public let image: IETF.RFC.`3986`.URI?
    }
}
