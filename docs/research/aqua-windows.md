# Aqua windows: geometry and anatomy, Mac OS X 10.0–10.4

Scope: window anatomy only — title bar, window controls, frame, body, toolbars, layout rules, scroll bars.
Nothing on menus, the Dock, or controls that do not live in window chrome.

## Sources: what I actually got

Retrieved in full or substantial part: **Adopting the Aqua Interface**, Apple, 8 Sep 2000 (Public Beta), 46 pp,
`interface.free.fr/Archives/AdoptingAquaInterface.pdf`. **Aqua Human Interface Guidelines**, June 2002 (to
10.2), 308 pp, `dn721903.ca.archive.org/0/items/apple-hig/ MacOSX_HIG_2002_06_01.pdf` — all 308 pages via
`pdftotext -layout`, pp. 71 and 85 also rendered as images. **Apple HIG Windows chapter**, developer.apple.com,
updated 2004-05-27, via web.archive snapshot `20040624114115`, with its artwork: `standardwindowparts.gif`
(431×310), `windctrls.gif` (326×434), `clsndtndirty.gif` (219×61), all measured pixel by pixel. **Apple, "Mac OS
X — Technologies — Aqua"**, archive.org snapshots of `apple.com/macosx/technologies/aqua.html` (2002-01-24,
2002-10-20), plus the 2001 callout JPEG `aquawindowcallouts09252001.jpg` (290×187), measured. **Apple HIG, 31
Aug 2004**, full text via `github.com/johnzfitch/human-interface-markdown`. **OpenJDK `com.apple.laf`**, Apple's
own Aqua look-and-feel: `AquaInternalFrameBorderMetrics.java`, `AquaInternalFrameBorder.java`. **Siracusa, "Mac
OS X DP3: Trial by Water"** (Ars Technica, Feb 2000),
`archive.arstechnica.com/reviews/1q00/macos-x-dp3/macos-x-dp3-5.html`. **Borkware, "Quickies for NSWindow"**, a
developer's measured title bar height.

Failed, named so you do not assume otherwise: `leopard-adc.pepas.com`'s HIG HTML mirror, whose chapter URL
returned page chrome and CSS with no document body; `nonstrict.eu/wwdcindex` WWDC 2000/2001 sessions, not
retrieved at all, so **no claim below rests on them**; and `arstechnica.com/features/2001/04/macosx/`, which
404s — the 10.0 review survives only as an `archive.arstechnica.com` page index, so I used the DP3 review, where
the useful passage was.

### How to read the numbers

Three classes of evidence, not equally strong. **Apple said it in a HIG** — rare for window geometry, since
Apple almost never published title bar or button dimensions. **Apple's code** — the OpenJDK `com.apple.laf`
constants are what the system actually laid out with, but they are Java-side metrics with 2011-era values and
"legacy" variants, not a HIG promise. **Measured from Apple's artwork** — always with method, because the art is
not 1:1: the 2004 figure's title bar measures 18 px against the 22 px in Apple's code, so it runs at ≈0.82
scale. I therefore give scale-free *ratios* to the title bar and convert using 22 px. Anything I could not pin
down is marked UNKNOWN.

## Title bar

**Height: 22 px** for standard document and application windows. Independent sources agree: Apple's code sets
`titleBarHeight = 22` (`AquaInternalFrameBorderMetrics.java`), and Borkware's developer note says "In the
Classic days it was 16 pixels. In Aqua-land, it's currently 22 pixels." The Classic comparison is the useful
part — Aqua's bar is 6 px taller than Platinum's, which is much of why Aqua windows feel roomier.

**Utility windows: 16 px** (`utilityMetrics.titleBarHeight = 16`), and the 2002 HIG supplies the degenerate case
independently: "An untitled utility window should nonetheless have an 11-pixel title-bar region for dragging the
window" (p. 92). So 11 px untitled palette, 16 px titled utility, 22 px document.

**Brushed metal ("textured")** is less a title bar variant than its absence. 2002 HIG, p. 73: "The textured
window has four rounded corners and a beveled edge surrounding the entire window. The beveled edge requires that
elements such as lists and other view-type controls be inset at least 10 pixels. Users can move textured windows
by dragging anywhere on the textured surface (not just the title bar)." The 10 px inset is the one usable
number; the bevel width is UNKNOWN.

**Contents.** The 2002 HIG's Figure 5-1 caption enumerates: title bar, close / minimize / zoom buttons, proxy
icon, scroller, resize control, scroll bar. The toolbar control joins that row later — the 2004 HIG requires "a
control in the window's title bar for showing and hiding the toolbar" and shows it as a small pill at the right
end (Figure 8-8). The proxy icon appears only after a first save and dims when there are unsaved changes (2002
HIG, p. 72).

**Where the title text sits.** Aqua centres it; every figure I measured puts the title near the middle of the
bar (in the 2004 figure, "Title" sits at x≈160 in a bar running x≈10–346). No HIG sentence says "centre the
title", so treat that as observed, not specified. What *is* specified, by code, is the clearance the title must
leave: `fThisLeftSideTotal = leftSidePadding + buttonWidth * 3 + buttonPadding * 2 + sAfterButtonPad`, with
`sAfterButtonPad = 11`. At 15/5/7 that is 7 + 55 + 11 = **73 px reserved on the left** — so a centred title gets
22 px more room per side than a naive centre, which is why Aqua titles could be long without hitting the
buttons.

**Background treatment changed twice.** Apple's 2001 Aqua page: "Title bars of windows are no longer platinum
gray, but a subtle blending of translucent stripes. Instead of a border around a window, a drop shadow adds
depth to your perception." The stripes are measurable — sampling the 2001 callout art inside the bar gives a
regular oscillation of 4–8 RGB levels at about a 4 px period at 1× (measured ≈7 px at the image's ≈1.9× scale;
JPEG artefacts make this one of the softer numbers here). By the 10.3 figure the stripes are gone: sampling
`standardwindowparts.gif` at x=200 top to bottom gives 220 (darker top hairline), then 241, 233, 229, 228, 226,
225, 223, 222, 218, 216, 213, 212, 209, 207, 203, then 170 (dark separator hairline). That is roughly `#F1F1F1`
→ `#CBCBCB`, bounded by a `#DCDCDC`-ish top line and an `#AAAAAA` bottom line. Era matters for a CSS build:
pinstripes for 10.0/10.1, gradient from 10.2.

**Translucency** is more than decoration. Siracusa, on DP3: "the title bars of inactive windows are not the
faded blue that they appear to be in Apple's screenshots … They're actually semi-transparent. It just so happens
that the default desktop background is blue, so the title bars all appear faded blue in Apple's screen shots."
And it compounds — "the transparency is layered rather than a simply a function of the desktop background", so a
middle window is more opaque than the bottom one. An opaque grey bar is therefore wrong in an interesting way:
Aqua chrome picks up the desktop colour behind it, which is why era screenshots look blue-tinted.

## Window controls (the three "traffic lights")

**Diameter 15 × 15 px** standard — `buttonWidth = 15; buttonHeight = 15`. Utility windows are 12 × 12 (13 × 13
legacy). Cross-checked against art: the 2004 figure's discs measure 12 px in an 18 px bar, and 12/18 × 22 =
14.7, i.e. 15 px. The 2001 callout, normalised against its own 41 px bar, gives ≈13 px — within a pixel or two
of the same answer.

**Spacing.** Code gives `leftSidePadding = 7` and `buttonPadding = 5` (legacy: 8 and 6), laid out with `x +=
buttonPadding + buttonWidth`. Left edges land at 7, 27, 47 px; centres at **14.5, 34.5, 54.5** —
centre-to-centre **20 px**, edge gap **5 px**. The art agrees on pitch: centres in the 2004 figure are 17 px
apart in an 18 px bar, and 17/18 × 22 = 20.8. With legacy constants the pitch is 21 px. Either is defensible; 20
px is the more commonly reproduced.

**Against the left edge** that is 7 px to the first button's edge (8 px legacy). Against the title bar's
vertical centre the row is essentially centred: (22 − 15) / 2 = **3.5 px above and below**. Apple's code nudges
it — legacy metrics carry `downShift = 1`, and `isInsideYButtonArea` puts the hit box 1 px above the drawn
position. Centre the row, add 1 px if it looks high.

**Colours.** Apple published no hex values. Measured from `standardwindowparts.gif` (a 216-colour GIF, so these
are quantised approximations of a gradient), sampling each disc's centre row:

| | dark rim | saturated ring | lighter mid | brightest band |
|---|---|---|---|---|
| close (red) | `rgb(113,48,44)` | `rgb(163,44,44)` | `rgb(192,70,64)` | `rgb(238,159,150)` |
| minimize (orange) | `rgb(156,83,48)` | `rgb(227,156,45)` | `rgb(239,199,86)` | `rgb(242,235,124)` |
| zoom (green) | `rgb(47,87,39)` | `rgb(106,165,48)` | `rgb(136,190,68)` | `rgb(164,211,94)` |

**Gloss construction — the part most recreations get backwards.** A vertical sample down the red button runs:
`rgb(85,81,81)` dark top rim → `rgb(192,70,64)` saturated → `rgb(216,102,94)` → `rgb(238,129,121)` →
`rgb(238,159,150)` for three rows → `rgb(154,98,93)` dark bottom rim. The bright washed-out band is in the
**lower** third, not the top. Each light is therefore a 1 px dark outline, a saturated upper half, a bright
specular band low in the orb, and a dark bottom rim. That inverted highlight is what reads as wet gel rather
than a shaded sphere, and it is why a plain top-down gradient looks wrong.

**Inactive state.** Apple's 2001 callout puts an inactive window behind an active one: the active lights are
saturated orbs, the inactive ones are **empty outlined rings** — a faint grey ring, no fill, no colour. The 2002
HIG generalises at p. 81: "The active window is frontmost and is visually distinct from the other windows
onscreen. The controls in active windows have color; controls in inactive windows do not." Note the wording —
colour is removed, the buttons are not flattened to grey discs. For click-through items it goes further: such an
item "should have its text or glyph … in 100-percent black; if the item usually has color (such as a radio
button), it should be colorless in its click-through state" (p. 82). With Siracusa's translucent inactive bars,
model the inactive window as *desaturated and see-through*, not as a dimmed copy. One extra state: "When a
document has unsaved changes, the close button should display a dot" (p. 72), via `SetWindowModified` or
`setDocumentEdited:`; `clsndtndirty.gif` shows it as a small dark mark centred in the red orb.

## Window frame

**Border.** There is effectively none. Sampling a 10.3-era window's left edge (`standardwindowparts.gif`,
y=200): page white, a shadow ramp 251→178 over ~9 px, one darker pixel `rgb(164,163,164)` at the edge, one
lighter `rgb(231,231,231)`, then pure white content. The "frame" is a 1 px mid-grey line plus a shadow — exactly
Apple's claim that "instead of a border around a window, a drop shadow adds depth to your perception."

**Corner radius.** The printed arc runs ~13 px horizontally and vertically, but the outer pixels are shadow, not
window, so the window's own radius is smaller: order 10 px, roughly 8–12 px once the 0.82 scale is accounted
for. **UNKNOWN** precisely — Apple published no radius and the art is too small and too shadow-contaminated. If
you need a number, 10 px at the top corners is defensible but it is my estimate, not a citation.

**Drop shadow and depth.** Apple states behaviour, not parameters: the shadow "grows larger for the window in
the foreground, adding a visual cue to how many windows you have open." Siracusa confirms from shipping DP3:
"the active window (which has a larger shadow than inactive windows, appearing to float 'higher' above the
desktop)." The asymmetry is measurable and matters for CSS: in the 10.3 figure the left shadow starts at
`rgb(178,178,178)` and fades over ~9 px, whereas directly below the window the first pixel out is
`rgb(85,85,85)` fading over 17 px or more (the figure crops). So the shadow is dark, tight and **offset
downward** — not a symmetric halo. Exact colour, blur and offset per window depth are **UNKNOWN**.

## Window body versus chrome

Aqua separates *chrome* (title bar, toolbar) from *content*, and content is white. In the 10.3 figure the whole
content region samples `rgb(255,255,255)` uniformly, from just below the title bar's `rgb(170,170,170)`
separator to the bottom edge, while the bar above is the grey gradient described earlier. That two-zone split —
grey chrome, white content, one hairline between — is the load-bearing structure of an Aqua window and the first
thing to get right.

Pinstripes are the exception that gets over-applied. They appeared in the **title bar** (and in brushed-metal
and Finder-style chrome), not as a general page background, and by 10.2 the title bar was a plain gradient. The
2002 HIG never says where pinstripes appear; the guidance is entirely in the art. So pinstripe the bar for
10.0/10.1, gradient from 10.2, white content always.

## Toolbars

The HIGs are consistent about behaviour and silent about metrics. The toolbar has its own show/hide control in
the title bar (2004 HIG, Figure 8-8); items must also exist as menu commands; the default is "icons with text
labels", with icons-only and text-only as user options; a selected item either holds its pressed state or
changes its icon (2002 HIG, p. 133). Three numbers do exist: **item spacing 8 px** — "Toolbar bevel buttons, as
used in the Finder or Mail applications, for example, are spaced 8 pixels apart" (Adopting the Aqua Interface,
2000, p. 27), a figure the same passage warns is not appropriate for smaller button sets; **icons 32 × 32 px
with 10-point labels** (ibid., p. 19); and **inheritance** — "If a textured window has a drawer or a toolbar,
they automatically inherit the textured appearance" (2002 HIG, p. 72), so a toolbar in a metal window is metal.

**Toolbar height is UNKNOWN** for both label and icons-only presentations, and so is the **toolbar/content
separator**: the art shows the toolbar in the same chrome tone as the title bar with the content boundary below,
but I found no statement of a hairline, its colour or its position. Do not take a separator value from me.

## Sizing and spacing rules

**Control layout is on a 2-pixel grid, not a 4-pixel grid** — and the two HIG editions genuinely disagree here,
so choose your era deliberately. 2000, p. 26: "most values are based on a multiple of 4 pixels"; "All spacing
between dialog elements involves a multiple of 4 pixels— 4, 8, 12, 16, 20, or 24 pixels." 2002, p. 149: "most
values are based on a multiple of 2 pixels"; "All spacing between dialog elements involves a multiple of 2
pixels—2, 4, 6, 8, and so on." Margins disagree too — 24 px left and right in 2000 versus 20 px in 2002.

- Edge margins, 2002 (p. 150): "Maintain a 20-pixel space between the left and right edge of the window and any
  controls. Keep 20 pixels of space between the bottom edge and any controls; this can include the shadow of any
  push buttons in that area." Top spacing depends on the topmost control: 14 px above a radio button, 12 px
  above a tab control, 20 px above a pop-up menu (2000, p. 26).
- 2000 (p. 26): "Try to maintain a 24-pixel space between the left and right edge of the window and any
  controls. Keep 20 pixels of space between the bottom edge and any controls."
- Groups 20 px apart, subgroups 16 px, 16 px vertical between groups (2002, p. 150). Controls to labels 8 px
  (2000, p. 27). Buttons at least 12 px apart horizontally, 10 px if stacked (2000, p. 27). Inset tab panes 24
  px from each side, with 20 or 16 also allowed (2000, p. 24). Textured window content inset at least 10 px
  (2002, p. 73).

**Minimum window size: not specified.** Apple pushes it to the app: "Your application determines the minimum and
maximum window size. Base these sizes on the resolution of the display and on the constraints of your interface"
(2002, p. 80). The only floor is environmental — "The minimum screen resolution a dialog needs to accommodate is
800 by 600" (p. 150). There is no canonical Aqua minimum width to copy.

**Placement** is exact and worth encoding: new document windows open horizontally centred and "The top of the
document window should butt up against the menu bar"; "Subsequent windows are moved to the right 20 pixels and
down 20 pixels" (2002, p. 76). A window enters the "user state" once moved or resized "by at least 7 pixels" (p.
81).

**On the 1-pixel question.** I found no stated 1-pixel alignment rule beyond ordinary text baseline alignment
("Align the baselines of the label", 2002, p. 122, for radio buttons and checkboxes). The 1 px quantities that
exist are implementation hairlines, not layout rules: the title bar's dark top and bottom edges, the 1 px rim on
each traffic light, the 1 px window edge. A "1 px rule" in Aqua is a rule about hairlines, not about grid
snapping.

## Scroll bars

**Width.** Small is published: "Small scroll bar width is 11 pixels" (2000, p. 25). The regular bar's width is
**UNKNOWN from any source I retrieved** — no HIG text states it, and the 2002 HIG's "Scrolling List
Specifications" gives only "Frame: 3 pixels wide" for the list itself (p. 146). Measured from the 10.3 figure it
is about 15 px after scale correction, matching the widely repeated 15 px figure, but that is measurement, not
citation.

**Anatomy.** The 2002 HIG's Figure 5-13 names four parts: scroll arrow, scroll track, scroller, scroll bar.
Behaviour, from p. 85: only the active window can be scrolled; a window may have one, both or neither bar; "The
scroller size reflects how much of the document is visible"; "If the entire contents of a document is visible in
a window, the scroll bars do not contain scrollers"; and "Scroll bars in inactive windows have an inactive
appearance." The same page warns against putting other controls in the scroll-bar area.

**Where the arrows sat changed between 10.2 and 10.3 — the sharpest finding here.** Apple's 2002 figure
(rendered from p. 85 of the HIG PDF) shows arrows at **both ends**: the horizontal bar has ◀ at the left end and
▶ at the right with the blue scroller and grey track between them, and the vertical bar has ▲ at top and ▼ at
bottom. Apple's 10.3-era figure shows the opposite: the vertical bar has track and scroller at the top, then
**both arrow boxes stacked together at the bottom end** — up arrow, a divider, down arrow, each box ~12 px tall
in an ~18 px-wide bar — with the resize control below. I confirmed the stacking by reading the arrow glyphs out
of the bitmap row by row. A 10.4 recreation with arrows at both ends is therefore wrong, and a 10.2 recreation
with them stacked is wrong. This is a Panther-era change visible in Apple's own figures rather than merely
inferred.

**Thumb appearance.** A blue capsule with rounded ends, inset ~2 px inside the track. Measured across its width:
`rgb(48,82,162)` at the dark edge through `rgb(129,169,206)`, `rgb(136,181,212)`, `rgb(152,210,229)` at the
bright side — a horizontal gradient from deep saturated blue to pale cyan, the "lickable" look, with a subtle
vertical highlight along its length. In that figure the scroller occupies ~127 px of a ~188 px track between the
arrows, about two thirds — consistent with its length encoding the visible fraction, so a CSS build should
compute it rather than hard-code it.

## Numbers I could not verify

Stated plainly, so no one builds a spec on a guess:

- **Corner radius** of the window frame. Order 10 px, from shadow-contaminated art. No citation.
- **Drop shadow parameters** — colour, blur, offset, and the exact front-vs-background difference. Apple
  describes only that it grows with depth and Siracusa confirms the behaviour; neither gives numbers. The
  measured asymmetry (~9 px left, dark `rgb(85,85,85)` and 17 px+ below) is evidence of direction, not a spec.
- **Regular (large) scroll bar width.** 15 px is conventional and matches my measurement, but nothing retrieved
  states it. Only the 11 px small variant is published.
- **Scroll arrow box dimensions** (~12 px) and glyph size — from a scaled figure only.
- **Toolbar height**, for both icons-with-labels and icons-only.
- **Toolbar/content separator** — whether a hairline exists, and its colour.
- **Brushed metal bevel width** and metal texture parameters; only the 10 px content inset is published.
- **Exact on-screen colours** for the traffic lights and title bar gradient. The tables above are quantised out
  of 216-colour GIFs or JPEG-compressed marketing images.
- **Inactive-window title text treatment** in detail — the HIGs say controls lose colour and the art shows empty
  rings, but no value is stated for how far the title text fades.
- **Whether the title is centred by specification.** Observed in every figure measured, stated in no document.
- **WWDC 2000/2001 session content.** Not retrieved; no claim here rests on it.
