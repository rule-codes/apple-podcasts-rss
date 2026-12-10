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
            let components = value.utf8.split(separator: 0x3A, omittingEmptySubsequences: false)
            guard components.count <= 3 else { throw .tooManyComponents(Cardinal(UInt(components.count))) }
            let numbers = try components.map { (component: Substring.UTF8View) throws(Error) -> UInt in
                try Self.number(component)
            }
            let weights: [UInt] = [1, 60, 3600]
            var total: UInt = 0
            for (number, weight) in zip(numbers.reversed(), weights) {
                let scaled = number.multipliedReportingOverflow(by: weight)
                let sum = total.addingReportingOverflow(scaled.partialValue)
                guard !scaled.overflow, !sum.overflow else { throw .invalidComponent(value) }
                total = sum.partialValue
            }
            self =
                switch numbers.count {
                case 1:
                    Self(totalSeconds: Cardinal(numbers[0]))

                case 2:
                    Self(minutes: Cardinal(numbers[0]), seconds: Cardinal(numbers[1]))

                default:
                    Self(hours: Cardinal(numbers[0]), minutes: Cardinal(numbers[1]), seconds: Cardinal(numbers[2]))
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
