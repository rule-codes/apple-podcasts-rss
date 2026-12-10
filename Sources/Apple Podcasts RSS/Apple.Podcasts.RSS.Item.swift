public import Cardinal
public import IETF_RFC_3986

extension Apple.Podcasts.RSS {

    @frozen public struct Item: Hashable, Sendable {

        public let author: String?

        public let duration: Duration?

        public let explicit: Bool?

        public let episodeType: EpisodeType?

        public let season: Cardinal?

        public let episode: Cardinal?

        public let title: String?

        public let subtitle: String?

        public let summary: String?

        public let image: IETF.RFC.`3986`.URI?

        public init(
            author: String? = nil,
            duration: Duration? = nil,
            explicit: Bool? = nil,
            episodeType: EpisodeType? = nil,
            season: Cardinal? = nil,
            episode: Cardinal? = nil,
            title: String? = nil,
            subtitle: String? = nil,
            summary: String? = nil,
            image: IETF.RFC.`3986`.URI? = nil
        ) {
            self.author = author
            self.duration = duration
            self.explicit = explicit
            self.episodeType = episodeType
            self.season = season
            self.episode = episode
            self.title = title
            self.subtitle = subtitle
            self.summary = summary
            self.image = image
        }
    }
}
