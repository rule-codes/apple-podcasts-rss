public import Cardinal

extension Apple.PodcastsRSS.Duration {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case tooManyComponents(_ count: Cardinal)
        case invalidComponent(_ component: String)
    }
}
