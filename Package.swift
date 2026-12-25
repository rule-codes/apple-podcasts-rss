// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "apple-podcasts-rss",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Apple Podcasts RSS", targets: ["Apple Podcasts RSS"]),
        .library(name: "Apple Podcasts RSS XML", targets: ["Apple Podcasts RSS XML"]),
        .library(
            name: "Apple Podcasts RSS Foundation Integration",
            targets: ["Apple Podcasts RSS Foundation Integration"]
        ),
    ],
    traits: [
        .trait(name: "W3CXML", description: "Apple Podcasts RSS XML: the itunes: tags as W3C XML elements")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/apple-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5322", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-xml", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "Apple Podcasts RSS",
            dependencies: [
                .product(name: "Apple", package: "apple-publications"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "Apple Podcasts RSS XML",
            dependencies: [
                .target(name: "Apple Podcasts RSS"),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322", condition: .when(traits: ["W3CXML"])),
                .product(name: "W3C XML", package: "w3c-xml", condition: .when(traits: ["W3CXML"])),
            ]
        ),
        .target(
            name: "Apple Podcasts RSS Foundation Integration",
            dependencies: [
                .target(name: "Apple Podcasts RSS"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 3986 Foundation Integration", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5322 Foundation Integration", package: "ietf-rfc-5322"),
            ]
        ),
        .testTarget(
            name: "Apple Podcasts RSS Tests",
            dependencies: [
                .target(name: "Apple Podcasts RSS"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
            ]
        ),
        .testTarget(
            name: "Apple Podcasts RSS XML Tests",
            dependencies: [
                .target(name: "Apple Podcasts RSS"),
                .target(name: "Apple Podcasts RSS XML"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322", condition: .when(traits: ["W3CXML"])),
                .product(name: "W3C XML", package: "w3c-xml", condition: .when(traits: ["W3CXML"])),
            ]
        ),
        .testTarget(
            name: "Apple Podcasts RSS Foundation Integration Tests",
            dependencies: [
                .target(name: "Apple Podcasts RSS"),
                .target(name: "Apple Podcasts RSS Foundation Integration"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
