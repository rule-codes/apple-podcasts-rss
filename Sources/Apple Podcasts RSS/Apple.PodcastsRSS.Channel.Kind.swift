extension Apple.PodcastsRSS.Channel {

    @frozen public enum Kind: String, Hashable {
        case episodic
        case serial
    }
}
