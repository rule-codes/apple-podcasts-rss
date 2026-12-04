public import Apple_Podcasts_RSS
internal import Cardinal

extension Apple.Podcasts.RSS.Duration: Encodable, Decodable {

    enum CodingKeys: String, CodingKey {
        case hours
        case minutes
        case seconds
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            hours: try container.decodeIfPresent(UInt.self, forKey: .hours).map(Cardinal.init),
            minutes: Cardinal(try container.decode(UInt.self, forKey: .minutes)),
            seconds: Cardinal(try container.decode(UInt.self, forKey: .seconds))
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(hours.map(UInt.init), forKey: .hours)
        try container.encode(UInt(minutes), forKey: .minutes)
        try container.encode(UInt(seconds), forKey: .seconds)
    }
}
