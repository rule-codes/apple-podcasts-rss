public import Cardinal

extension Apple.PodcastsRSS.Duration {
    @frozen public enum Error: Swift::Error, Equatable {
        case tooManyComponents(_ count: Cardinal)
        case invalidComponent(_ component: String)
        case negative(_ duration: Swift::Duration)
        case tooLong
    }
}

extension Apple.PodcastsRSS.Duration.Error: Swift.Hashable {}
