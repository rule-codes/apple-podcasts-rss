extension Apple.Podcasts.RSS {

    @frozen public enum EpisodeType: String, Hashable, Sendable {
        case full
        case trailer
        case bonus
    }
}
