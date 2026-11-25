---
title: "Three Alerts, No Fourth"
description: "Note, caution and stop: the three levels this theme borrowed from Aqua, the icons that carry them, and the seven-column table that is the real test of a reading column."
date: 2026-11-02
tags: ["craft"]
---

A callout is the easiest place in a stylesheet to lose your nerve. One level for good news, one for bad, one for a tip, one for a warning, one for a deprecation — and a year later the article looks like a status dashboard with paragraphs between the colours.

This theme has three, because the interface it borrows from had three. A note teaches, a caution warns, a stop says the next click is expensive. Three jobs, and no fourth job to name.

## A note

{{< alert level="note" >}}
The levels are jobs, not severities. A "tip" is a note with a friendlier author, and a "danger" is a stop with worse manners — adding either would make the palette mean nothing, which is the failure mode this whole theme is arranged against.
{{< /alert >}}

Because the level is a job, the icon is not decoration. Each one is drawn by the stylesheet, at sixteen pixels, out of a bar and a dot: a circle with an `i` for a note, a triangle with a `!` for a caution, an octagon with a crossbar for a stop. There is no image file and no request, so an alert cannot arrive as a coloured box with a broken picture in it.

## A caution, with a headline of its own

{{< alert level="caution" title="Read the order before you read the code" >}}
The body is Markdown, rendered as block content, so the blocks under a callout are the same blocks as everywhere else in the article:

- a list inside an alert is a list, with the same 26px indent and the same tertiary markers,
- a fenced code block inside an alert is highlighted like any other, because it is rendered by the same Goldmark that renders the rest of the page,
- and a heading inside an alert would be a heading in the document outline, which is a decision the author should make on purpose rather than by accident.

```css
.gd-alert {
  border-inline-start: 3px solid var(--gd-border-strong);
  padding: 13px 16px 13px 23px;
}
```

If any of those three arrived as escaped text, the shortcode would have been asking for inline rendering — which is why it does not.
{{< /alert >}}

The rule on the left is the same three pixels of ink a quotation uses, indented by the same 23, so an alert and a quote sit one body line inside the column together instead of each inventing an indent. Neither is filled. A tinted box here would be a third surface inside a window that already has glass and a code well, and the level is said twice already: once by the icon, once by the word.

## A stop

{{< alert level="stop" >}}
Stop is the only level that is allowed to be loud, and it is still one word and one mark. If a paragraph needs a red octagon to be read, the paragraph is the problem.
{{< /alert >}}

## The level nobody wrote

{{< alert level="typo" >}}
This one was written as `level="typo"`. It renders as a note, on purpose: an unknown level is a typo, and a typo should cost the author a wrong-looking callout rather than a failed build — or worse, a fourth colour that no stylesheet knows about.
{{< /alert >}}

The fallback is silent. A theme that warns on a misspelled level is a theme that turns an author's typo into a build failure on any site that builds with warnings as errors, and it is not the theme's business to police which words an author knows.

## A table that does not fit

Seven columns do not fit in 68 characters, and they never will. Squashing them until every cell is three lines tall is not the same thing as fitting.

| Level | Mark | Shape | Colour comes from | Turns slate in Graphite | Announced as | Cost when misused |
| ----- | ---- | ----- | ----------------- | ----------------------- | ------------ | ----------------- |
| note | bar and dot, `i` | circle | the accent tokens | yes, with everything else accent | "Note, region" | a tip in disguise |
| caution | bar and dot, `!` | triangle | the amber lamp | no — the lamp stays amber | "Caution, region" | a warning nobody finishes |
| stop | one crossbar | octagon | the red lamp | no — the lamp stays red | "Stop, region" | tears on the right edge |

The table scrolls sideways inside its own box rather than widening the column, so the prose keeps one right edge even when a row cannot keep its promise.[^scroll]

[^scroll]: Which is the honest answer under this theme's constraints: a scroll container is a wrapper element, Hugo has no render hook for tables, and there is no JavaScript here to add one. So the columns hold a minimum width and the block scrolls instead of pretending the table is narrower than it is.
