import Apple_Podcasts_RSS

extension Apple.Podcasts.RSS.Item {

    enum CodingKeys: String, CodingKey {
        case author
        case duration
        case explicit
        case kind = "episodeType"
        case season
        case episode
        case title
        case subtitle
        case summary
        case image
    }
}
