# apple-podcasts-rss

Use this package when you add Apple Podcasts' `itunes:` tags to an RSS feed as Swift values. Start from `Apple.Podcasts.RSS.Channel` and `Apple.Podcasts.RSS.Item`, with `Apple.Podcasts.RSS.Owner`, `Apple.Podcasts.RSS.Category` and `Apple.Podcasts.RSS.Duration`. The feed itself is `RSS.Channel` from rssboard-org-rss. For Foundation's `Codable`, add `Apple Podcasts RSS Foundation Integration`.

## Laws

- `Apple.Podcasts.RSS.Duration.init(_:)` reads seconds, minutes:seconds or hours:minutes:seconds. A single number is a total of seconds and is split into hours, minutes and seconds, with hours nil below one hour. Two components leave hours nil. Empty components, anything other than ASCII digits, more than three components and totals that overflow `UInt` are refused.
- With `Apple Podcasts RSS Foundation Integration`, an `Apple.Podcasts.RSS.Duration` encodes as an object with `hours`, `minutes` and `seconds`, not as the iTunes text form.
