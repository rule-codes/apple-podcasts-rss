public import Apple_Podcasts_RSS
internal import Cardinal
internal import IETF_RFC_3986
import IETF_RFC_3986_Foundation_Integration

extension Apple.PodcastsRSS.Item: Encodable, Decodable {

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            author: try container.decodeIfPresent(String.self, forKey: .author),
            duration: try container.decodeIfPresent(Apple.PodcastsRSS.Duration.self, forKey: .duration),
            explicit: try container.decodeIfPresent(Bool.self, forKey: .explicit),
            kind: try container.decodeIfPresent(Apple.PodcastsRSS.Item.Kind.self, forKey: .kind),
            season: try container.decodeIfPresent(UInt.self, forKey: .season).map(Cardinal.init),
            episode: try container.decodeIfPresent(UInt.self, forKey: .episode).map(Cardinal.init),
            title: try container.decodeIfPresent(String.self, forKey: .title),
            subtitle: try container.decodeIfPresent(String.self, forKey: .subtitle),
            summary: try container.decodeIfPresent(String.self, forKey: .summary),
            image: try container.decodeIfPresent(IETF.RFC.`3986`.URI.self, forKey: .image)
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        if let author { try container.encode(author, forKey: .author) }
        if let duration { try container.encode(duration, forKey: .duration) }
        if let explicit { try container.encode(explicit, forKey: .explicit) }
        if let kind { try container.encode(kind, forKey: .kind) }
        if let season { try container.encode(UInt(season), forKey: .season) }
        if let episode { try container.encode(UInt(episode), forKey: .episode) }
        if let title { try container.encode(title, forKey: .title) }
        if let subtitle { try container.encode(subtitle, forKey: .subtitle) }
        if let summary { try container.encode(summary, forKey: .summary) }
        if let image { try container.encode(image, forKey: .image) }
    }
}
