extension String {
    public init(_ duration: Apple.Podcasts.RSS.Duration) {
        let minutes = Self.twoDigits(UInt(duration.minutes))
        let seconds = Self.twoDigits(UInt(duration.seconds))
        guard let hours = duration.hours else {
            self = "\(minutes):\(seconds)"
            return
        }
        self = "\(Self.twoDigits(UInt(hours))):\(minutes):\(seconds)"
    }

    private static func twoDigits(_ value: UInt) -> String {
        value < 10 ? "0\(value)" : "\(value)"
    }
}
