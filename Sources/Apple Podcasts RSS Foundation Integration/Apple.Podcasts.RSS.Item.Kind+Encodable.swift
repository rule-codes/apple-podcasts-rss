public import Apple_Podcasts_RSS

extension Apple.Podcasts.RSS.Item.Kind: Encodable, Decodable {

    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let rawValue = try container.decode(String.self)
        guard let kind = Apple.Podcasts.RSS.Item.Kind(rawValue: rawValue) else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Episode type must be full, trailer or bonus, got \(rawValue)"
            )
        }
        self = kind
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}
