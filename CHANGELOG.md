# Changelog

Written for the person deciding whether to upgrade, not for the person who
wrote the commit. Every entry answers "what changes for my site", and anything
that could break a build is marked.

The theme directory takes the newest semantic tag, so a release that is not
tagged is a release nobody installs.

## Unreleased

### Added

- **Markdown render hooks.** Images, links and headings are no longer whatever
  Goldmark happened to emit. An image with a title becomes a `<figure>` with a
  `<figcaption>`; every image gets `loading="lazy"`, `decoding="async"`, and
  intrinsic dimensions when it is a page resource. A link that leaves the site
  opens in a new tab and says so to a screen reader. Every heading gets an id and
  a self-link that appears on hover *and* on keyboard focus.
- **`figure` shortcode** for the cases Markdown cannot express: `src`, `alt`,
  `caption`, `class`, `link`, `width`, `height`.
- **i18n.** Every visible string and every `aria-label` now comes from `i18n/`.
  English, Simplified Chinese and Japanese ship with the theme. A multilingual
  site gets a language switcher in the header and `hreflang` alternates in the
  head; a single-language site gets neither and needs no configuration.
- **Open Graph images, JSON-LD and `<meta name="theme-color">`.** Share cards
  resolve through `cover.image`, `cover`, page `images`, site `images`, then
  `defaultOgImage`. A card in `assets/` is cropped to 1200×630; one in `static/`
  is published as-is. JSON-LD emits `BlogPosting`, `WebSite` and `CollectionPage`
  with output that cannot break out of its own script element.
- **Graphite appearance.** Aqua's real second appearance: the same interface with
  its blue accents desaturated to slate, the paper unchanged. Set
  `appearance = "graphite"` and nothing else. This is not dark mode.
- **Archive page.** A `layout: archive` page lists every dated post, one window
  per year, newest first. It exists because this theme has no search box, and a
  shelf is a better answer to "I half remember something" than a query is.
- **Related reading** after every article, and **breadcrumbs** on any page at
  least two levels below home.
- **`extend_head.html` and `extend_footer.html`.** Two empty partials that ship
  with the theme and are meant to be overridden in your site. This is where
  analytics, comment widgets and scripts go — the theme still renders none of its
  own, and you no longer need a fork to add one.
- **Print styles** for prose, figures and captions.

### Fixed

- A site with no content rendered a title bar over nothing. It now says so.
- `og:image` from `defaultOgImage` was never cropped, in either `assets/` or
  `static/`; the resolution fell straight through to a raw path.
- The home list title fell back to the literal word "Writing" on every
  non-English site. It now falls back to a translated string.

### Changed

- **`listTitle` default is now translated.** If you relied on the word "Writing"
  appearing, set it explicitly.
- The pager labels follow the words on screen (`← Newer` / `Older →`), which is
  unchanged visually, but the i18n keys are `newer` and `older` in that order —
  `.Paginator.Prev` is the newer page, and naming it after the field would have
  inverted the meaning in every language.

### Upgrading

Nothing here removes a setting. Two things are worth doing at once:

1. Set `[markup.goldmark.parser] wrapStandAloneImageWithinParagraph = false` in
   your site config. Without it, a captioned image produces invalid HTML
   (`<figure>` inside `<p>`); the theme cannot set this for you, because Hugo
   does not merge that key from a theme's config.
2. Add a `layout: archive` page if you want an archive. A theme cannot mint a URL.
