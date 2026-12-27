# apple-podcasts-rss

Not affiliated with or endorsed by Apple.

Use this package when you add Apple Podcasts' itunes: tags to an RSS feed as Swift values.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/apple-podcasts-rss", branch: "main")`
- `.product(name: "Apple Podcasts RSS", package: "apple-podcasts-rss")`
- `.product(name: "Apple Podcasts RSS XML", package: "apple-podcasts-rss")`
- `.product(name: "Apple Podcasts RSS Foundation Integration", package: "apple-podcasts-rss")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Apple Podcasts RSS` (library)
- `Apple Podcasts RSS XML` (library)
- `Apple Podcasts RSS Foundation Integration` (library)

## Traits

- `W3CXML`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Apple_Podcasts_RSS

- `Apple.PodcastsRSS` (enum)
- `Apple.PodcastsRSS.Category` (struct)
- `Apple.PodcastsRSS.Channel` (struct)
- `Apple.PodcastsRSS.Channel.Kind` (enum)
- `Apple.PodcastsRSS.Duration` (struct)
- `Apple.PodcastsRSS.Duration.Error` (enum)
- `Apple.PodcastsRSS.Item` (struct)
- `Apple.PodcastsRSS.Item.Kind` (enum)
- `Apple.PodcastsRSS.Owner` (struct)
