extension Apple.PodcastsRSS.Item {

    @frozen public enum Kind: String, Hashable, Sendable {
        case full
        case trailer
        case bonus
    }
}
