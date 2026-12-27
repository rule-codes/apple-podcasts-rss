#if (os(macOS) || os(Linux)) && !DEBUG
    import Apple_Podcasts_RSS
    import Apple_Podcasts_RSS_Foundation_Integration
    import Benchmark
    import Foundation
    import Testing

    extension Allocations {
        static func reading<Value: Decodable>(_ call: String, expected: UInt, _ type: Value.Type, _ json: String) {
            let decoder = JSONDecoder()
            let data = Data(json.utf8)
            Self.record(call, expected: expected) {
                do { Benchmark.consume(try decoder.decode(type, from: data)) } catch { Issue.record("the counted call is refused") }
            }
        }

        static func writing<Value: Codable>(_ call: String, expected: UInt, _ type: Value.Type, _ json: String) throws {
            let encoder = JSONEncoder()
            let value = try JSONDecoder().decode(type, from: Data(json.utf8))
            Self.record(call, expected: expected) {
                do { Benchmark.consume(try encoder.encode(value)) } catch { Issue.record("the counted call is refused") }
            }
        }

        @Test
        func `Category.init(from:) through a JSON decoder`() {
            Self.reading(
                "Apple.PodcastsRSS.Category.init(from:)",
                expected: 11,
                Apple.PodcastsRSS.Category.self,
                #"{"text":"Technology","subcategory":"Podcasting"}"#
            )
        }

        @Test
        func `Category.encode(to:) through a JSON encoder`() throws {
            try Self.writing(
                "Apple.PodcastsRSS.Category.encode(to:)",
                expected: 8,
                Apple.PodcastsRSS.Category.self,
                #"{"text":"Technology","subcategory":"Podcasting"}"#
            )
        }

        @Test
        func `Channel.init(from:) through a JSON decoder`() {
            Self.reading(
                "Apple.PodcastsRSS.Channel.init(from:)",
                expected: 15,
                Apple.PodcastsRSS.Channel.self,
                #"{"author":"John Doe","categories":[],"explicit":true,"block":false,"subtitle":"Short","summary":"Long"}"#
            )
        }

        @Test
        func `Channel.encode(to:) through a JSON encoder`() throws {
            try Self.writing(
                "Apple.PodcastsRSS.Channel.encode(to:)",
                expected: 12,
                Apple.PodcastsRSS.Channel.self,
                #"{"author":"John Doe","categories":[],"explicit":true,"block":false,"subtitle":"Short","summary":"Long"}"#
            )
        }

        @Test
        func `Channel.Kind.init(from:) through a JSON decoder`() {
            Self.reading(
                "Apple.PodcastsRSS.Channel.Kind.init(from:)",
                expected: 5,
                Apple.PodcastsRSS.Channel.Kind.self,
                #""serial""#
            )
        }

        @Test
        func `Channel.Kind.encode(to:) through a JSON encoder`() throws {
            try Self.writing(
                "Apple.PodcastsRSS.Channel.Kind.encode(to:)",
                expected: 3,
                Apple.PodcastsRSS.Channel.Kind.self,
                #""serial""#
            )
        }

        @Test
        func `Duration.init(from:) through a JSON decoder`() {
            Self.reading(
                "Apple.PodcastsRSS.Duration.init(from:)",
                expected: 11,
                Apple.PodcastsRSS.Duration.self,
                #"{"hours":1,"minutes":30,"seconds":45}"#
            )
        }

        @Test
        func `Duration.encode(to:) through a JSON encoder`() throws {
            try Self.writing(
                "Apple.PodcastsRSS.Duration.encode(to:)",
                expected: 8,
                Apple.PodcastsRSS.Duration.self,
                #"{"hours":1,"minutes":30,"seconds":45}"#
            )
        }

        @Test
        func `Item.init(from:) through a JSON decoder`() {
            Self.reading(
                "Apple.PodcastsRSS.Item.init(from:)",
                expected: 12,
                Apple.PodcastsRSS.Item.self,
                #"{"author":"John Doe","explicit":false,"season":2,"episode":5,"title":"Title","subtitle":"Short","summary":"Long"}"#
            )
        }

        @Test
        func `Item.encode(to:) through a JSON encoder`() throws {
            try Self.writing(
                "Apple.PodcastsRSS.Item.encode(to:)",
                expected: 10,
                Apple.PodcastsRSS.Item.self,
                #"{"author":"John Doe","explicit":false,"season":2,"episode":5,"title":"Title","subtitle":"Short","summary":"Long"}"#
            )
        }

        @Test
        func `Item.Kind.init(from:) through a JSON decoder`() {
            Self.reading(
                "Apple.PodcastsRSS.Item.Kind.init(from:)",
                expected: 5,
                Apple.PodcastsRSS.Item.Kind.self,
                #""bonus""#
            )
        }

        @Test
        func `Item.Kind.encode(to:) through a JSON encoder`() throws {
            try Self.writing(
                "Apple.PodcastsRSS.Item.Kind.encode(to:)",
                expected: 3,
                Apple.PodcastsRSS.Item.Kind.self,
                #""bonus""#
            )
        }

        @Test
        func `Owner.init(from:) through a JSON decoder`() {
            Self.reading(
                "Apple.PodcastsRSS.Owner.init(from:)",
                expected: 19,
                Apple.PodcastsRSS.Owner.self,
                #"{"name":"Jane Smith","email":"jane@example.com"}"#
            )
        }

        @Test
        func `Owner.encode(to:) through a JSON encoder`() throws {
            try Self.writing(
                "Apple.PodcastsRSS.Owner.encode(to:)",
                expected: 12,
                Apple.PodcastsRSS.Owner.self,
                #"{"name":"Jane Smith","email":"jane@example.com"}"#
            )
        }
    }
#endif
