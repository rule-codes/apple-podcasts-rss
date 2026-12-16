public import Apple_Podcasts_RSS
internal import IETF_RFC_3986
import IETF_RFC_3986_Foundation_Integration

extension Apple.Podcasts.RSS.Channel: Encodable, Decodable {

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

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            author: try container.decodeIfPresent(String.self, forKey: .author),
            owner: try container.decodeIfPresent(Apple.Podcasts.RSS.Owner.self, forKey: .owner),
            image: try container.decodeIfPresent(IETF.RFC.`3986`.URI.self, forKey: .image),
            categories: try container.decodeIfPresent([Apple.Podcasts.RSS.Category].self, forKey: .categories)
                ?? [],
            explicit: try container.decodeIfPresent(Bool.self, forKey: .explicit),
            block: try container.decodeIfPresent(Bool.self, forKey: .block),
            type: try container.decodeIfPresent(Apple.Podcasts.RSS.PodcastType.self, forKey: .type),
            subtitle: try container.decodeIfPresent(String.self, forKey: .subtitle),
            summary: try container.decodeIfPresent(String.self, forKey: .summary),
            keywords: try container.decodeIfPresent([String].self, forKey: .keywords)
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(author, forKey: .author)
        try container.encodeIfPresent(owner, forKey: .owner)
        try container.encodeIfPresent(image, forKey: .image)
        try container.encode(categories, forKey: .categories)
        try container.encodeIfPresent(explicit, forKey: .explicit)
        try container.encodeIfPresent(block, forKey: .block)
        try container.encodeIfPresent(type, forKey: .type)
        try container.encodeIfPresent(subtitle, forKey: .subtitle)
        try container.encodeIfPresent(summary, forKey: .summary)
        try container.encodeIfPresent(keywords, forKey: .keywords)
    }
}
