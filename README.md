# apple-podcasts-rss

Use this package when you add Apple Podcasts' `itunes:` tags to an RSS feed as Swift values. Start from `ITunes.Channel` and `ITunes.Item`, with `ITunes.Owner`, `ITunes.Category` and `ITunes.Duration`. The feed itself is `RSS.Channel` from rssboard-org-rss. For Foundation's `Codable`, add `ITunes Foundation Integration`.

## Laws

- `ITunes.Duration.init(_:)` reads seconds, minutes:seconds or hours:minutes:seconds. A single number is a total of seconds and is split into hours, minutes and seconds, with hours nil below one hour. Two components leave hours nil. Empty components, anything other than ASCII digits, more than three components and totals that overflow `Int` are refused.
- With `ITunes Foundation Integration`, an `ITunes.Duration` encodes as an object with `hours`, `minutes` and `seconds`, not as the iTunes text form.
