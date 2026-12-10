public import IETF_RFC_5322

extension Apple.Podcasts.RSS {

    @frozen public struct Owner: Hashable, Sendable {
        public let name: String
        public let email: IETF.RFC.`5322`.Mailbox

        public init(name: String, email: IETF.RFC.`5322`.Mailbox) {
            self.name = name
            self.email = email
        }
    }
}
