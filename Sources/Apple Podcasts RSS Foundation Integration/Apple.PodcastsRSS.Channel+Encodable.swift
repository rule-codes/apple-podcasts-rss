public import Apple_Podcasts_RSS
internal import IETF_RFC_3986
import IETF_RFC_3986_Foundation_Integration

extension Apple.PodcastsRSS.Channel: Encodable, Decodable {

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            author: try container.decodeIfPresent(String.self, forKey: .author),
            owner: try container.decodeIfPresent(Apple.PodcastsRSS.Owner.self, forKey: .owner),
            image: try container.decodeIfPresent(IETF.RFC.`3986`.URI.self, forKey: .image),
            categories: try container.decodeIfPresent([Apple.PodcastsRSS.Category].self, forKey: .categories) ?? [],
            explicit: try container.decodeIfPresent(Bool.self, forKey: .explicit),
            block: try container.decodeIfPresent(Bool.self, forKey: .block),
            type: try container.decodeIfPresent(Apple.PodcastsRSS.Channel.Kind.self, forKey: .type),
            subtitle: try container.decodeIfPresent(String.self, forKey: .subtitle),
            summary: try container.decodeIfPresent(String.self, forKey: .summary),
            keywords: try container.decodeIfPresent([String].self, forKey: .keywords)
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        if let author { try container.encode(author, forKey: .author) }
        if let owner { try container.encode(owner, forKey: .owner) }
        if let image { try container.encode(image, forKey: .image) }
        try container.encode(categories, forKey: .categories)
        if let explicit { try container.encode(explicit, forKey: .explicit) }
        if let block { try container.encode(block, forKey: .block) }
        if let type { try container.encode(type, forKey: .type) }
        if let subtitle { try container.encode(subtitle, forKey: .subtitle) }
        if let summary { try container.encode(summary, forKey: .summary) }
        if let keywords { try container.encode(keywords, forKey: .keywords) }
    }
}
