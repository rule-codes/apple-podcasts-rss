public import Cardinal

extension Apple.PodcastsRSS.Duration {
    @frozen public enum Error: Swift::Error, Equatable {
        case tooManyComponents(_ count: Cardinal)
        case invalidComponent(_ component: String)
    }
}

extension Apple.PodcastsRSS.Duration.Error: Swift.Hashable {}
