extension Apple.PodcastsRSS.Channel {

    @frozen public enum Kind: String, Hashable, Sendable {
        case episodic
        case serial
    }
}
