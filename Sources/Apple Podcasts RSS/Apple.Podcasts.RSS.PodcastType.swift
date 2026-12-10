extension Apple.Podcasts.RSS {

    @frozen public enum PodcastType: String, Hashable, Sendable {
        case episodic
        case serial
    }
}
