public import Cardinal

extension Apple.PodcastsRSS {

    @frozen public struct Duration: Hashable {
        public let hours: Cardinal?
        public let minutes: Cardinal
        public let seconds: Cardinal

        public init(hours: Cardinal? = nil, minutes: Cardinal, seconds: Cardinal) throws(Error) {
            let hourSeconds = UInt(hours ?? .zero).multipliedReportingOverflow(by: 3600)
            let minuteSeconds = UInt(minutes).multipliedReportingOverflow(by: 60)
            let partial = hourSeconds.partialValue.addingReportingOverflow(minuteSeconds.partialValue)
            let total = partial.partialValue.addingReportingOverflow(UInt(seconds))
            guard !hourSeconds.overflow, !minuteSeconds.overflow, !partial.overflow, !total.overflow else {
                throw .tooLong
            }
            self.hours = hours
            self.minutes = minutes
            self.seconds = seconds
        }

        public init(totalSeconds: Cardinal) {
            let total = UInt(totalSeconds)
            self.hours = total >= 3600 ? Cardinal(total / 3600) : nil
            self.minutes = Cardinal((total % 3600) / 60)
            self.seconds = Cardinal(total % 60)
        }

        public init(_ value: String) throws(Error) {
            let count = value.utf8.count { $0 == 0x3A } + 1
            guard count <= 3 else { throw .tooManyComponents(Cardinal(UInt(count))) }
            var numbers: (first: UInt, second: UInt, third: UInt) = (0, 0, 0)
            var remaining = Substring(value).utf8
            for position in 0..<count {
                let component = remaining.prefix { $0 != 0x3A }
                let number = try Self.number(component)
                switch position {
                case 0: numbers.first = number
                case 1: numbers.second = number
                default: numbers.third = number
                }
                remaining = remaining.dropFirst(component.count).dropFirst()
            }
            self =
                switch count {
                case 1:
                    Self(totalSeconds: Cardinal(numbers.first))

                case 2:
                    try Self(minutes: Cardinal(numbers.first), seconds: Cardinal(numbers.second))

                default:
                    try Self(
                        hours: Cardinal(numbers.first),
                        minutes: Cardinal(numbers.second),
                        seconds: Cardinal(numbers.third)
                    )
                }
        }

        public init(_ duration: Swift::Duration) throws(Error) {
            let seconds = duration.attoseconds / 1_000_000_000_000_000_000
            guard seconds >= 0 else { throw .negative(duration) }
            guard let total = UInt(exactly: seconds) else { throw .tooLong }
            self.init(totalSeconds: Cardinal(total))
        }
    }
}

extension Apple.PodcastsRSS.Duration {
    private static func number(_ component: Substring.UTF8View) throws(Error) -> UInt {
        guard !component.isEmpty else { throw .invalidComponent("") }
        var total: UInt = 0
        for byte in component {
            guard byte >= 0x30, byte <= 0x39 else {
                throw .invalidComponent(String(decoding: component, as: UTF8.self))
            }
            let shifted = total.multipliedReportingOverflow(by: 10)
            let sum = shifted.partialValue.addingReportingOverflow(UInt(byte - 0x30))
            guard !shifted.overflow, !sum.overflow else {
                throw .invalidComponent(String(decoding: component, as: UTF8.self))
            }
            total = sum.partialValue
        }
        return total
    }
}

extension Apple.PodcastsRSS.Duration {
    public var totalSeconds: Cardinal {
        Cardinal(UInt(hours ?? .zero) &* 3600 &+ UInt(minutes) &* 60 &+ UInt(seconds))
    }

    public var swift: Swift::Duration {
        .seconds(UInt(self.totalSeconds))
    }
}

extension Apple.PodcastsRSS.Duration: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: UInt) {
        self.init(totalSeconds: Cardinal(value))
    }
}
