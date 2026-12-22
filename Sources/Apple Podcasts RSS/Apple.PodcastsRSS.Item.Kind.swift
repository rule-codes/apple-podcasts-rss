extension Apple.PodcastsRSS.Item {

    @frozen public enum Kind: String, Hashable {
        case full
        case trailer
        case bonus
    }
}
