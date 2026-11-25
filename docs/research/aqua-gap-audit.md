# Aqua gap audit

An audit of Gumdrop against Mac OS X Aqua and against the better CSS recreations of
it. No CSS was changed.

What I measured against, so the numbers mean something. **Real windows at 1:1**:
screenshots of Mac OS X 10.1 (Address Book) and 10.3 (TextEdit, Open dialog, Colors)
from the Guidebook Gallery, measured pixel by pixel rather than eyeballed. **Apple's
specs**: the Aqua HIG of June 2002 (Controls chapter — push button and tab control
dimensions) and the 2004 HIG (Layout Guidelines). **Recreations**:
`desktop-ui-themes-aqua`, sampled from 1:1 screenshots of 10.1-10.4, which specifies a
22px pinstriped title bar, 15px scroll gutters with both arrows at one end, and a
segmented tab strip straddling a rounded pane; the `igorfelipeduca/aqua` registry
(13px lamps on an 8px gap, a five-stop ramp that brightens again at the bottom, an
active segment *seated* rather than raised); `skeuomorph/ui` (one light source
overhead, a "hard specular horizon"); and the CodeFronts kit — "the gloss is a stack
of four separate highlights, not one gradient".

## 1. Where the theme is faithful

The material hierarchy is right, and right in the way most recreations get wrong.
Apple's stripes lived on chrome, not on the surface you read; `README.md` argues this
at length and `chrome.css:7-26` enforces it. Nearly every CSS Aqua tribute stripes the
body too, then spends the rest of the sheet fighting its own texture for legibility.

The gel pill is a correct capsule — 13px radius on 26px (`chrome.css:375,390`),
matching the HIG's fixed 14px end caps on a 20px body — and its gloss is a separate
layer clipped to the top half (`chrome.css:404-419`), with a 12px inner radius so no
white sliver pokes out of the 13px corners. A specular layer *over* a base, rather than
stops inside one ramp, is the right construction: the theme has it and only gets the
base ramp wrong (item 6). The lamps have Aqua's light source too —
`radial-gradient(circle at 34% 28%)` with an inset top highlight and bottom shadow
(`chrome.css:248-259`) matches an 8x crop of the 10.1 lamps: pale upper-left gloss,
saturated lower half, dark rim, drop shadow.

The list selection is right and better built than most: a full-band navy gradient, the
hairline above dissolving into it, no transition because Aqua never animated a
selection (`chrome.css:699-784`), and a `--row-ink` variable repaint so no nested cell
can stay dark on navy. The 15px scrollbar with both steppers grouped at one end
(`chrome.css:1020-1094`) is unusually faithful, down to the double button in the
corner. And separating `--gd-measure: 68ch` from `--gd-column: 38rem`
(`tokens.css:96,100`) so chrome and prose share one right edge is a subtlety most
themes never notice. The chrome face is 13px Lucida Grande (`tokens.css:105-110,131`)
— Apple's own font at Apple's own size.

## 2. Where it departs, ranked by how visible it is

**1. The window is wider than its column, so the body has a dead right margin.**
`--gd-wrap: 860px` less 20px side padding gives an 820px window (`tokens.css:95`,
`chrome.css:112-116`); the body takes 22px off each side and the prose caps at 68ch,
about 605px (`chrome.css:354`, `reading.css:19-20`). That leaves roughly 170px of
empty window on the right, on every page. It is the most visible defect on the site
because it is the only asymmetric margin in the layout: the left inset, the dateline
rule, the contents list and the table all stop at the same x, and 170px of nothing
sits to their right. It does not read as a margin; it reads as a column that forgot
to finish. Aqua windows were sized to their content, so no document window carried a
strip of unexplained paper down one side.

**2. The title bar's proportions are wrong together, not one at a time.** The bar is
28px (`chrome.css:187`) where my 10.1 and 10.3 measurements are exactly 22px (rows
0-21, separator at 22), and the independent recreation agrees. The lamps are 11px on
a 5px gap (`chrome.css:242,249`); measured Aqua is 13px diameter on a 22px pitch —
gaps of about 9px — with the first lamp about 20px from the frame's left edge rather
than the 10px padding here (`chrome.css:188`). The consequence is what matters: a
lamp is 39% of the bar's height here and 59% of it in Aqua. At 39% the lights read as
decoration on a grey band; at 59% they read as the chunky gumdrops that make the
interface recognisable. The stripes compound it: this bar draws a 1px line every 3px
(`chrome.css:190-194`), where I measure a 4px period in both the 10.1 title bar and
the 10.3 toolbar, so the texture is a third denser and, against a 28px bar, yields
nine bands where Apple had five and a half. And the title is left-aligned after the
lamps, while Aqua centred it — "Address Book" and "Open" are both centred in my
screenshots. A left-aligned title is the macOS 11 reading of a title bar.

**3. The segmented tab bar is not either of Aqua's controls.** Current state: a
5px-radius track with 1px padding, segments on `flex: 1 1 0` so every label gets an
equal share (`chrome.css:605-631`), 13px bold labels, and the current page painted as
a 4px-radius navy pill inset inside the track, with `border-left-color` set to the
accent so a blue seam is drawn *inside* the blue (`chrome.css:643-654`). Aqua has two
controls and this is a hybrid of neither: a tab control 23px tall with text-width tabs,
12px side padding, a 6px accent bar on the current tab and the selected tab continuous
with its pane; or a segmented control of one continuous grooved material with a seated
selection, which is what the registry implements, capsule ends and an inset top shadow
so the active segment reads pressed. This has stretched equal-width segments (the
two-letter "Now" tab is as wide as "Archive"), a floating pill not flush with its
slot, a raised light top edge where Aqua pressed in, and bold labels where Aqua set 13pt
regular. On the rendered page it is the loudest object above the fold: the only large
saturated colour, and the thing that makes the header read as an office ribbon rather
than a Mac toolbar.

**4. The window is less rounded than everything inside it.** `--gd-radius: 4px`
(`tokens.css:94`) dresses the window (`chrome.css:137`), code wells
(`reading.css:190-204`), notices (`chrome.css:967-976`) and images
(`reading.css:272-278`), while chips are 11px and buttons 13px (`chrome.css:858,390`).
Aqua's window corners are much rounder: the frame's outline in the 10.1 screenshot
takes about 11-13px of run to reach full width at the top-left. The hierarchy is
therefore inverted — in Aqua the window was the roundest object on screen and its
contents were squarer; here a 4px window holds 13px pills, which is a card containing
candy. It costs almost nothing to fix and changes the silhouette of every window at
every scroll position.

**5. The traffic lights sit permanently in a state Apple never shipped.** The inert
treatment is `filter: saturate(.45) brightness(1.04)` (`chrome.css:283-288`), and
every window is inert by default (`traffic-lights.html:45-49`,
`window-open.html:40-48`). I sampled the unfocused lamps in the 10.3 Colors window:
(140,140,140), (176,176,176), (195,195,195) — bit-for-bit neutral, no hue at all.
Aqua's backdrop state is *colourless*, not *less colourful*. So the most recognisable
element in the design appears on every page in neither of its real states: not lit
like Aqua's gumdrops, not grey like Aqua's background windows. The theme's own rule —
material may be literal, palette may desaturate (`chrome.css:7-26`) — argues for full
saturation here, because a lamp is material (amber is amber, the argument the alert
marks make at `reading.css:629`), not accent; a half-way filter belongs to neither.

**6. The gel button is a gradient pill, not a lens.** It is 26px tall with an 11px bold
label (`chrome.css:375,379-380`). The HIG is specific: 20px height, 13pt Lucida Grande
Regular. My 10.3 measurement of "New Folder" is about 22px including its outline, with
a 13px regular label and a near-white fill. The label weight is the louder error — Aqua
button text was regular, and at 11px bold these read as 2008 web chrome. The material
is wrong in shape as well as colour: the base ramp runs top to bottom getting
monotonically darker (`chrome.css:382-386` via `tokens.css:88-93`), where Aqua gel is
bright at the top, hard-edged at the equator, and bright again near the bottom, because
the gel is a lens lit from above with light bouncing back up. That is why the registry's
ramp is hi / light / accent / light / hi, and why the CodeFronts kit insists on stacked
highlights. The `::before` supplies the top highlight; nothing supplies the bottom
bounce, so the button reads as a coloured lozenge with a shine on it. Two smaller faults: the pulse is a
detached 12px bloom (`chrome.css:519-536`) that at 2x reads as a neon aura rather than
the button breathing, and `.gd-btn:not(.gd-btn--secondary)` makes every CTA that omits
a variant pulse, since `home.html:49-61` tags only the first and
`gel-button.html:22-34` emits no modifier for "primary". Aqua allows one default per
dialog, and the HIG says all the others are clear.

**7. The 22px body inset comes from nowhere and disagrees with the page's other left
edges.** `chrome.css:354`. The 2004 HIG asks 20px on the left, right and bottom of a
dialog and 14px from the title bar for controls outside a group box; the 2002 HIG asks
12px around tab labels. 22 is in none of them, and it applies at only one level:
the wrapper and header pad 20px (`chrome.css:112-116,574-578`), so the brand sits 20px
from the page edge, the window frame 20px, and the prose 43px. Three left edges within
23px of each other is why the left side looks slightly out of true even before you
notice the dead strip on the right.

**8. The small surfaces take web idioms rather than Aqua ones.** The notice is a rounded
blue-tinted box with a 3px accent rail (`chrome.css:967-976`) — the alert-info pattern
from every CSS framework; Aqua had no tinted info boxes inside windows, it had group
boxes, engraved labels, and alert dialogs with an icon. Table headers are flat grey
(`reading.css:249-259`); the 10.3 list view's column header is a pale blue glass band
with a white top edge. Low priority — the notice appears only on the 404 and empty
states — but these are the details that keep a page from quite reading as the era.

**9. Nothing in the type scale follows Aqua's, and that is mostly correct.** Aqua had
one chrome size, 13px, plus an 11px small variant. This theme has seven steps
(`tokens.css:116-138`), which is what a web page needs and a screenshot does not. It
costs something in the two places already named: bold labels on tabs and buttons where
Apple set regular. The 16px prose is a deliberate, correct departure: 13px Lucida
Grande for a 600-word essay would be a fidelity win and a reading loss.

## 3. The three changes that would most improve how the page looks

**First: make the window the width of its column.** Set the page container to the prose
measure plus twice the body inset — 665-690px rather than 860 — and let the header, tabs,
footer and windows share that width. This is the highest-payoff change available and it
is close to free. Everything else here is about matching an original; this is about the
page not looking broken, and a reader who knows nothing about Aqua still sees a window
with a hole in its right side. It also repairs a contradiction in the theme's own
argument: the README says the reading *is* the window, and a window a third wider than
its reading is a frame around nothing. The objection is that the page narrows — at 1440
the side margins go from about 310px to 380px — and that is the point: a 605px column on
a 690px window reads as paper with margins, while on an 820px window it reads as a form
with a missing field. Line length is unchanged, so reading pays nothing.

**Second: rebuild the title bar to Apple's measurements,** and take the window radius up
to 9-10px at the same time, because the top corner is where a Mac window is recognised
and 4px corners are the single thing most responsible for the page reading as a card.
22px tall, 13px lamps on a 22px pitch with about a 20px left inset, a 4px stripe period,
the title centred, and the count either pinned right or moved into the body. This buys
the most Aqua per pixel of anything in the sheet, for a reason easy to underrate: the
title bar is the only element repeated on every window, on every page, at the top of the
visual field. Right now it is a light grey band 27% taller than Apple's, whose lamps are
two fifths of its height and whose title sits off to one side, so the page's most
repeated signature is generic. Centring the title also fixes a composition problem,
since an asymmetric bar over an asymmetric body is what makes the page feel weighted
left. The cost is bounded: the title must keep truncating, so a centred title needs a
three-column bar (lights, title, count) with the title allowed to shrink — a small
change in `window-open.html`, not a redesign.

**Third: make the tab bar an Aqua control instead of a stretched ribbon.** Keep it a tab
control rather than a segmented control, because these are places in a site, not values
in a group: 23px tall, tabs sized to their labels with 12px side padding, a 6px accent
bar on the current tab, the current tab seated and flush with what follows, and 13px
regular labels. The bar then stops spanning the container and becomes a compact object
beside the brand. It is third rather than second only because it is confined to the top
of the page; within that region it is the loudest thing there, and the only place on the
site where a large area is saturated colour, so a reader's impression of "does this look
like Aqua" is disproportionately set by it. The equal-width segments, the floating navy
pill with a blue seam on its left edge, and the bold labels are three tells that say
"2012 web app". Compacting it has a second payoff: small tabs let the header read as a
toolbar over a window, and small elements beside a narrower container compose rather
than compete.

Two things I would not do first. The gel button is the most wrong thing per rule — 26px
against 20, bold 11px against regular 13px, a lens without its bottom light — but it
appears on two pages out of twenty, so fixing it before the width or the title bar spends
effort where nobody looks. And do not chase fidelity into the reading: Aqua's 13px Lucida
Grande body text, or 10.0's striped body, would make this a better screenshot and a worse
blog.
