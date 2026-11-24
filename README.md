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
| `listTitle` | string | Title of the home list window. Defaults to `Writing`. |
| `listSummaries` | bool | Adds `.Summary` as a second line under each row title. Off by default: a list should be scannable. |
| `toc` | bool | Set `false` to suppress the table of contents on articles that have more than one heading. |
| `copyright` | string | Footer line. Defaults to `© <year> <site title>`. |
| `ctas` | array | Buttons on the home page. Each entry takes `label`, `href`, and optionally `variant` (`primary`/`secondary`) and `external`. |

`menu.main` renders as the segmented tab bar in the header. `menu.footer` renders as
a link group in the footer.

## Content

```
content/
  _index.md          # home page intro, optional
  posts/
    _index.md        # section intro, optional; renders above the rows
    hello.md
```

Front matter uses Hugo's own fields: `title`, `date`, `description`, `tags`. No
theme-specific fields are required.

## Re-theming

Every colour, size and type step is a custom property in
`assets/css/tokens.css`. To change the accent without forking the theme, copy that
file into your site's `assets/css/` and edit it. Hugo prefers the site's copy, and
you keep getting updates to everything else.

Templates override the same way: a file at `layouts/_partials/window-open.html` in
your site wins over the theme's, which is how you change structure without losing
upstream fixes.

## What it deliberately does not do

- **No pinstriped background.** This is the one place the theme argues with its own
  subject. Stripes are the detail everyone remembers, and almost every retro-Aqua
  theme puts them behind the page. Apple's own guidance for the era was that
  "lists and scrolling areas of text in Mac OS X have a white background", and
  that a striped text area is not the appearance. The stripes lived on title bars,
  toolbars, menus and dialogs. So the surface here is a flat ground, the title bars
  are glass, and no text is ever set on a texture. The identity is carried by
  proportion and material instead: 1px frames, 4px radii, gumdrop lights, gel
  buttons, a segmented control.

- **No JavaScript.** Not for menus, not for search, not for anything. If a feature
  needs script, it does not belong in this theme.
- **No dark mode.** Aqua had one appearance, and it was light. Inventing a dark
  variant would mean designing a second language rather than porting one. If you
  need dark mode, this is the wrong theme.
- **No webfonts.** Three system stacks: chrome, prose, mono, each with a CJK
  fallback that keeps Latin glyphs ahead of CJK glyphs so neither text falls into
  the other's metrics.
- **No analytics, no comment widgets, no cookie banner.** Add your own; the theme
  will not get in the way.

## Accessibility

Contrast ratios on the token pairs are measured, not estimated. The gel button's
gloss is clipped to the top 45% so the 11px label always sits on the dark half of
the gradient. Decorative traffic lights are `aria-hidden` and cannot be mistaken
for controls; the one place they become a real button is the collapsible
disclosure. Every window carries an `aria-labelledby` pointing at its own title.
The skip link is the first tab stop.

## License

MIT. See [LICENSE](LICENSE).
