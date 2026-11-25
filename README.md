# Gumdrop

A Hugo blog theme built in the early-2000s Mac OS X Aqua idiom. Pinstripes on the
ground, grey glass title bars, gel buttons, gumdrop traffic lights. Rebuilt from
scratch in CSS with no JavaScript and no webfonts.

The rule the whole theme is organised around: **one window per article, one window
per list.** An article is a single window. Its title lives in the title bar and its
body is the prose. A list is a single window full of rows. Nothing is a window
inside a window, so the page never reads as a desktop full of clutter.

Gumdrop is a tribute to that interface and is not affiliated with, endorsed by, or
sponsored by Apple Inc. "Aqua" and "Mac OS X" are named only to describe the visual
style this theme draws on. Every material here is original CSS written for this
project.

## Requirements

- Hugo **0.158.0** or later. Extended is not required; nothing here needs SCSS or
  image processing.
- No Node, no build step on your side. Hugo concatenates and fingerprints the three
  stylesheets itself.

## Install

As a Hugo Module, which gives you versioned updates:

```bash
hugo mod init github.com/you/your-site
hugo mod get github.com/puinoib/hugo-gumdrop
```

```toml
# hugo.toml
[module]
  [[module.imports]]
    path = "github.com/puinoib/hugo-gumdrop"
```

Or as a plain theme, for submodule users:

```bash
git submodule add https://github.com/puinoib/hugo-gumdrop themes/gumdrop
echo 'theme = "gumdrop"' >> hugo.toml
```

## Configure

```toml
baseURL = "https://example.com/"
title = "Your Name"
theme = "gumdrop"

[taxonomies]
  tag = "tags"

[pagination]
  pagerSize = 10

# Optional. Home lists the sections named here, and falls back to Hugo's own
# "heaviest section" guess. Set it when the site has more than one section so a
# manual and a blog do not braid into one stream.
[params]
  mainSections = ["posts"]
  description = "One line about the site. Used for meta and Open Graph."
  homeIntro = "A paragraph on the home page. Markdown is allowed."
  listTitle = "Writing"
  listSummaries = false
  toc = true
  copyright = "© 2026 Your Name"

[[params.ctas]]
  label = "Read the docs"
  href = "/docs/"
  variant = "primary"

[[menu.main]]
  name = "Posts"
  url = "/posts/"
  weight = 10

[[menu.main]]
  name = "About"
  url = "/about/"
  weight = 20
```

### Parameters

| Key | Type | Effect |
| --- | --- | --- |
| `mainSections` | array | Which sections the home page lists. Falls back to Hugo's heaviest-section guess. Set it when the site has more than one section. |
| `description` | string | Site blurb. Meta description and Open Graph fallback, and the lede on the home page. |
| `homeIntro` | markdown | Intro prose at the top of the home page. Rendered as block content. |
| `listTitle` | string | Title of the home list window. Falls back to a translated "Writing" (`i18n` key `writing`), never to a bare English word. |
| `listSummaries` | bool | Adds `.Summary` as a second line under each row title. Off by default: a list should be scannable. |
| `toc` | bool | Set `false` to suppress the table of contents on articles that have more than one heading. |
| `copyright` | string | Footer line. Defaults to `© <year> <site title>`. |
| `ctas` | array | Buttons on the home page. Each entry takes `label`, `href`, and optionally `variant` (`primary`/`secondary`) and `external`. |
| `appearance` | string | `aqua` (default) or `graphite`. See [Graphite](#graphite). |
| `defaultOgImage` | string | Site-wide share card, used when a page has no cover of its own. Put the file in `assets/` and it is cropped to 1200×630; in `static/` it is published as-is. |
| `themeColor` | string | `<meta name="theme-color">`. Defaults to the page ground. |

`menu.main` renders as the segmented tab bar in the header. `menu.footer` renders as
a link group in the footer.

### Graphite

Aqua shipped a second appearance called Graphite: the same interface with its blue
accents desaturated to slate. This is that, and it is a setting rather than a
toggle, because a blog does not belong to whoever is reading it.

```toml
[params]
  appearance = "graphite"
```

The ground stays light. Graphite changes the accent group only — the window
materials, the traffic lights and the paper are the same in both. Contrast was
measured in both appearances, not estimated; the ratios are in the comments in
`tokens.css`. It is not dark mode, and there is no dark mode; see below.

### The archive

A theme cannot mint a URL, so the archive only exists once a page asks for it.
Create one file:

```
---
title: Archive
layout: archive
---
```

That page lists every dated post, one window per year, newest first. It is the
answer to search: no index to build, no JavaScript, and it is how a person
actually finds the thing they half remember.

### Required site config

Two settings, and both are required. Hugo does not merge `[markup]` from a theme's
config — that was tested, not assumed: a theme can declare these and nothing reads
them. So your site has to say them, and the theme cannot do it for you.

```toml
[markup]
  [markup.highlight]
    noClasses = false

[markup.goldmark.parser]
  wrapStandAloneImageWithinParagraph = false
```

**`noClasses = false` keeps your code blocks out of the dark.** Hugo's default is
to inline Chroma's palette as `style` attributes on every token, which no
stylesheet can override — and the palette it inlines is Monokai, a dark theme. A
site that skips this gets a black rectangle sitting in a light window, with the
theme's own `chroma.css` unable to touch it. This is the single most visible thing
the theme can get wrong, and it is one line.

**`wrapStandAloneImageWithinParagraph = false` is what gives a picture a caption.**
The theme decides between a `<figure>` and a bare `<img>` by asking Hugo whether
the image owns its own line. With Goldmark's wrapping on, the answer is always no —
the image is inside a paragraph by definition — so every picture degrades to
`<img title="...">` and the caption becomes a tooltip. It also keeps the source
valid, since `<figure>` inside `<p>` is not allowed and the browser silently
reparents it. If your figures have hover text instead of captions, this is why.

`reading.css` still carries a `p:empty` rule, so half-configured sites get a hidden
artifact rather than a visible gap.

## Content

```
content/
  _index.md          # home page intro, optional
  posts/
    _index.md        # section intro, optional; renders above the rows
    hello.md
```

Front matter uses Hugo's own fields: `title`, `date`, `description`, `tags`. No
theme-specific fields are required. A `cover` (a string, or a table with `image`)
and `images` are read for the share card, and nothing is drawn from them on the
page: a list should be scannable, and a cover image in a row would break the one
thing a row is for.

### Markdown

Images, links and headings are rendered by hooks, not by Markdown defaults.

- An image with a title becomes a real `<figure>` with a `<figcaption>`; the title
  is the caption. Without one it is a bare `<img>`. Either way it gets
  `loading="lazy"`, `decoding="async"`, and intrinsic `width`/`height` when the
  file is a page resource, so the prose does not jump while it loads.

  **Put your images where the theme can measure them.** This is the one place the
  theme's quality depends on where a file lives, so it is worth knowing before you
  write the first post. A picture in a page bundle or in `assets/` is a Hugo
  resource: the hook reads its real dimensions and sets `width`/`height`, and the
  browser reserves the right amount of space before the image arrives. A picture
  in `static/` is a file copied verbatim — Hugo cannot open it, so no dimensions
  are emitted and the text below it moves when the image lands. Measured on a page
  with eight images: layout shift **0.3555** from `static/`, **0** from `assets/`.
  That is the difference between "needs improvement" and "good" on any Core Web
  Vitals report, for a decision about which folder a file goes in.

  If a picture has to stay in `static/`, use the `figure` shortcode and pass
  `width` and `height` yourself — an explicit size wins over anything the theme
  would have guessed.
- A link that leaves the site opens in a new tab, is marked with an arrow, and
  says "opens in a new tab" to a screen reader. The arrow is decorative; the
  sentence is not. Internal links are left exactly as Goldmark wrote them.
- Every heading gets an id and a self-link that appears on hover and on keyboard
  focus. It is a real tab stop with an accessible name, not a `#` that a mouse is
  required to find.

`{{</* figure */>}}` is available when Markdown cannot say what you mean — it takes
`src`, `alt`, `caption`, `class`, `link`, `width`, `height`.

### Alerts

```
{{</* alert level="caution" title="Optional" */>}}
Body, as Markdown. Lists and code blocks work.
{{</* /alert */>}}
```

Three levels, and they are Apple's three rather than the web's usual
info/warn/error: `note` teaches, `caution` warns, `stop` says the next click is
expensive. That distinction is the point — the level describes what the reader
should do, not how technically severe the sentence is. `note` is the default, and
an unrecognised level falls back to it silently rather than failing your build,
because you will type `warning` eventually and a theme should not punish that.

`title` is optional and is plain text; it becomes the region's accessible name.
Without one, the visible heading is the translated level name. The body is
rendered as block content, so a fenced code block inside an alert is still
highlighted. Alerts break across pages sensibly when printed.

Tables wider than the reading column scroll horizontally rather than breaking the
column's right edge, and footnotes carry a return link back to where you were.

### Series

A set of posts can say where each one sits. The theme reads Hugo's conventional
`series` front matter, but `series` is **not one of Hugo's default taxonomies** —
so unless your site declares it, `series:` in front matter is silently just an
ordinary parameter and the navigation never appears. Declare it once:

```toml
[taxonomies]
  tag = "tags"
  series = "series"
```

Then:

```
series: ["A Series Title"]
```

Each part gets a window beside the article: "Part 2 of 4", the other parts, and
the current one as a chip that is not a link. Order is Hugo's own — if any part
sets `series_weight` the term's ordering is used as-is, otherwise the parts are
newest-first by date, which for a series means earliest-first numbering. Parts
that set no series show no window at all.

An existing article says when it was last meaningfully changed. "Meaningfully" is
seven days: inside a week, edits are still the writing happening, and a theme that
announces every fixed comma teaches readers to skip the line. The date appears
only when `lastmod` is more than a week past `date`.

### Authors

`author` in front matter takes a name, or a table with `name`, `homepage` and
`avatar`. It falls back to the site's `author` param, and to nothing. Nothing is
the right default: on a personal blog the author is the site, and its name is
already in the title bar, the header and the footer.

An avatar must be a local file. A remote URL is refused on purpose — an avatar
appears on every article, and pointing one at another host would add a third-party
request to every page of a theme that otherwise loads nothing it did not write.

### Languages

The chrome is fully translated: strings live in `i18n/`, never in templates.
English, Simplified Chinese and Japanese ship with the theme. A multilingual site
also gets a language switcher in the header and `hreflang` alternates in the head,
and a single-language site gets neither, without configuration.

## Re-theming

Every colour, size and type step is a custom property in
`assets/css/tokens.css`. To change the accent without forking the theme, copy that
file into your site's `assets/css/` and edit it. Hugo prefers the site's copy, and
you keep getting updates to everything else.

Templates override the same way: a file at `layouts/_partials/window-open.html` in
your site wins over the theme's, which is how you change structure without losing
upstream fixes.

## What it deliberately does not do

- **Pinstripes where Apple put them, and nowhere else.** This is the theme's one
  long-running argument with its own subject, and it is worth stating precisely
  because most retro-Aqua themes get it wrong in both directions. Apple's 2002
  page on Aqua says: "Title bars of windows are no longer platinum gray, but a
  subtle blending of translucent stripes." Those stripes are on the *chrome* —
  title bars, toolbars, menus, dialogs. The same era's guidance is that lists and
  scrolling areas of text are white. So the rule here is neither "stripes
  everywhere" nor "stripes banished": the title bars carry the texture, the
  reading surface stays white, and no sentence is ever set on a pattern. That is
  closer to the original than a striped background would be, and it is the reason
  a paragraph here is as readable as it is.

- **No JavaScript.** Not for menus, not for search, not for anything. If a feature
  needs script, it does not belong in this theme. The honest consequence is that
  there is no search box: the archive is what this theme offers instead, because
  "search" usually means "let me see everything and spot the one I remember".
  If you need a script anyway, `extend_head.html` and `extend_footer.html` are the
  seam — override them in your site and the theme will not get in your way.
- **No dark mode.** Aqua had one appearance, and it was light. Inventing a dark
  variant would mean designing a second language rather than porting one. What
  Aqua did have was Graphite, a second appearance with the accents desaturated
  and the paper unchanged, so that is what this theme has; `appearance = "graphite"`
  is the whole of it. If you need real dark mode, this is the wrong theme.
- **No webfonts.** Three system stacks: chrome, prose, mono, each with a CJK
  fallback that keeps Latin glyphs ahead of CJK glyphs so neither text falls into
  the other's metrics.
- **No analytics, no comment widgets, no cookie banner.** Add your own through the
  extend hooks; the theme will not get in the way, and it will not ship one.
- **No cover images in lists.** A list is for scanning; a thumbnail per row breaks
  the one thing a row is for. A `cover` is still read from front matter for the
  share card, where it belongs.

## Accessibility

Contrast ratios on the token pairs are measured, not estimated, in both
appearances. The gel button's gloss is clipped to the top 45% so the 11px label
always sits on the dark half of the gradient. Decorative traffic lights are
`aria-hidden` and cannot be mistaken for controls; the one place they become a
real button is the collapsible disclosure, which is a `<summary>` so the browser
reports its state rather than a hand-written attribute freezing at the first
value. Every window carries an `aria-labelledby` pointing at its own title. The
skip link is the first tab stop.

Everything that is spoken is translated: breadcrumb, pagination, the current
language, the sentence a new-tab link appends, and the name of a heading's
self-link. A decorative arrow never carries meaning on its own.

## Checking your copy

There is no CI for this theme, and that is deliberate: it runs on Hugo's binary,
so it can be checked with Hugo's binary. One script, no services, no accounts.

```bash
./scripts/check.sh
```

It builds the example site, then builds a site that configured nothing, then a
Graphite one, then one that uses every level of the alert shortcode, and finally
checks that no window is nested inside another. Each of those exists because
something broke once:

- The two required settings above fail silently when dropped, so the script
  checks the demo site still carries them.
- An untitled site is what `hugo new site` gives you, and it used to render an
  empty `<title>`, an empty `<h1>` and a link with no name.
- The minifier strips the quotes from `[data-appearance="graphite"]`, so a check
  written the obvious way passes while the shipped CSS has lost the block.
- An unknown alert level must fall back rather than fail a build, because you
  will type `level="warning"` eventually.

Run it before you tag a release. It takes a few seconds and needs nothing but Hugo.

## License

MIT. See [LICENSE](LICENSE).
