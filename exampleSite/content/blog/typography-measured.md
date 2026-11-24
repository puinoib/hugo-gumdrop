---
title: "Typography, Measured"
description: "A sample of every element the prose stylesheet has to answer for: headings, lists, quotes, tables, and code."
date: 2026-02-04
tags: ["design", "type"]
---

The theme ships a seven-step type scale and nothing else. Chrome owns the large steps — display, title, ui, meta, micro. Prose owns the body and the third-level heading. This post exists so every one of those steps has something to render.

## Text styles

Body text is set at 16px over a 26px line. **Bold** carries emphasis without colour, *italic* carries titles and borrowed phrases, and `inline code` sits in a sunken well so it never looks like emphasis by accident.

Links are the one place colour appears in prose. A [link to the blog index](/blog/) is set at body size and uses the darker accent branch that carries text; the brighter branch is reserved for display sizes where contrast allows it.

## Lists

An unordered list is for things that do not have an order:

- pinstripe ground
- glass title bar
- gumdrop lights
- gel buttons

An ordered list is for things that do:

1. Decide what the page is for.
2. Write the paragraph.
3. Delete the paragraph that was only there to introduce the next one.

## A table

| Element | Source of truth | Literal colour allowed |
| ------- | --------------- | ---------------------- |
| Surface | `tokens.css` | no |
| Text | `tokens.css` | no |
| Border | `tokens.css` | no |

## A code block

Wrapped, never scrolled sideways:

```css
:root {
  --gd-radius: 4px;
  --gd-measure: 68ch;
}
```

## Quoting a source

> The measure is the page's real opinion about how long a line should be. Sixty-eight characters is a sentence you can finish without moving your head.

That is the whole stylesheet's job: say it once, in the right size, and get out of the way.
