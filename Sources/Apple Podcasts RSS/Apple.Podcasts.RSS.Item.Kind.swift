extension Apple.Podcasts.RSS.Item {

    @frozen public enum Kind: String, Hashable, Sendable {
        case full
        case trailer
        case bonus
    }
}
