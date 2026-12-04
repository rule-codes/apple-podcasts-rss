public import Apple_Podcasts_RSS

extension Apple.Podcasts.RSS.PodcastType: Encodable, Decodable {

    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let rawValue = try container.decode(String.self)
        guard let podcastType = Apple.Podcasts.RSS.PodcastType(rawValue: rawValue) else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Podcast type must be episodic or serial, got \(rawValue)"
            )
        }
        self = podcastType
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}
