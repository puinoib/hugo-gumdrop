# Aqua design system — decisions

Synthesised from docs/research/aqua-typography.md and docs/research/aqua-gap-audit.md.
Every number here is either cited from an Apple document or measured off a 1:1
screenshot of Mac OS X 10.1/10.3. Where neither exists, it says so.

## The two grounds

Apple's written HIGs never use the word "pinstripe" — it survives only in the
WWDC 2001 transcript. The rule there is a duality of grounds, and it is semantic
rather than decorative:

- **Chrome** — dialogs, palettes, toolbars, title bars — is pinstriped. A control
  label may sit on it, because a label is one short line anchored to a widget the
  eye is already looking at.
- **Content** — lists, tables, text views, document bodies — is opaque white.
  Anything the reader treats as data must sit on that white.

The error Apple was flagging was a *list* drawn on stripes: pinstripes run
horizontally at the same cadence as rows, so they fight the row rhythm and the
selection band.

**Decision.** This theme already had that split right. It is now stated as the
rule it is, rather than as "no text on textures".

## Measurements adopted

| Thing | Apple | Source | Adopted |
|---|---|---|---|
| Title bar height | 22px | 1:1 screenshot, 10.1/10.3 | 22px |
| Traffic light diameter | 13px | 1:1 screenshot | 12px (see note) |
| Traffic light pitch | 22px | 1:1 screenshot | 20px |
| Title bar left inset | ~20px | 1:1 screenshot | 20px |
| Pinstripe period | 4px | 1:1 screenshot | 4px |
| Spacing ladder | 8/12/16/20/24 | HIG 2000 pp. 27–28 | adopted as tokens |
| Window body inset | 20px (2002) | HIG 2004 | 20px |
| System control type | 13px / 16px line | HIG, corroborated by Lucida Grande metrics | 13px / 18px |

Note on the lamps: 13px at DPR 1 is right, but this theme draws at DPR 2 and a
12px lamp with a 1px rim reads at the same optical weight as Apple's 13px
without needing a hairline. Taking 12px is a deliberate 1px departure, recorded
because a later reader will otherwise "fix" it.

## Deliberate departures

1. **The window is the width of its column.** No HIG regulates line length —
   measured: zero of five editions mention measure. So the column width is a
   typographic decision, not a fidelity one, and the dead white on the right of
   an 820px window holding a 605px column was reading as a broken form. Container
   becomes column + 2 × body inset.

2. **The tab bar is a tab control, not a segmented control.** Aqua had both, and
   they are different objects: a tab control is text-width tabs continuous with
   the pane below and marks the current tab with a 6px accent bar; a segmented
   control is one grooved material with a seated selection. The theme had fused
   them into equal-width slices with a floating navy pill, which is a third thing
   that Aqua never had. These are places, not values — so: tab control.

3. **Lamps stay off unless they do something.** Apple's inactive lamps are
   neutral grey with no hue. `saturate(.45)` leaves them tinted, so every window
   showed a state Aqua did not have.

## Not adopted

- **14pt window titles.** Sources disagree (WWDC says 14pt, HIG says 13pt) and it
  is unresolved. The theme keeps its own display step.
- **Alternating row stripes in lists.** Not in any retrieved HIG, and it would
  fight the pinstripe rule.
