---
title: "One Window at a Time, Part Three: The Silence"
description: "The last decision in these three parts: what the theme declines to say, and why the declining is the design."
date: 2026-07-20
series: ["A Series Title"]
tags: ["craft"]
---

A theme is mostly a list of things it will not do, and this one has been unusually explicit about its own. No search, because search means JavaScript. No dark mode, because Aqua had one appearance and inventing a second would be designing a language rather than porting one.

Those are the loud refusals. The quiet ones are the interesting ones.

## Nothing that repeats a fact

The date appears once in an article. Tags appear once. A count appears on the window that is actually a list. This is not minimalism for its own sake — it is a rule with a test: when you add something, you have to find the thing it replaces.

Most of what looks like clutter in a blog theme is a fact with two homes. A publication date in the title bar and again in a byline. A tag in a list row and again under the post. Each copy is defensible alone; together they tell the reader that the page does not know what it is saying.

## Nothing that promises a click

A link to where the reader already is has a hover state and goes nowhere. That is the smallest possible lie an interface can tell, and it is everywhere. The current page is a span, the current navigation tab is marked `aria-current`, and neither one lifts when the pointer crosses it.

The same rule reaches the other direction: a non-link gets no hover state either. A row that is not pressable must not paint the selection colour, or the reader learns to distrust the colour.

## Nothing that needs to be opened

The theme ships no menu that folds, no accordion that hides an essay's section headings, no progressive disclosure on anything a reader came for. The one exception is deliberate and small: window lights that become a real disclosure control, declared as a `<summary>` so the browser reports its own state.

Everything else is already on the page, in the order a person reads it. That is the silence these three parts were really about: the theme's job is to have finished speaking before the reader arrives.
