# Aqua typography, spacing rhythm and list metrics

Research note for the Gumdrop theme. Scope is Apple's Aqua guidelines as they existed from Mac OS X 10.0 to 10.4, restricted to type, spacing, list/table metrics and text rendering. Every number is attributed; anything I could not source is marked UNKNOWN with the inference I drew instead.

## Sources

Retrieved and read in full:

- **Adopting the Aqua Interface**, Apple, 8 September 2000, 46 pp — `interface.free.fr/Archives/AdoptingAquaInterface.pdf`. The Public Beta edition, and the most numerically explicit document of the set.
- **Aqua Human Interface Guidelines**, October 2001 (284 pp), June 2002 (308 pp), 27 May 2004 and 31 August 2004 (259 pp), 8 September 2005 (336 pp) — all from `archive.org/details/apple-hig`. The 2002 edition is the canonical one; 2004 and 2005 cover the 10.3 and 10.4 windows.
- **WWDC 2000 session 142**, "High Level Toolbox: Adopting the Aqua Interface", and **session 140**, "Aqua Overview" — `nonstrict.eu/wwdcindex/wwdc2000/140/`, `/142/`. Session 142 is where the type system is explained out loud.
- **WWDC 2001 session 111**, "Make It Aqua", John Geleynse — `nonstrict.eu/wwdcindex/wwdc2001/111/`. Source of the text-on-background rule.
- **WWDC 2002 session 002**, "User Experience: Adopting Aqua".
- **`/System/Library/Fonts/LucidaGrande.ttc`**, parsed with fontTools. The shipped font binary is a primary source for metrics and beats any secondary description of them.

Failed or unusable: `leopard-adc.pepas.com/.../AppleHIGuidelines/` resolves only to a frameset redirecting into `XHIGIntro/`, and the content behind it is the Leopard-era HIG (10.5), outside the requested window, so I took no numbers from it. `nonstrict.eu/wwdcindex` failed through the fetch tool but served fine to `curl`, which is how the transcripts were obtained. No Apple document I retrieved uses the word "pinstripe" — that is spoken WWDC vocabulary, not written Apple vocabulary.

## 1. The system font

Aqua's system font is Lucida Grande, and the 2000 document gives the canonical mappings: System Font Lucida Grande Regular 13 pt, System Font (Emphasized) Lucida Grande Bold 13 pt, Small System Font Lucida Grande Regular 11 pt, Small System Font (Emphasized) Bold 11 pt, Application Font Lucida Grande Regular 13 pt, Label Font Lucida Grande Regular 10 pt (Adopting the Aqua Interface, Table 1-1, p. 32). A seventh, Mini System Font, appears in 2002 with the instruction to use it "wherever you used 9-point Geneva in Mac OS 9" but no numeric size (HIG 2002 p. 198); its actual size is UNKNOWN from the guidelines.

The *why* is in WWDC 2000 session 142, and it is not the reason people usually assume:

> On Mac OS 9, the system font was charcoal. Before that, it was Chicago. But in both cases, it was 12-point. The system font in Lucida is 13-point. The small system font is 11-point. … So despite the fact that Lucida has a larger point size, it still has the overall, overall has the same metrics as Charcoal or Chicago. I think Charcoal and Chicago have a 16 point overall line height. Lucida is roughly equivalent, definitely does not go over 16. Similarly, the small system font has an overall line height of 13 points.

Apple raised the nominal size by a point while holding the line box constant. That only works with a face whose letters are large relative to its em, and the shipped font confirms Lucida Grande is exactly that. Measured from LucidaGrande.ttc (version 22.0d2e1, unitsPerEm 2048):

| Property | Units | Fraction of em | At 13 pt | At 11 pt |
|---|---|---|---|---|
| x-height | 1086 | 0.530 | 6.89 px | 5.83 px |
| Cap height | 1480 | 0.723 | 9.40 px | 7.95 px |
| Ascender (hhea) | 1980 | 0.967 | 12.57 px | 10.63 px |
| Descender (hhea) | −432 | −0.211 | −2.74 px | −2.32 px |
| Default line height | 2412 | 1.178 | 15.31 px | 12.96 px |

An x-height of 0.53 em is large; most text faces sit between 0.47 and 0.50, so Lucida Grande shows roughly a tenth more lowercase body at the same nominal size. That is the whole trick: at 13 pt it draws letters the size of a conventional 14 pt face inside a 16 px slot, which is how the menu bar and dialogs got more legible without getting taller. The 1.178 em natural line height also explains Apple's published pixel heights arithmetically — 11 pt × 1.178 = 12.96, exactly the "13 pixels" the 2000 document gives for the small system font (p. 11). The published 16 px for the 13 pt system font is that figure rounded up (15.31 → 16), matching the session's "definitely does not go over 16".

Baseline placement follows from the same ratios: ascender ÷ (ascender + descender) = 1980 ÷ 2412 = 0.82, so in a 16 px row the baseline lands about 13 px down with about 3 px of descender space below. The 2000 text-field specification corroborates the shape without stating it — a 22 px field exists "to accommodate the system font, which is 16 pixels high without including line spacing", leaving 3 px above and 3 px below (pp. 19–20).

The HIG also warns Lucida is wider: "Lucida is on average a little bit longer than charcoal or Chicago, so you might need to take care there", repeated in session 142 as a layout hazard for static text and text-heavy controls. The 69 px standard OK/Cancel width (2000, p. 15) reflects it.

Apple then stopped naming the font. Lucida Grande appears throughout 2000–2002, but the 2004 and 2005 editions contain the string zero times and instead insist on system constants: "Whenever your application specifies a font, use the system-defined constants … avoid naming a specific font and point size" (HIG 2002 p. 197). That decouples the system font from layouts. What actually replaced Lucida Grande is UNKNOWN from these sources — they all predate the change.

## 2. Type sizes in the interface

Point sizes become pixel heights through the 1.178 em line height. The published pixel values, which is what a reimplementation needs:

| Use | Face and size | Line box |
|---|---|---|
| Control labels (push button, pop-up, tab, checkbox) | Lucida Grande Regular 13 pt | 16 px |
| Menu items and menu titles | system font 13 pt | 16 px |
| Menu bar application title | Lucida Grande Bold 14 pt | — |
| Window title | 14 pt (WWDC 2000 session 142) | — |
| Small controls | Lucida Grande Regular 11 pt | 13 px |
| Label font (sliders, bevel-button labels) | Lucida Grande Regular 10 pt | — |
| Placard labels | 10 or 11 pt Lucida Grande Regular | 15 px control |
| List and table text | 12 pt Lucida Grande Regular permitted instead of system font | — |
| Document text (user content) | Application font, Lucida Grande Regular 13 pt | 16 px |

Sources by row: control text from HIG 2002 pp. 121, 126, 132, 139 and p. 145 ("Text: System font (13-point Lucida Grande Regular)"); menu bar title from the Application Menu Title section, "a maximum of 16 characters (128 pixels wide in 14-point Lucida Grande Bold)"; window title from WWDC 2000 session 142, "the window title is rendered in 14 points"; small controls from p. 121 ("For small push buttons, use the small system font", 17 px button); label font p. 132; placards p. 130; list text from HIG 2001 p. 189 and HIG 2002 p. 197, "For text in lists and tables, you can use 12-point Lucida Grande Regular instead of the system font"; document text from HIG 2001 p. 189, "If your application creates text documents, use the application font as the default for user-created content".

Two tensions worth recording. The HIG says the system font is used for "titles of document windows" (p. 197), implying 13 pt, while WWDC 2000 says 14 pt for the title bar; I could not resolve which governed the drawn title. And list text at 12 pt sits deliberately below the 13 pt system font — a reduction Apple allows for dense tabular content but never for control labels.

Emphasis is severely rationed: bold 13 pt appears in exactly two places in the entire interface — the application name in an About window and the message text in an alert (HIG 2001 p. 190, HIG 2002 p. 198). Every other emphasis is done with space or a separator.

## 3. The spacing system

There is a stated base unit, and it changed. The 2000 document is strictest: "In an effort to simplify the process of resizing and repositioning existing layouts, most values are based on a multiple of 4 pixels" and "All spacing between dialog elements involves a multiple of 4 pixels — 4, 8, 12, 16, 20, or 24 pixels" (p. 26). By June 2002 the unit had halved: "most values are based on a multiple of 2 pixels" and "All spacing between dialog elements involves a multiple of 2 pixels — 2, 4, 6, 8, and so on" (p. 149). Anyone rebuilding Aqua has to pick one; the 4 px grid is more characteristic of the era, the 2 px grid shipped longest.

The useful part is not the unit but the ladder, because the step size encodes relationship strength. The 2000 document publishes it as an explicit summary (pp. 27–28):

- **8 px** — between a control and its own text label; between a control and an identifying icon.
- **12 px** — horizontally between peer controls (push buttons, pop-up buttons, text fields); between text labels for groups; between subgroups; between a tab control and the top of the window.
- **16 px** — between the inside edge of a group box and its contents; between a group box edge and neighbouring group boxes; between primary groups of controls.
- **20 px** — between the bottom edge of a window and its controls; between groups of controls when no group box is used; between the baselines of stacked radio buttons and checkboxes.
- **24 px** — between the left or right window edge and its controls (2000 only; 20 px from 2002).

Related and unrelated groups are distinguished by distance alone. Apple's instruction is explicit and repeated in every edition: "Whenever possible, use additional space between controls to create groups of controls, rather than group boxes. Excessive use of group boxes creates visual clutter, as the user is distracted by too many lines and edges" (Adopting the Aqua Interface p. 26), and in 2002, "As much as possible, use additional space between controls to create groups of controls, rather than group boxes … Also use space or separator lines, rather than secondary group boxes, for subgroupings" (p. 151). A separator line sits 2 px to the right of its label and is base-aligned with the label text (p. 152). The ladder works because proximity is pre-attentive while a box is something the eye must trace: four group boxes ask the reader to parse four outlines before reading anything, whereas the same dialog with 8/16/20 px gaps reads itself. WWDC 2002 session 002 repeats the point — "we encourage the use of white space. We have margins in dialogues. We encourage spacing between groups of items or a single separator bar."

Two vertical rhythms are stated separately and are worth keeping distinct. Push buttons stack at least 10 px apart vertically and 12 px apart horizontally in 2000 (p. 27), while 2002 states 12 px for both and 8 px for small controls (pp. 121, 126). Text input fields need at least 10 px when stacked, 8 px for the small version (HIG 2002 p. 146).

The 2005 edition drops the multiple-of-N framing and states flat values for a preferences dialog: "Controls not in a group box or a tab view should be 14 pixels from the title bar. There should be a 20 pixel margin all the left side, right side, and bottom of a dialog. For full-size controls, leave 8 pixels of space between controls. Leave at least 12 pixels of space above and below separators. Leave at least 16 pixels of space between the bottom group of controls and the buttons" (p. 282). The between-controls gap has tightened to 8 px by Tiger while the window margin held at 20 px.

## 4. List and table rows

The row metric changed character between editions, because two different control families are being described. The 2000 document covers Carbon's data browser and gives a formula rather than a height: "List elements, including browser and table views in Interface Builder, should be vertically sized to show only full lines of text. If you use the default font, this works out to (number of lines x 16) + 4 pixels" (p. 20). One line at the 13 pt system font is therefore a 20 px row: 16 px of line box plus 2 px above and below.

The 2002 document switches to a baseline-to-baseline measure for scrolling lists and drops the font a point: "19 points baseline to baseline", "Text: 12 points", "Frame: 3 pixels wide" (pp. 146–147). The 3 px value is the list's bounding frame; cell-interior left and right padding for a list row are UNKNOWN — no edition states them, and the only comparable published inset is 9 px for pop-up menu item text (p. 126), which I would not transfer to a list.

Selection is drawn across the whole row, and this is stated rather than inferred: "In list and column views, selected items should be highlighted to the full column width or row height. In column view, the selected item has a dark highlight and the parent item has a lighter highlight. When a window becomes inactive, all selections inside it should become the lighter highlight color" (HIG 2004 p. 32; unchanged in 2005 p. 100). The inactive case is explained earlier: selected text in an active window uses the highlight colour the user chose in General preferences, and on deactivation "the text should remain highlighted, but in the secondary color, which is a percentage of the original highlight color" (HIG 2001, HIG 2002). The full-width rule exists because a partial-width highlight in a dense row makes it ambiguous which row is selected; the highlight has to align with the row's edges to read as a row.

Whether rows carried alternating background stripes is UNKNOWN: "alternating" appears in none of the five editions, and there is no guidance on the white/light banding that shipped in some 10.x list views. I did not infer a value.

## 5. Content margins inside a window

For a dialog containing a mix of controls, the inset from the window edge to the nearest control is 24 px left and right and 20 px at the bottom in 2000 (p. 26); 20 px left, right and bottom from 2002 (p. 150); and 20 px left, right and bottom with 14 px from the title bar in 2005 (p. 282). No edition gives a separate figure for where body text starts in a dialog — the text sits wherever the control it labels sits, using the 8 px label offset.

Document windows are the opposite case and the rule is stated as zero: "For most document windows that contain a single view (scrolling text or tables, for example), do not specify any space between the window edge and scroll bars (when using the Control Manager) or the frame of the view (in Interface Builder)" (Adopting the Aqua Interface p. 26; verbatim in HIG 2002 p. 151). The view and its scroll bar are flush; the frame of the view *is* the scroll bar.

Textured windows, introduced in 10.2, invert this because the bevel eats into the edge: "The beveled edge requires that elements such as lists and other view-type controls be inset at least 10 pixels" (HIG 2002 p. 72). So the numbers a reimplementation wants are 0 px for a standard document window, 20 px for a control dialog, and 10 px for a textured one. The inset of text *inside* a text view is UNKNOWN — the guidelines regulate the distance from window edge to view and stop there.

## 6. Text rendering

Anti-aliasing was mandatory, not aesthetic: "To have the Aqua look and feel, all user-visible text in your application should be anti-aliased. This can be achieved by using one of the system fonts listed. Carbon developers creating nonstandard interface elements with text or displaying any user-visible text are responsible for drawing their own anti-aliased text via the Appearance Manager DrawThemeTextBox functions or the Control Manager static text control. In Cocoa, all text is anti-aliased by default" (HIG 2002 p. 198; near-identical in HIG 2001 p. 190). WWDC 2001 session 111 puts it more bluntly: "Another thing on Mac OS X is the appearance of text. It's anti-aliased. It's anti-aliased everywhere."

The rule exists because of section 1: Lucida Grande is being asked to render 13 pt and 11 pt text, and at 11 pt the lowercase body is under 6 px tall. Unsmoothed, those shapes cannot hold. Anti-aliasing is what buys the extra point of size without the extra pixel of line box. The user-facing control is a global toggle, Option-Command-/ ("Turn smoothing on or off", HIG 2002 p. 178), so a reimplementation that cannot smooth should expect the metric to feel wrong rather than merely plainer.

Small text itself was discouraged. WWDC 2001 session 111 shows a dialog and says the text "is so small, it's hard to read on a 1024×768 display. What happens if I start running this application on my new iBook … I can't read it. So be very careful where you choose small text", adding that dialogs are transient and "could grow 25% or 30% and use the full-size system font". The same session forbids mixing sizes: "If you're using small controls, then use small labels. If you're using large controls, standard controls, use large system font. Because what this does, it looks incomplete."

### The rule about text and patterned backgrounds

This is the most useful thing in the whole body of material, and it is stated as a two-ground rule rather than as a prohibition.

> Windows in Mac OS X come up … come up with a white background. So you need to use theme backgrounds to get the striping, the pinstriping background that's common on Mac OS X. So windows on Mac OS X, dialogs, palettes, utility windows, you know, whatever, all the window types have a pinstripe background. Your application needs to have pinstriping on the background of your dialogs and your palette windows and utility windows. … Aqua controls, in fact, were designed to look best on a striped background.

and then, immediately after, the correction of a list that got it wrong:

> There's another thing. It might be a list. I'm not sure what this is. In fact, lists on Mac OS X have a white background. This one's got a striped background. This list is using non-standard font for the contents of the list. … So lists have a white background. The dialogue has a striped background. This is common. And that is where we have a duality in character for controls.

(WWDC 2001 session 111, John Geleynse.)

So Aqua has exactly two kinds of ground, and the choice is semantic, not decorative. Chrome — dialogs, palette windows, utility windows, toolbars, the placard strip — is pinstriped, and control labels may sit on it because a control's label is an object on the surface: one short line, anchored to a widget the eye is already looking at. Content — lists, tables, text views, document bodies — is opaque white, and any text the user reads as data must sit on that white. The error Apple was flagging is a *list* whose rows were drawn on stripes: pinstripes run horizontally at the same cadence as the rows, so they compete with the row rhythm and with the selection band, and a selected row stops reading as a contiguous object.

The sanctioned exception shows where the line is. Toolbars: "The icons sit on a striped background … There's text below the icon, anti-alias text of the system font" (same session). Bevel buttons in a toolbar carry a 10 pt label directly on stripes. That is allowed because the label is one short line under a 32 px icon, not a column of data. Where software creates striped area deliberately it uses a placard, "15 pixels high", with "either 10-point or 11-point Lucida Grande Regular" (HIG 2002 p. 130), and the 2002 index carries the entry "background, striped 130".

One honest caveat: no *written* Apple document I retrieved states this rule. The word "pinstripe" does not occur in the 2001, 2002, 2004 or 2005 HIG; the rule survives only in the WWDC transcript. The written guidelines regulated text through the font mappings and through "all user-visible text … should be anti-aliased", and left the ground implicit because in the 10.0–10.2 era the standard controls simply did the right thing. When the pinstripes went away is UNKNOWN from these sources: the 2004 and 2005 editions contain no discussion of window striping at all, which is consistent with removal but is not a citation.

## 7. Line length and leading for document text

UNKNOWN, and this is a real absence rather than a search failure. I searched all five editions for "line length", "measure", "leading", "line spacing" and "line-height". The only hit is the phrase "16 pixels high without including line spacing" describing the system font's box in a text field. Aqua's written guidelines never regulate measure for document text, never state a characters-per-line figure, and never state a leading multiple for bodies of prose.

What can be inferred, and should be labelled inference: the only leading the system states is the font's own natural line height, 1.178 em, which at the document font of 13 pt gives 15.31 px and which Apple rounded to 16 px for the interface. Interface text is set at roughly 1.23× the point size. Whether Apple meant that ratio extended to paragraphs is stated nowhere I could find. Any measure chosen for a document would be mine, not Aqua's.

## Numbers I could not verify

- **Mini system font point size.** Named in 2002 and used for utility-window labels and mini controls; described only by analogy to "9-point Geneva", never given a number.
- **Window title point size.** WWDC 2000 session 142 says 14 pt; the HIG says document window titles use the system font, which is 13 pt. Unresolved; the drawn title may have been bold 13 pt.
- **Cell padding inside a list or table row.** Only the 3 px list frame is published. The 9 px figure that does exist is for pop-up menu item text and should not be transferred.
- **Row height for a list.** The 2000 formula gives 20 px and the 2002 baseline-to-baseline gives 19 points for a different control family at a different size. I did not reconcile them into one number, because they are not the same control.
- **Alternating row striping** in list views.
- **Text inset inside a text view or document body.**
- **Content margin for a window that is neither a control dialog nor a scrolling document view** — the guidelines cover the two extremes and not the middle.
- **Line length and leading for document text** (section 7).
- **What replaced Lucida Grande, and when.** Outside the retrieved sources; the 2004 and 2005 editions had already stopped naming fonts entirely.
- **The date the pinstripe window background was removed.** Only inferable from the silence of the 2004 and 2005 editions.
