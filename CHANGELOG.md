# Changelog

Written for the person deciding whether to upgrade, not for the person who
wrote the commit. Every entry answers "what changes for my site", and anything
that could break a build is marked.

The theme directory takes the newest semantic tag, so a release that is not
tagged is a release nobody installs.

## v0.2.0

Closer to the interface it is a tribute to, and closer to what a blog actually
needs. Every claim below was measured against a real build.

### Added

- **Title bars carry pinstripes.** Apple's own words on Aqua: "Title bars of
  windows are no longer platinum gray, but a subtle blending of translucent
  stripes." They were missing. The stripes are a CSS gradient, they sit on the
  chrome only, and the reading surface stays white — which is where the original
  put them too.
- **The default button pulses.** It is the single most recognisable behaviour in
  Aqua and this theme had a static gradient. The animation moves opacity only, so
  it cannot repaint the label, and `prefers-reduced-motion` stops it dead rather
  than slowing it.
- **Focus is a hazy glow**, not a hard collar — again Apple's description of its
  own interface. The measurable ring stays, so nothing is lost to accessibility.
- **Windows cast real shadows, and the foreground one casts more.** Aqua used
  depth to say how many windows were open; the first window on a page is now the
  foreground one.
- **Aqua scrollbars** — a 15px gutter with a gel thumb and both steppers together
  at one end. WebKit only; other engines keep their native bars and nothing breaks.
- **`alert` shortcode** with Apple's three levels — `note`, `caution`, `stop` —
  which describe what the reader should do rather than how technically severe the
  sentence is. An unknown level falls back to `note` instead of failing the build.
- **Series navigation.** A post in a series says "Part 2 of 4" and links the rest.
  Requires declaring `series` as a taxonomy; see the README.
- **Author byline and an "updated" date.** The date only appears when `lastmod` is
  more than a week past `date`, because inside a week an edit is still the writing.
- **Selection colour**, per appearance.

### Fixed

- **Wide tables never actually scrolled.** The stylesheet had `overflow-x: auto`,
  but a `display:block` table sizes itself to its content, so nothing ever
  overflowed and the rule was dead code. A minimum inline size on cells makes the
  overflow real, without pushing the column's right edge out.
- **Images 404 on a site served from a subpath** — GitHub project Pages and most
  documentation hosts. `relURL` treats a leading slash as already-rooted and
  returns it unchanged, so a Markdown `/photo.png` pointed at the domain root.
  Affected both the image render hook and the `figure` shortcode.
- Footnote references and back-references were unstyled, so the round trip between
  body text and the notes had no affordance.

### Changed

- The article title bar no longer repeats the date; the dateline below it carries
  it, and saying it twice in one window reads like a bug.
- The alert region is a `<section>` named by its visible heading. It deliberately
  does not use `role="alert"`, which is a live region and would interrupt a screen
  reader for text that was already there.

### Upgrading

Nothing is removed. Two things to check:

1. `[markup] noClasses = false` and `wrapStandAloneImageWithinParagraph = false`
   are required. Without the first, code blocks render as dark Monokai rectangles;
   without the second, captions become tooltips.
2. If you want series navigation, add `series = "series"` under `[taxonomies]`.

---

## Unreleased

Nothing yet.
