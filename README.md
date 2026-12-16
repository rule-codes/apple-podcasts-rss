# apple-podcasts-rss

Use this package when you add Apple Podcasts' `itunes:` tags to an RSS feed as Swift values. Start from `Apple.Podcasts.RSS.Channel` and `Apple.Podcasts.RSS.Item`, with `Apple.Podcasts.RSS.Owner`, `Apple.Podcasts.RSS.Category` and `Apple.Podcasts.RSS.Duration`. The feed itself is `RSS.Channel` from rss. To write the tags as XML, add the `Apple Podcasts RSS XML` product, enable the trait `W3CXML`, and add `[W3C.XML.Element](channel)` to rss's channel element and `[W3C.XML.Element](item)` to each item element, with `W3C.XML.Namespace.itunes` declared on the root; without the trait the product is empty. For Foundation's `Codable`, add `Apple Podcasts RSS Foundation Integration`.

## Laws

- `Apple.Podcasts.RSS.Duration.init(_:)` reads seconds, minutes:seconds or hours:minutes:seconds. A single number is a total of seconds and is split into hours, minutes and seconds, with hours nil below one hour. Two components leave hours nil. Empty components, anything other than ASCII digits, more than three components and totals that overflow `UInt` are refused.
- `String(duration)` writes hours, minutes and seconds with two digits each, as `01:02:03`, and minutes and seconds alone when hours is nil.
- `Apple Podcasts RSS XML` writes each tag only when present, with the `itunes` prefix: a channel as author, block, subtitle, summary, explicit, owner, type, keywords, image and categories, an item as author, subtitle, summary, explicit, duration, image, season, episode, title and episode type. Explicit is `true` or `false`, block is `Yes` or `No`, keywords are joined by commas, an image is an `href` attribute, an owner's email is its address only, and a subcategory is an `itunes:category` inside its category.
- With `Apple Podcasts RSS Foundation Integration`, an `Apple.Podcasts.RSS.Duration` encodes as an object with `hours`, `minutes` and `seconds`, not as the iTunes text form.
