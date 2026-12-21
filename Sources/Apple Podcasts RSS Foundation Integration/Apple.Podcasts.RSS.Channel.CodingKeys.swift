import Apple_Podcasts_RSS

extension Apple.Podcasts.RSS.Channel {

    enum CodingKeys: String, CodingKey {
        case author
        case owner
        case image
        case categories
        case explicit
        case block
        case type
        case subtitle
        case summary
        case keywords
    }
}
