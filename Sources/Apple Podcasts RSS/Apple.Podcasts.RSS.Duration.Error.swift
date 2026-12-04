public import Cardinal

extension Apple.Podcasts.RSS.Duration {
    public enum Error: Swift::Error, Sendable, Equatable {
        case tooManyComponents(_ count: Cardinal)
        case invalidComponent(_ component: String)
    }
}
