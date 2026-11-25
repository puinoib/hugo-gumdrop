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

### Removed

- **GitHub Actions.** Two workflows built the theme on the floor Hugo version, on
  the newest, on a bare site and on Graphite, plus one that published the demo.
  Both are gone. A theme that runs on Hugo's binary should be checkable with
  Hugo's binary, and requiring a service account to verify a stylesheet is a lot
  of machinery for a folder of CSS.

  The checks were not thrown away with the machinery. `scripts/check.sh` runs the
  same six locally: the two settings Hugo will not carry from a theme, a site
  that configured nothing, Graphite, every level of the alert shortcode, and the
  rule that no window is nested inside another. Every one exists because
  something broke once, and most of them fail silently.

  The demo is published by hand now; `theme.toml` says what the command is.

### Added

- **Print styles for the chrome.** A page printed from this theme printed a
  window: grey page ground, drop shadow, glass title bar, traffic lights, the tab
  bar, the pager and the skip link, all on paper. The window stops being a
  window — ground and shadow go, the title bar becomes a heading with a rule
  under it, and what cannot be clicked with a pen is dropped.

### Fixed — accessibility

- **Wide tables are readable by keyboard again.** Making the table its own scroll
  container needed `display: block`, which drops the table role — a screen reader
  stopped announcing rows and columns — and a scrollable region is unreachable by
  keyboard without a `tabindex` the theme cannot add, because Hugo has no table
  render hook. The cell floor is 5rem rather than 7rem, which makes a
  seven-column table 560px in a 605px column: it fits, keeps its semantics, and
  never scrolls. Headers wrap to three lines instead of two. That is the trade.
- **Prose links were distinguished by colour alone**, a WCAG 1.4.1 (Level A)
  failure. The exception for colour-only links needs 3:1 against surrounding
  text; measured, it was 2.53:1. Links in prose are now permanently underlined —
  which is also what Mac OS X did — and hover darkens the ink instead of adding
  the underline. Heading anchors are excluded: a `#` is not a link *in text*.
- **Alert blocks are groups, not regions.** A `<section>` with an accessible name
  is a landmark, so six alerts put six identically-named entries in the landmark
  list. `role="group"` keeps the name and stops polluting the outline.
- **The selected tab's label was 4.16:1** against the lightest stop of its own
  gradient, where a 13px bold label needs 4.5. The stop moves from `#4a7fbb` to
  `#4377b2`, same hue at lower lightness, 4.65:1. This is the one place the theme
  deliberately departs from a sampled Aqua colour: it is a text background first
  and a material second.
- **One Chroma token was 4.41:1**, a hair under 4.5, on the code block's sunken
  well. The `--gd-` colours were measured; this palette never was. `.nc` is now
  `#3c6970`.

### Fixed — a site with no title

`hugo new site` writes a config with no `title`, so this is the first state of
every install rather than an edge case. It produced four empty things and then
five more:

- an empty `<title>`, which is a WCAG failure and not a cosmetic one — the
  browser falls back to the URL and tabs become indistinguishable;
- an empty `<h1>` in the home window, announced as a heading containing nothing,
  with an `aria-labelledby` pointing at nothing;
- a brand link with no accessible name — a tab stop that reads as silence;
- a footer saying `© 2026` with a trailing space;
- `og:site_name` as `content=""`, the RSS alternate link's `title=""`, and
  JSON-LD carrying `"author": {"@type": "Organization", "name": ""}` and the same
  for `publisher`. That last one is invalid structured data, so an untitled site
  was shipping broken markup on every page.

The four were fixed one at a time, which missed the five; every read of
`site.Title` now goes through `_partials/site-name.html`, which resolves the name
once — site title, else host, else a translated "Home". Two call sites still read
it directly and should: the brand link and the footer, where the right answer to
"no name" is to print nothing rather than invent one.

- **Breadcrumbs open with "Home"** rather than the site's own name. A titled site
  gained nothing from repeating its title at the top of every article, and an
  untitled one got an unnamed link as its first crumb.
- **The first window kept its shadow when printed.** The print rule named
  `.gd-window`, but the foreground window is styled through
  `.gd-wrap > .gd-window:first-child`, which outranks it. Found by measuring the
  computed style under emulated print media, not by reading the rule.


### Changed — the materials are bottom-lit

Apple's gel is not a conventional bevel. A vertical scan of the white button and
the blue default button shows the same five-part curve: a 1px dark rim at the top,
a thin inner highlight inside it, a body darkening to a minimum around 40–45%, a
rapid climb to the brightest band on the whole object in the last few rows, and no
dark border below at all. Light pools at the base rather than the top, which is
what makes the object read as a translucent volume. The button is now that curve;
a plain and a default button are the same sculpted object with two fills.

- **Traffic lights are 15px** on a 5px gap — Apple's own numbers from the Aqua
  look-and-feel code, corroborated by 12px discs measured inside an 18px drawing
  of a 22px bar. Their highlight moved to the **lower** third, which is where the
  original's is and why its lamps read as wet rather than as shaded.
- **The button is 22px, not 26.** At 26 the 11px label's 24px line box overlapped
  the specular band by 1px, putting white text on the brightest stop — a measured
  2.17:1. The old comment claiming the label "sits on the dark half" was true of
  the centred gradient and false of the bottom-lit one, which is why the geometry
  was measured instead of trusted.
- **The narrow-viewport tab row no longer wraps.** It was written when the bar was
  a full-width segmented control; text-width tabs fit beside the brand down to
  320px, and a wrapped strip broke the current-tab panel, whose missing bottom
  border only reads as an opening when the row sits on the header's rule. Header
  height at 390px went from 81px to 40px.

### Documented

- **Where to put images.** A picture in a page bundle or `assets/` is measurable,
  so the render hook emits `width`/`height` and the browser reserves the space. A
  picture in `static/` is not, so the text below it jumps when the image lands.
  Measured on a page with eight images: layout shift 0.3555 from `static/`, 0
  from `assets/`.

### Verified

- **Accessibility.** axe-core (WCAG 2.1 AA + best practice) across all built
  pages: zero violations on every real page. The eight that still report are
  Hugo's own `page/1/` redirect stubs — 257 bytes of meta refresh with no theme
  markup, where a missing `<main>` is Hugo's behaviour, not the theme's.
- **Performance.** Largest contentful paint 40–96ms and three or four requests
  per page. No horizontal overflow at 390px, and the wide table scrolls on a
  phone.
- **Chinese typography**, which had never been rendered: a paragraph measures
  605px and fits **37 Chinese characters per line**, inside the 35–45 a Chinese
  reader expects, at a line-height ratio of 1.63. Full-width punctuation and
  「引号」/《书名号》 render with no half-width gaps. The `68ch` measure lands in the
  right place for CJK by luck rather than design — but it is the right place.

### Changed — a UI pass against Apple's measurements

Three things carried the first impression and all three were wrong, so they were
rebuilt from measured values rather than adjusted by eye.

- **The window is now the width of its column.** It was 860px around a 605px
  column, leaving 171px of dead white inside every window body — a reader who has
  never heard of Aqua still sees a form with a field missing. No HIG regulates
  line length (none of five editions mention measure), so this was a typographic
  decision rather than a copied one: 605 column + 2×20 window inset + 2×10 gutter
  = 665. The window inset also moves from 22px to Apple's 20px, which is where
  the arithmetic had been off by two.
- **The title bar is 22px, on a 4px stripe period, with lamps at 12px on a 20px
  pitch and the title centred in the bar.** It was 28px — 27% taller than Apple's,
  which forced the lamps down to two fifths of its height instead of the near
  three fifths they occupy in the original. Centring needed a three-column grid:
  flex left-aligned the title beside the lamps, and the bar read left-weighted.
- **The tab bar is a tab control again.** It had been neither of Aqua's controls:
  equal-width slices, a floating navy pill inside a rounded track, bold labels, a
  blue seam drawn by `border-left-color` on the same blue fill. That is a third
  object Aqua never had, and because it was the only large saturated area on the
  page it set the whole first impression. Now: text-width tabs, 13px regular
  labels, and the current tab is a raised panel that opens into the page below —
  three sides of border, no bottom border, reaching one pixel past the header's
  rule. The shape carries the signal because colour cannot: measured, primary and
  secondary ink differ by only 1.85:1 against each other.
- **Unfocused traffic lights are neutral grey with no hue.** They used
  `saturate(.45)`, which kept a tint of each lamp's own colour — so every window
  showed a state Aqua did not have: not lit, but still coloured, which reads as
  "disabled" rather than as "this window is not active". Apple's unfocused lamps
  were three lamps the same grey.
