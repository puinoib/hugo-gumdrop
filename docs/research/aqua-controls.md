# Aqua controls and materials, Mac OS X 10.0–10.4

Scope: controls and the materials they are made of. Window chrome, menus and typography belong to the
sibling files here.

## Sources: what I got

**Retrieved in full.** **[A]** *Adopting the Aqua Interface*, Apple, 8 Sep 2000 (Public Beta), 46 pp,
`interface.free.fr/Archives/AdoptingAquaInterface.pdf`. **[B]** *Aqua Human Interface Guidelines*, June
2002 (documents 10.2), 308 pp, `dn721903.ca.archive.org/0/items/apple-hig/MacOSX_HIG_2002_06_01.pdf` —
full text via `pdftotext -layout`, with pp. 85, 121–124, 139, 141–142, 183 rendered at 200 dpi and their
embedded artwork extracted by `pdfimages` and measured. **[D]** Apple, "Mac OS X — Technologies — Aqua",
snapshot 2002-10-20 of `apple.com/macosx/technologies/aqua.html`. **[E]** WWDC 2000 transcripts
(`nonstrict.eu/wwdcindex`), sessions 140 "Aqua Overview", 142 "Adopting the Aqua Interface", 127 "Cocoa
Update". **[F]** TidBITS, "A Quick Dip into Aqua", 17 Jan 2000. **[G]** Ars Technica, Siracusa, *Mac OS X
10.1* review, 15 Oct 2001.

**Retrieved but later than the era.** **[C]** the `leopard-adc.pepas.com` HIG HTML mirror (2007-era),
used only where the 10.2 documents are silent, and flagged each time.

**Failed or thinner than hoped.** Nothing failed outright, but the 2000 figures carry almost no drawn
dimensions, the 2002 artwork is low-resolution (gradients resolve to ~20 rows per control: enough for
structure, not for Apple's stop lists), no source describes the pulse mechanically, and **[B]**'s
controls chapter says nothing about how gel is built — so every construction claim below is measured.

**Three evidence classes.** *Documented* — Apple states it; quoted with a page. *Measured* — sampled from
Apple's artwork in **[B]**, which is 1:1 and which I checked three ways: the push buttons in the Figure
7-26 window (p. 141) measure exactly 20 rows against the documented 20 px, the radio and checkbox hit
regions measure 12 × 12 against the documented 12 × 12, and the pop-up measures 20 rows. Figures on
pp. 121–124, 139, 141, 183 are therefore direct; p. 142 is not (§8). *Inferred* — my reading of the art.
Otherwise UNKNOWN. Measured hex passes through the figures' antialiasing and JPEG stage: treat it as ±3
per channel and as structure, not a shippable palette.

## 1. Push buttons

Documented **[A] p. 14, [B] p. 122**: height **20 px** fixed, "not including the shadow", small **17 px**;
end caps **14 px wide and fixed** (small **10 px**); standard OK/Cancel width **69 px**; 13-point system
font (small 11-point); spacing **12 px** horizontally and stacked (small **8 px**). **[A]** gives 10 px for
the stacked gap where **[B]** gives 12 — a 10.0→10.2 change, not an error in either.

The caps are not decoration. **[B]** p. 122: if the button is not wide enough, "the end caps clip the
text" — the cap is non-shrinkable geometry, and the label lives in a box that can never reach the curve.
Corner radius is UNKNOWN as a figure; measured on the Cancel button (p. 141, 1:1), the run from the
extreme left to where the top edge goes horizontal is 7–8 px on a 20 px height, so the end is close to
but not exactly a semicircle: `border-radius: 10px` slightly over-rounds it, `8px` matches the art.

Measured on the 20 rows of the white button (p. 141), then the blue default button beside it:

```
white   #696969 | #acacac #cdcdcd #dadada #e0e0e0 #e2e2e2 | #e0e0e0 #d9d9d9 #d1d1d1
        #d6d6d6 #dbdbdb #e2e2e2 #eaeaea #f4f4f4 | #fdfdfd #ffffff #ffffff #ffffff #ffffff
        #f5f5f5, then a soft grey shadow
blue    #1f2f53 | #5b779f #8fafd5 #a7c2df #b2cce5 #b4cee7 | #adcae8 #97bae0 #88afda
        #8eb5e0 #96bde6 #a0c5ef #aad0f7 #b4dafe | #bde4ff #c3ecff #c6efff #c4efff #c0e6fb
        #b2d0e8, then a blue-grey shadow
```

Each entry reads top to bottom as: 1 px dark rim, inner highlight, body darkening to a minimum, a 4–5 px
bright band, then the shadow. The two buttons are the *same curve* — the default differs by hue and
saturation only, not shape, border weight or highlight structure. One gradient, one rim, two fills. And
the rule is the opposite of a
normal plastic button: dark rim at the **top**, light band just inside it, minimum at roughly 40–45% of the
height, then brightening to a near-white band along the **bottom** edge — where a conventional bevel is
light at top and dark at bottom. Aqua inverts the lower half so the object reads as a translucent volume of
liquid with light collecting at the lower meniscus. That inversion is most of the "gel" impression, and
every control here reuses it.

## 2. The default button's pulse

Documented **[B]** p. 120: "All push buttons should be clear except the default button … which should use
the default color (in addition to pulsing)." **[C]**'s glossary: the default button is "indicated by a
pulsing appearance". **[A]** p. 15 says the same for 10.0.

Why it exists is documented and more interesting than the mechanics. **[E]** 142: "our default button no
longer has a ring around it. Instead, it pulses." **[E]** 140 calls it "the throbbing button … to show
activity and focus, so you know what you're gonna hit when you press the return key." Mac OS 9 marked the
default button with a static dark ring; Aqua swapped a static positional cue for a temporal one, so the
default is distinguishable from a merely blue button by movement alone.

**[F]** (Jan 2000) is the most specific contemporary description: Aqua's method "is for it to light up
and slowly pulse like the iBook's and iMac's power button". That comparison carries the meaning — the
iMac's power LED *breathed*, a smooth luminance rise and fall rather than a blink. So the pulse is a slow
oscillation of the button's own brightness, not a ring, halo or scale change, consistent with it
replacing the ring and with the resting state being the ordinary blue pill.

Period, amplitude, easing: UNKNOWN. No source gives a duration or percentage, and a still figure shows
one frame. Defensible for a rebuild: a brightness breath on the same blue fill, slow enough to read as
ambient, continuous while the window is active, never moving, resizing or re-shading the geometry. (A
period around 1.5–2.5 s is what "slowly" and "throbbing" bracket — inference, not citation.)

## 3. Button states

**Normal.** Every push button except the default is "clear" — the white gel of §1 **[B]** p. 120.

**Pressed.** Documented, and usually remembered wrongly **[B]** p. 121: "When the user presses a
nondefault button such as Cancel, the button acquires color and the default button loses its color." So
mouse-down does two things at once: the pressed button becomes blue and the default stops being blue.
Aqua buttons do not depress, offset or shrink; colour *is* the press feedback. The sentence also implies
transience — blue marks "the button you are about to commit with", a role rather than a fixed object.

**Focused.** Documented: a ring in the appearance colour, "Aqua or Graphite" **[B]** pp. 182–183 (geometry
in §9). Focus and default-ness are separate signals: blue fill and pulse mean default, the ring means
keyboard focus.

**Disabled.** Only indirectly documented — dimming is the standard treatment for unavailable items
throughout **[B]**, and p. 120 advises dimming a button that starts an indeterminate process. A disabled
Aqua button is the same gel desaturated toward grey with a greyed label; it is not shown in the period art
I retrieved, so the exact ramp is UNKNOWN.

**Inactive window.** Documented and easy to miss **[B]** p. 82: a click-through item in an inactive window
keeps 100% black text, but "if the item usually has color (such as a radio button), it should be colorless
in its click-through state". Blue belongs to the active window's controls; background windows go grey. A
rebuild that stays blue when unfocused will look wrong.

**Hover / rollover.** No state. **[B]**'s controls chapter describes no visual rollover for push buttons,
and "rollover", "roll over" and "mouse over" do not occur in it; "hover" occurs four times, all about help
tags and icon perspective. Aqua's push buttons of this era do not light up under the pointer.

## 4. Segmented controls and tab controls

The 10.0–10.2 control that looks segmented is the **tab control** — what preference panes and pre-10.3 tab
strips actually were. Documented **[B]** p. 139, **[A]** p. 22: tab height **23 px**, small **20 px**;
accent bar **6 px**, small **5 px**, though **[A]** says **7 px**, so it shrank a pixel between 10.0 and
10.2; label centred with **12 px** each side (small **10 px**), 13-point system font (small 11-point). The
figure's overall callouts read 30 and 26 px, which is tab plus accent bar plus border.

Measured on Figure 7-23's artwork (p. 139, 1:1), the selected tab is a blue gel: rim `#003390`, then
`#8ebfdf → #a5cae5` highlight, body darkening through `#80b8da → #72b3da`, then a rapid climb
`#8ec3e5 #97ceed #a5daf7 #b0e5fd #bef2ff` to `#c6f9ff` at the bottom edge. The unselected tab is the same
object in grey: `#cecece` body, `#d3d3d3` mid, brightening to `#ffffff` at its bottom edge. The selected
tab is distinguished by **hue alone** — not height, inset, weight or border — which is why the control
reads as one object with one segment lit rather than a raised button among flat ones.

The accent bar is itself a gel strip, not a flat rule: measured top edge `#0058ad`, then
`#51b0ea → #79ccff → #acefff` bottom-up, ending in a `#626262` hairline. Because the selected tab's bottom
runs into the bar and shares its bright cyan, the tab appears to *flow into* the pane's rule, while the
unselected tab is cut off by its own grey bottom edge. Segments are divided by a 1 px darker navy border
and rounded only at the top.

A true segmented control (`NSSegmentedControl`) is later than 10.4 and only **[C]** specifies it: height
"fixed for each size" but never given in pixels, so its heights are UNKNOWN; icon sizes 17 × 15 regular,
14 × 13 small, 12 × 11 mini. **[C]** also keeps the rule that survives from tabs: make every segment the
same width, because an odd width "might imply that it has different behavior or is of greater or lesser
importance".

## 5. Pop-up buttons and combo boxes

Documented **[B]** pp. 126, 128, **[A]** p. 15: pop-up height **20 px**, small **17 px**; combo box **20 px**,
small **17 px**; menu-item text starts **9 px** from the left edge with at least **9 px** before the
double-triangle area (small 7 px each); the introductory label sits **8 px** (small 6 px) from the colon
to the control's left edge; stacked spacing **12 px** (small 8) in **[B]** but 10 px in **[A]** — another
10.0→10.2 change. The indicator is explicitly a "double-triangle" **[B]** p. 124: up and down arrows
stacked in one cap, not a single chevron. The combo box adds a text field; the figure's callouts read
**15 px** for the arrow area standard and **13 px** small (my reading of Figure 7-12, p. 129 — the caption
does not restate them).

In 10.0–10.2 the pop-up is **blue when closed**, contradicting today's assumption that blue means default.
That is the accent logic **[E]** 140 states directly: "we have used blue to highlight, to accent the
widgets. So if you select the checkbox it turns blue. The pop-up menus…" A pop-up is blue because it holds
a current value, not because it is actionable. Measured on Figure 7-7's artwork (p. 124, 1:1, 20 rows):
rim `#00003f`; highlight `#cecee8` falling to `#6fa5de`; body `#6da6e0 #69a4e0 #65a2e3`; then `#408ee1`
climbing through the pale blues to `#92e7fc` in the bottom row, the most saturated cyan on the control;
then `#464646`, which is the shadow and not a border. There is no dark bottom border at all — the control
ends on its brightest row and then a hard shadow, which is what makes it look lit from inside.

The blue highlight on the selected item: in the 10.2 artwork the open menu marks the current value with a
**checkmark** in the gutter and leaves the row white (Figure 7-7). The blue row is a rollover artefact of
the live menu, not the resting mark, so a static rebuild should draw a checkmark, not a blue row.

## 6. Checkboxes and radio buttons

Documented **[B]** p. 123, **[A]** pp. 16–17: **18 × 18 px including the shadow** for both, small radio
**14 × 15**, small checkbox **14 × 16**; the *hit region* is **12 × 12** (small 10 × 10) — the drawn bead
is larger than the clickable area, the reverse of the usual web instinct; **8 px** from the label's colon
to the control; **8 px** between stacked controls; 13-point system font.

The gel bead is the §1 gradient clipped to a circle, and the clipping is the whole trick. Measured on the
radio's on-state (p. 123, 1:1, 12 rows): rim `#9596a6`; specular `#d3cfef`, light violet rather than white;
body `#a8c5f8`; pupil `#000000` for 3 hard-edged rows; then `#455667 #95bad6 #b4def3`; caustic `#daffff`,
cyan; shadow `#a1c0c5`.

The bands are **horizontal and identical across the width** — a vertical gradient masked by a circle, not
radial sphere shading. Sphere shading darkens toward a circular rim on all sides; this darkens only top and
bottom and stays flat left and right, which is why it reads as a lens or bead rather than a ball. Two
highlight tints are used: the upper specular leans violet (`#d3cfef`, blue > red > green) and the lower
caustic leans cyan (`#daffff`, blue > green > red). On the white checkbox the same two zones are neutral:
rim `#a2a2a2`, body `#cfcfcf → #c2c2c2`, then `#d1d1d1 → #e1e1e1 → #f0f0f0 → #ffffff`, bottom rim `#d7d7d7`.
Checked, the box becomes blue gel — rim `#2a2a34`, upper `#b5bee7`/`#aac6ef`, body `#528cce`, lower
`#b3e0ff`, caustic `#dafefe` — with a black tick over it.

The tick overshoots the box. Measured on the on-state art, the box occupies rows 29–40 and columns 57–68,
while the tick reaches row 26 at columns 69–70: 2–3 px above the top edge and about 1 px beyond the right
edge, so its apex sits outside the box, above the top-right corner, unclipped. That is deliberate — an
arrow confined to the box reads as an icon printed on it, while a stroke breaking the boundary reads as a
mark written on top of the bead. A rebuild must draw the tick in an overflow-visible layer offset up and
right, not centred.

## 7. Scroll bars

Documented **[B]** p. 85 (Figure 5-13) names four parts: scroll arrow, scroller, scroll track, scroll bar —
Apple's word for the thumb is the **scroller** and the trough the **track**. Also documented: a document
shorter than its window shows no scroller at all (an empty track, not a full one); inactive windows get an
inactive treatment; live scrolling is deliberate in 10.x, which **[E]** 142 calls out ("click on a scroll
bar and start scrolling it and see the content move immediately").

Widths are not in the text. Measured on Figure 5-13 (p. 85, 1:1): the bar is **15 px** across, the scroller
**13 px**, inset **1 px** each side, with a 1 px navy outline (`#133a7f` left edge, `#45565e` right). The
track reads `#e7e7e7` with `#efefef` rows alternating — a fine 2 px banding, not a flat fill — and the
arrows sit in their own square cells separated from the track by a hairline. The scroller was blue:
`#4183cd` to `#609bdd`, banding with a period of about 15 rows along its long axis and brightening at the
extremities, which is §1's gel logic on a capsule. Apple's only remark on the surface is **[E]** 140: "in
the scroll bars, the animated texture makes it look more fluid" — corroborating a texture, and leaving
whether it moved UNKNOWN.

Both arrows at one end is a *setting*, not a constant. **[G]** (on 10.1) records General preferences
offering arrows at top and bottom or "combine the arrows (both arrows grouped together)", and Apple's own
10.2 artwork shows both in one document: Figure 5-13 (p. 85) draws ▲ at the top and ▼ at the bottom, while
Figure 9-3 (p. 183) draws ◀▶ adjacent at the right end of a horizontal bar. So the premise that this era
grouped both arrows is true of one of two supported configurations; a rebuild should pick one and stay
consistent. Why group them is UNKNOWN — no Apple rationale reached; the mechanical reading is that it
halves pointer travel between directions and makes the pair one cluster at the corner where the resize grip
already sits, but that is inference. That grip is measured on p. 85 as a light square carrying three or four
diagonal hairlines, in the same cell as the horizontal bar's terminal arrow.

## 8. Progress indicators

Documented **[B]** p. 142: large bar **16 px** tall, small bar **10 px**; the determinate fill runs left to
right and should complete before dismissal; the indeterminate bar "displays a spinning striped cylinder".
The figure labels four variants — determinate/indeterminate × active/inactive fill.

This figure (p. 142) is *not* 1:1: the "large" bars measure 20 rows and the "small" 11 against documented
16 and 10, so the art carries the documented height plus a shadow row, and I quote ratios rather than
absolute pixels. Both fills are the §1 gel: the indeterminate bar reads `#3c4c88` (dark navy rim) →
`#7f97df` → `#8aade5` → `#769fd3` → `#5f8ec6` (darkest, mid) → `#76a1d4` → `#b2cef3` → `#e2f2ff` →
`#f5fdff` (near-white caustic) → `#bfc0c2` (grey bottom rim). A progress bar is a horizontal slice through
the same volume, which is why it sits beside buttons without looking like another material.

The barber pole: diagonal blue-and-white bands. Luminance across the bar has a period of **16 px
horizontally**, and tracking the darkest point row by row gives about **+1.1 px per row downward** — the
band's x increases as y increases, so stripes descend to the right ("\"), which in CSS is
`repeating-linear-gradient(45deg, …)`. Blue peaks at luminance ≈ 108–118 and the light band reaches ≈ 254,
so the white stripes are effectively white: high contrast, not a tint. The inactive variant is the same
geometry in greys. The determinate fill carries a faint vertical banding at about 17 px period; whether
that is texture or a residue of the figure's scaling is UNKNOWN, and I would not reproduce it without
better evidence.

## 9. Text selection and the focus ring

**Selection.** Documented **[B]** pp. 183, 189: selected text shows "the highlight color chosen by the user
in General preferences"; an inactive window keeps the selection in "the secondary color, which is a
percentage of the original highlight color"; in list and column views the selected item gets a dark
highlight and containing folders a lighter one, and on deactivation "all selections inside it should become
the lighter highlight color". Applications must read the system colours rather than hard-code them, so
selection is an indirection through a preference with a computed lighter variant — the percentage is
UNKNOWN. No HIG gives hex, and the Figure 9-3 artwork on p. 183 is drawn in **Graphite** (the whole figure
is grey, including the focus ring), which proves the indirection but leaves no blue to sample.

**Focus ring.** Two generations, and the difference is exactly the "hazy glow" claim. 10.0, documented
**[A]** p. 19: "When a text input field has keyboard focus, a dark, translucent rectangle (which is 2
pixels wide at the top and 3 pixels wide on the other three sides) appears around the outside edge of the
field." A hard-edged, asymmetric, *outside* ring with layout space reserved for it — still a rectangle, not
a glow. 10.2, documented **[B]** pp. 182–183: "Focus is indicated with a ring in the appearance color (Aqua
or Graphite)", and twice in figure captions, "Focus ring is appearance color (Aqua or Graphite)".

So **[D]**'s sentence — "The focus of the user interface gains a hazy glow, instead of harsh lines. This is
noticeable when you select a text entry box" — describes a real change, and it means soft, multi-pixel and
colour-driven. Measured on Figure 9-3, the ring is a ramp fading *outward from the control*, strongest
adjacent to the edge: `#eeeff1 #e5e8ef #d0dcea #bbd3eb #a1b7ce`, then the control's own `#767d85` border.
Four to five rows of visible spread, hue around 210° (periwinkle), saturating toward the control and washing
out away from it — outside, not inside, with no hard line anywhere in the ramp. Concretely: an outside halo
whose alpha falls off over ~4–5 px, drawn in the system accent colour rather than black, replacing 10.0's
2/3 px dark rectangle. Note what it is *not*: not a coloured border, and not blue by definition — Graphite
is a first-class appearance, so the ring must be driven by the accent variable.

## 10. Materials: how gel is built

The most useful finding is that Aqua has **one** material, not a family. The white button, blue button,
selected tab, pop-up cap, radio bead, checkbox, scroll thumb and progress bar all measure to the same
five-part vertical construction:

1. a **1 px dark rim** at the top, tinted toward the fill's hue — neutral `#696969` on white gel, navy
   `#003390` on a blue tab, `#00003f` on the pop-up, `#1f2f53` on the default button;
2. an **inner highlight** of one to three rows immediately inside that rim, very light and slightly
   desaturated — the specular line sits *under* the rim, not on it;
3. a **body** darkening to a minimum at roughly 40–45% of the height (`#d1d1d1` white, `#88afda` blue,
   `#5f8ec6` progress bar);
4. a **caustic**, the brightest band on the object, in the last two to five rows before the bottom edge —
   pure `#ffffff` white, `#c6efff` default, `#ccffff` tab, `#dafefe` checkbox;
5. **no dark bottom outline** — the fill runs out at its brightest value into a soft drop shadow.

The fifth point is what makes it read as a material rather than a drawing: with no bottom border the object
has no bottom silhouette of its own, so the shadow supplies the edge and the volume appears lit from inside.
The construction imitates a transparent medium with light passing through it; a bevel implies a solid
surface catching light, which is the Mac OS 9 look Aqua was replacing.

Highlights are tinted, and differently at each end: the top specular goes violet-periwinkle (`#d3cfef`
radio, `#b4cee7` default button — blue > red > green) while the bottom caustic goes cyan (`#daffff`,
`#c6efff`). A warm-shifted highlight against a cool-shifted caustic is what stops the blue reading as one
flat tint, and it is the cheapest part of the recipe to get wrong in CSS.

Text sits on the *darker* part of the ramp: the label's vertical centre coincides with the body's minimum,
the least bright and least saturated zone, maximising contrast for black-on-white and white-on-blue without
touching either bright band. No document states this; it is what the 1:1 measurements show on every
labelled control. What *is* documented is the horizontal half of the same idea — the 14 px (10 px small)
end caps are fixed and unshrinkable precisely so no glyph reaches the curved, brightest-edged cap ("end
caps are not adjustable", "text goes between end caps" **[A]** p. 14, **[B]** p. 122).

Colour is finally an abstraction, not a constant. **[E]** 127: "we've also added the concept of a control
tint … the buttons are that lovely blue when they're active or pulsating … if we want to change that blue a
bit". **[B]** pp. 182–183 say the same as "appearance color (Aqua or Graphite)". A faithful rebuild should
route every blue here — default button, selected tab, accent bar, pop-up cap, checkbox, radio, scroll thumb,
progress fill, focus ring — through one accent variable, with a Graphite value that desaturates all of them
together.

## Numbers I could not verify

- Push button corner radius: no figure; 7–8 px measured, and only approximates a semicircle.
- The pulse: period, amplitude, easing, and the exact property animated. "Slowly", "throbbing" and the iMac
  power-LED comparison are all the sources give.
- Disabled-state ramp for any control: never shown in the period artwork I retrieved.
- Segmented control heights (regular/small/mini): **[C]** says fixed per size but gives no pixels, and that
  document is post-10.4.
- Why this era offered arrows grouped at one end: both layouts are documented, no rationale is.
- Whether the scroll thumb's ~15 px banding is texture or scaling artefact, and whether it animated.
- The determinate progress fill's ~17 px banding: texture or artefact.
- Selection colour values, and the "percentage" used for the secondary highlight.
- The 10.2 focus ring's exact spread beyond "4–5 px measured on one figure", and its alpha ramp.
- Window chrome, menus and typography numbers: out of scope; see the sibling files.
