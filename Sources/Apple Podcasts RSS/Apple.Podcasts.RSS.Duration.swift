public import Cardinal

extension Apple.Podcasts.RSS {

    @frozen public struct Duration: Hashable, Sendable {
        public let hours: Cardinal?
        public let minutes: Cardinal
        public let seconds: Cardinal

        public init(hours: Cardinal? = nil, minutes: Cardinal, seconds: Cardinal) {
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
            var remaining = value.utf8[...]
            for position in 0..<count {
                let colon = remaining.firstIndex(of: 0x3A) ?? remaining.endIndex
                let number = try Self.number(remaining[..<colon])
                switch position {
                case 0: numbers.first = number
                case 1: numbers.second = number
                default: numbers.third = number
                }
                remaining = colon == remaining.endIndex ? remaining[colon...] : remaining[remaining.index(after: colon)...]
            }
            let (hours, minutes, seconds): (UInt, UInt, UInt) =
                switch count {
                case 1: (0, 0, numbers.first)
                case 2: (0, numbers.first, numbers.second)
                default: (numbers.first, numbers.second, numbers.third)
                }
            let hourSeconds = hours.multipliedReportingOverflow(by: 3600)
            let minuteSeconds = minutes.multipliedReportingOverflow(by: 60)
            let partial = hourSeconds.partialValue.addingReportingOverflow(minuteSeconds.partialValue)
            let total = partial.partialValue.addingReportingOverflow(seconds)
            guard !hourSeconds.overflow, !minuteSeconds.overflow, !partial.overflow, !total.overflow else {
                throw .invalidComponent(value)
            }
            self =
                switch count {
                case 1:
                    Self(totalSeconds: Cardinal(seconds))

                case 2:
                    Self(minutes: Cardinal(minutes), seconds: Cardinal(seconds))

                default:
                    Self(hours: Cardinal(hours), minutes: Cardinal(minutes), seconds: Cardinal(seconds))
                }
        }

        public init(_ duration: Swift::Duration) {
            self.init(totalSeconds: Cardinal(UInt(duration.components.seconds)))
        }
    }
}

extension Apple.Podcasts.RSS.Duration {
    private static func number(_ component: Substring.UTF8View) throws(Error) -> UInt {
        guard !component.isEmpty, component.allSatisfy({ (0x30...0x39).contains($0) }) else {
            throw .invalidComponent(String(decoding: component, as: UTF8.self))
        }
        var total: UInt = 0
        for byte in component {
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

extension Apple.Podcasts.RSS.Duration {
    public var totalSeconds: Cardinal {
        Cardinal(UInt(hours ?? .zero) * 3600 + UInt(minutes) * 60 + UInt(seconds))
    }

    public var swiftDuration: Swift::Duration {
        .seconds(UInt(self.totalSeconds))
    }
}

extension Apple.Podcasts.RSS.Duration: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: UInt) {
        self.init(totalSeconds: Cardinal(value))
    }
}
