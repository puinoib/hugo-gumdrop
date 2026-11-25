---
title: "One Window at a Time, Part Two: The Row"
description: "A list is a window full of rows, and a row is one link — the constraint that decides more of this theme than the window does."
date: 2026-07-13
lastmod: 2026-09-02
series: ["A Series Title"]
tags: ["design", "craft"]
# A byline and a face, written the way a site with more than one writer would
# write them. Same post, same series, no template change: post-meta.html reads
# the table and links the name because a homepage is there.
author:
  name: "Puinoib"
  homepage: "https://piib.io/"
  avatar: "avatar-256.png"
---

If the window is the theme's loudest idea, the row is its quietest and its most load-bearing. A list is a window whose body is nothing but rows. One row is one link, and one row is one link *entirely* — the whole rectangle is the target, so there is no title to hit and no date to miss.

That single sentence settles a surprising number of arguments.

## Why the whole row

Because a list is scanned, not read. The eye arrives at a row already knowing roughly what it wants: a date it half remembers, a word from the title, a shape. A row where only the title is clickable punishes the reader who found the date first, and the punishment is a missed click and a small loss of trust.

The cost is that a row cannot contain a second link. A tag inside a row would be a link inside a link, which is invalid markup and a worse experience than the invalid markup. So the prose carries its tags and a list row does not.

## Why the row is a grid

Three cells, always the same order: a leading label, a flexible middle, a trailing caption. In a post row that is the date, the title, and the reading time. In a pager it is the word "Older", the post's title, and nothing.

The order never changes because the eye learns it once. The third cell holds whatever the list needs to say about itself — minutes here, a count there — and because it never moves, a reader stops having to look at it.
