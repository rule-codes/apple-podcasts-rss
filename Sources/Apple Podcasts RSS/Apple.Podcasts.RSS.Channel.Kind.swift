extension Apple.Podcasts.RSS.Channel {

    @frozen public enum Kind: String, Hashable, Sendable {
        case episodic
        case serial
    }
}
