# Accessibility

**Target: WCAG 2.2, level AA.**

Locked. See LOCK.md item 6.

This is a commitment about the built site, not an aspiration. A pull request
that ships a page failing a level AA criterion is a pull request that gets
rejected, and "we will fix it in a follow up" is not an accepted answer for
accessibility the way it sometimes is for polish.

This document covers the target, the criteria most likely to be missed here,
the testing method, and what ships as a public statement.

---

## Why 2.2 and not 2.1

WCAG 2.2 is the current recommendation. A team carrying a 2.1 habit will pass
2.1 and quietly miss the additions, because the additions are the ones nobody
has muscle memory for yet. The three below are the ones that actually apply to
a five page static site with no forms and no authentication. The rest of the
2.2 additions concern authentication, drag operations, and redundant entry,
none of which exist here yet.

### 2.4.11 Focus Not Obscured (Minimum), AA

When an element receives keyboard focus, it must not be **entirely** hidden by
author created content.

What causes failures here:

- A sticky or fixed header. Tabbing to a link just above the fold scrolls it
  under the header, and the focus ring is invisible.
- A cookie banner or overlay. This site has neither, and that is not an
  accident.

The mitigation, if a sticky header ever ships: `scroll-padding-top` on the root
element, set to at least the header height plus the focus ring offset. Test by
tabbing through every page from the top, at 320px width and at 1440px.

Note the interaction with the focus ring in `docs/BRAND.md`: the ring uses a
2px `outline-offset` plus a 2px inner `box-shadow`, so the element needs about
5px of clear space around it, not zero.

### 2.5.8 Target Size (Minimum), AA

Interactive targets are at least **24 by 24 CSS pixels**, or spaced so that a
24px diameter circle centred on each target does not overlap the circle of any
other target.

Exceptions that apply here: inline links inside a sentence are exempt, and so
is anything whose size is determined by the user agent.

What causes failures here:

- Footer link lists set at a small font size with tight line height. This is
  the most likely failure on this site.
- Social icons in a row.
- A navigation bar that collapses at narrow widths and packs items together.

Practical rule for this codebase: any standalone link or button gets a minimum
hit area of 24px via padding, even when the text is shorter than that.

### 3.2.6 Consistent Help, A

If a help mechanism appears on multiple pages, it appears in the same relative
order on each of them.

On this site the help mechanism is the contact route. Whatever `/contact/`
exposes, and wherever it sits in the footer, it sits in the same place on all
five pages. Do not move it on one page for layout reasons.

---

## The criteria most at risk on this specific site

These are ordinary AA criteria, not 2.2 additions, but they are where a small
static site actually fails.

**1.4.3 Contrast (Minimum) and 1.4.11 Non-text Contrast.** Handled by the token
set. The full computed table is in `docs/BRAND.md` and it is locked. The trap
is `--color-border-hairline`, which measures 1.23 against the surface: fine for
decoration, not fine for anything that identifies a component. See the border
rule in `docs/BRAND.md`.

**2.4.7 Focus Visible.** Handled by the mandatory two tone ring. A single
colour ring fails on this palette. **Never set `outline: none` or
`outline: 0`.** This is checked automatically on every pull request.

**1.4.4 Resize Text and 1.4.10 Reflow.** No horizontal scrolling at 320px CSS
width, and content remains usable at 400% zoom. Use relative units. The 68ch
measure cap helps here rather than hurting.

**1.3.1 Info and Relationships.** One `<h1>` per page. Heading levels descend
without skipping. Lists are marked up as lists. Landmarks are real elements
(`<header>`, `<nav>`, `<main>`, `<footer>`), not divs with roles.

**2.4.1 Bypass Blocks.** A skip link to `<main>`. It may be visually hidden
until focused, and when focused it must be visible and must satisfy 2.4.11.

**2.4.4 Link Purpose (In Context).** No "click here", no "read more" repeated
five times on the initiatives page. This matters most in the ecosystem list,
where several entries will have similar shapes.

**3.1.1 Language of Page.** `<html lang="en">`. Trivial, and it is the single
most commonly missed criterion on small sites.

**1.1.1 Non-text Content.** Every image has an `alt` attribute. Decorative
images get `alt=""`, not a missing attribute and not a filename.

**2.3.3 Animation from Interactions (AAA, adopted anyway).** Respect
`prefers-reduced-motion`. There is very little motion here by design, so
honouring it costs nothing.

---

## Testing method

Automated tooling catches roughly a third of real issues. The manual pass is
not optional and it is not a formality.

### Every pull request that touches markup or CSS

Automated, in `.github/workflows/checks.yml`:

- `outline: none` and `outline: 0` are rejected outright.
- Third party embeds are rejected outright.

Manual, by the author, before requesting review:

1. **Keyboard only pass.** Unplug the mouse. Tab through the whole page. Every
   interactive element is reachable, the focus ring is visible on every one of
   them, the order matches the visual order, and nothing traps focus.
2. **320px width.** No horizontal scroll. Nothing clipped.
3. **400% zoom.** Content still readable and usable.
4. **Headings outline.** Read the heading structure alone and check it makes
   sense as an outline.

### Before launch, and after any structural change

1. **axe DevTools** or the Chrome Lighthouse accessibility audit on all five
   pages. Zero violations, not "zero critical violations".
2. **Screen reader smoke test**, one desktop and one mobile. VoiceOver on macOS
   with Safari, and either NVDA with Firefox on Windows or VoiceOver on iOS.
   Navigate by heading, by landmark, and by link. The page should be
   comprehensible without sight.
3. **Contrast recomputation.** Only needed if a token value changed, and if one
   did, the whole table in `docs/BRAND.md` gets recomputed and redated.
4. **Windows High Contrast Mode / forced colors.** Confirm the focus indicator
   survives. Two tone rings can collapse under forced colors, so this needs an
   actual look rather than an assumption.

Record the result in `docs/LAUNCH-CHECKLIST.md`.

---

## The public accessibility statement

A short accessibility statement ships at launch as part of the policy pack. It
is page copy, so it is written in PR #2, not here.

It must state:

- The target, WCAG 2.2 level AA.
- The current conformance status, honestly. If something does not conform, say
  so and say when it will.
- How to report a problem, with a route that actually reaches a person.
- The date it was last reviewed.

Do not publish a statement claiming full conformance before the pre launch
testing above has actually been run. An untested conformance claim is a false
statement, and on a site whose entire premise is high integrity it is a
self inflicted wound.

Nothing in this document is legal advice. Accessibility law varies by
jurisdiction, and the statement carries a counsel review marker like every
other legal assertion in this repository. See `docs/LEGAL-PLAYBOOK.md`.

---

## What accessibility work is not blocked on

Entity formation blocks a lot of things in this project. It does not block any
of this. All of it can be done now, and all of it gets cheaper the earlier it
is done.
