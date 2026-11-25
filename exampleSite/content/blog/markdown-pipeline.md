---
title: "The Markdown Pipeline"
description: "Four render hooks, and the three things that go wrong in a blog post when nobody writes them."
date: 2026-10-01
tags: ["craft"]
---

A blog theme is mostly decisions an author never sees and a reader never thanks anyone for. Images that arrive without dimensions make the paragraph jump while someone is reading it. Links that leave the site leave it silently. A long article with no fragment ids is a long article nobody can quote precisely.

None of that is a feature. It is what "the page works" means, and it lives in four small templates.

## A picture with words under it

Writing a title on a Markdown image is how an author asks for a caption. This one has a title, so it arrives as a figure with a real figcaption under it:

![A portrait of the author, rendered at five hundred and twelve pixels](/avatar-512.png "The portrait is decoration here, not documentation — but the caption is the point.")

The alt text stays in the `alt` attribute where it belongs, and the title becomes visible words instead of a tooltip that only a mouse can find.

A picture in the middle of a sentence is a different thing, and it stays one. This image ![a tiny portrait](/avatar-256.png "Inline, so the title remains a tooltip") sits inside this line, so there is no room for a caption under it and a figure would split the paragraph in three. The hook asks Hugo whether the image owns its own line and takes the answer: block gets a figure, inline gets an image with a title attribute.

## A link that leaves the page

The [Hugo documentation](https://gohugo.io/) is somewhere else, so it opens in a new tab and says so twice: once with an arrow, once in words a screen reader can hear. An [internal link](/blog/typography-measured/) gets nothing, because nothing is what it needs — the reader is staying.

Anchors behave the same way. The heading above and the section you are reading now both carry an id, and the hash beside them only appears when you hover the heading or tab onto the link itself.

### What the arrow is for

Colour alone cannot carry a distinction. It disappears on a black-and-white printout, it can be overridden by forced-colours mode, and roughly one reader in twelve cannot separate this blue from this grey. A glyph survives all three.

## A shortcode for what Markdown cannot say

Hugo's built-in figure emits no class of its own, which means a theme cannot style it without reaching for element selectors and hoping. This one carries a class, a caption, a link to the full-size copy, and the dimensions that keep the page from moving:

{{< figure src="/avatar-256.png" alt="The same portrait, at two hundred and fifty-six pixels" caption="Passed through the theme's own figure shortcode, with a link to the larger file." class="demo-figure" width="256" height="256" link="/avatar-512.png" >}}

Three blocks, one paragraph of explanation each, and the article holds its shape at any window width. That is the whole feature.
