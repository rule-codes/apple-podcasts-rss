public import Apple_Podcasts_RSS
internal import Cardinal

extension Apple.PodcastsRSS.Duration: Encodable, Decodable {

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        try self.init(
            hours: container.decodeIfPresent(UInt.self, forKey: .hours).map(Cardinal.init),
            minutes: Cardinal(container.decode(UInt.self, forKey: .minutes)),
            seconds: Cardinal(container.decode(UInt.self, forKey: .seconds))
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        if let hours { try container.encode(UInt(hours), forKey: .hours) }
        try container.encode(UInt(minutes), forKey: .minutes)
        try container.encode(UInt(seconds), forKey: .seconds)
    }
}
