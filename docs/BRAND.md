# Brand

The visual system for thedeveco.org.

The token values and the contrast table in this file are locked. See LOCK.md
item 3. Nothing here changes without recomputing the table and recording the
decision in CHANGELOG.md.

---

## The idea

Civic. A sibling of devEco.io, not a clone, and clearly not devEco Consulting.

The type spine carries over from devEco.io so that the two sites read as
family. The civic shift is delivered entirely through three levers:

1. **Palette depth.** Deeper inks and a more restrained accent.
2. **Reduced radius.** A single 4px step, tighter than devEco.io.
3. **Increased whitespace.** Generous vertical rhythm, a capped measure.

No gradients. No glow. No soft shadows beyond a single subtle elevation step.

**Considered and rejected:** swapping the body face to a serif for editorial
gravity. It reads well in isolation and it breaks the sibling relationship with
devEco.io, which is the thing that must be preserved.

---

## The three tiers

Primitives, then semantic tokens, then component tokens.

**Components never reference a primitive directly.** A component that reaches
past the semantic tier is a component that has to be rewritten by hand when the
palette moves. Keeping the discipline is what makes dark mode a token remap
later rather than a rebuild, and it is why this is locked rather than
suggested.

The direction of reference is always one way:

```
tier 3 component  -->  tier 2 semantic  -->  tier 1 primitive
```

Never the reverse, and never a hop across a tier.

---

## Tier 1, primitives

Raw values. These are the only place a hex code appears in the codebase.

```css
--c-paper:    #FBFAF8;
--c-white:    #FFFFFF;
--c-sunken:   #EFF5F3;
--c-ink-900:  #0E1F1D;
--c-ink-700:  #1E3B37;
--c-ink-500:  #3C5F5A;
--c-teal-700: #11574E;
--c-teal-600: #17705F;
--c-sand-700: #8A5D14;
--c-sand-100: #F6ECD9;
--c-grey-600: #5C625F;
--c-grey-200: #E2E4E1;
```

`--c-teal-600` is defined and currently unused. It is held for the dark mode
remap. Do not delete it and do not press it into service to avoid defining a
new token, because it has a job waiting.

---

## Tier 2, semantic

What a colour means, independent of what it is.

```css
--color-surface:         var(--c-paper);
--color-surface-raised:  var(--c-white);
--color-surface-sunken:  var(--c-sunken);
--color-surface-inverse: var(--c-ink-900);
--color-text:            var(--c-ink-900);
--color-text-muted:      var(--c-grey-600);
--color-text-inverse:    var(--c-white);
--color-accent:          var(--c-teal-700);
--color-accent-hover:    var(--c-ink-700);
--color-link:            var(--c-teal-700);
--color-highlight:       var(--c-sand-700);
--color-highlight-wash:  var(--c-sand-100);
--color-border-hairline: var(--c-grey-200);
--color-border-strong:   var(--c-ink-500);
--color-focus-outer:     var(--c-ink-900);
--color-focus-inner:     var(--c-paper);
```

---

## Tier 3, component

Set during bootstrap on 2026-07-23. Every value here aliases a tier 2 token and
nothing else, which is what keeps the tier discipline mechanical rather than a
matter of care.

This tier was not supplied by the bootstrap seed prompt. It was derived to
satisfy the three tier requirement in LOCK.md item 3, and the derivation is
purely structural: no new colour was introduced and no contrast pair changed.
It is the tier most likely to grow in PR #2 as real components appear. Growing
it is expected. Reaching past tier 2 while growing it is not.

```css
/* Site chrome */
--nav-bg:            var(--color-surface);
--nav-text:          var(--color-text);
--nav-text-active:   var(--color-accent);
--nav-border:        var(--color-border-hairline);

--footer-bg:         var(--color-surface-sunken);
--footer-text:       var(--color-text);
--footer-text-muted: var(--color-text-muted);
--footer-link:       var(--color-link);
--footer-border:     var(--color-border-hairline);

/* Content */
--card-bg:           var(--color-surface-raised);
--card-text:         var(--color-text);
--card-text-muted:   var(--color-text-muted);
--card-border:       var(--color-border-strong);
--card-radius:       var(--radius);

--link-color:        var(--color-link);
--link-color-hover:  var(--color-accent-hover);

--button-bg:         var(--color-accent);
--button-text:       var(--color-text-inverse);
--button-bg-hover:   var(--color-accent-hover);
--button-radius:     var(--radius);

--tag-bg:            var(--color-highlight-wash);
--tag-text:          var(--color-highlight);
--tag-radius:        var(--radius);

/* State */
--focus-ring-outer:  var(--color-focus-outer);
--focus-ring-inner:  var(--color-focus-inner);
```

`--card-border` deliberately aliases `--color-border-strong` rather than the
hairline. A card on this site is a link target, which makes its boundary
meaningful rather than decorative. See "The border rule" below.

---

## Contrast, computed and verified 2026-07-23

Every pair below was calculated, not asserted, using the WCAG 2.x relative
luminance formula. The figures were computed twice on 2026-07-23 by two
independent runs and agree to two decimal places on every row.

Do not change a token value without recomputing this entire table and updating
the date in this heading.

| Pair | Ratio | Required | Result |
|---|---|---|---|
| text on surface | 16.34 | 4.5 | pass |
| text on raised | 17.04 | 4.5 | pass |
| muted text on surface | 5.98 | 4.5 | pass |
| muted text on raised | 6.24 | 4.5 | pass |
| link on surface | 8.06 | 4.5 | pass |
| link on sunken | 7.62 | 4.5 | pass |
| inverse text on accent | 8.41 | 4.5 | pass |
| inverse text on inverse surface | 17.04 | 4.5 | pass |
| text on sunken | 15.44 | 4.5 | pass |
| highlight as text on surface | 5.51 | 4.5 | pass |
| highlight as text on wash | 4.90 | 4.5 | pass |
| strong border on surface | 6.76 | 3.0 | pass |
| accent as UI on surface | 8.06 | 3.0 | pass |

Supplementary pairs, computed 2026-07-23 for the tier 3 tokens above:

| Pair | Ratio | Required | Result |
|---|---|---|---|
| inverse text on accent-hover | 12.10 | 4.5 | pass |
| accent on raised | 8.41 | 4.5 | pass |
| muted text on sunken | 5.65 | 4.5 | pass |
| accent-hover as UI on surface | 11.60 | 3.0 | pass |

The formula, for anyone recomputing:

```
channel c in 0..255:  s = c / 255
                      linear = s / 12.92            if s <= 0.03928
                               ((s + 0.055) / 1.055) ^ 2.4   otherwise
luminance L = 0.2126 * R + 0.7152 * G + 0.0722 * B
ratio = (max(L1, L2) + 0.05) / (min(L1, L2) + 0.05)
```

---

## The focus indicator, two tone, mandatory

A single colour focus ring **fails** on this palette. Sand against the accent
measures 1.46 and against ink measures 2.97, both under the 3.0 floor. There is
no single colour that clears on every surface here, so the ring uses two.

```css
:focus-visible {
  outline: 3px solid var(--color-focus-outer);
  outline-offset: 2px;
  box-shadow: 0 0 0 2px var(--color-focus-inner);
}
```

Verified across every defined surface on 2026-07-23. At least one of the two
rings clears 3:1 everywhere:

| Surface | Outer ring (ink 900) | Inner ring (paper) | Best | Result |
|---|---|---|---|---|
| surface, paper | 16.34 | 1.00 | 16.34 | pass |
| surface-raised, white | 17.04 | 1.04 | 17.04 | pass |
| surface-sunken | 15.44 | 1.06 | 15.44 | pass |
| surface-inverse, ink 900 | 1.00 | 16.34 | 16.34 | pass |
| accent, teal 700 | 2.03 | 8.06 | 8.06 | pass |
| accent-hover, ink 700 | 1.41 | 11.60 | 11.60 | pass |
| highlight, sand 700 | 2.97 | 5.51 | 5.51 | pass |
| highlight-wash, sand 100 | 14.54 | 1.12 | 14.54 | pass |

Read the table this way: on light surfaces the outer ring carries the
indicator, and on dark or saturated surfaces the inner ring does. Removing
either one breaks half the site.

**Never set `outline: none` or `outline: 0` anywhere in this codebase.** It is
in the do-not-touch section of CLAUDE.md and it is checked on every pull
request by `.github/workflows/checks.yml`.

Related: WCAG 2.2 adds 2.4.11 Focus Not Obscured (Minimum). The 2px offset and
the ring both need clear space, so nothing may cover a focused element. This is
what rules out a sticky header without careful scroll padding.

---

## The border rule

`--color-border-hairline` measures 1.23 against the surface. That is fine for
decoration and **not** fine for anything that identifies a component.

- **Decorative boundary**, such as a rule between footer sections: hairline is
  correct.
- **Meaningful boundary**, such as a card that is itself a link target: use
  `--color-border-strong`, or identify the component by something other than
  its border (a surface change, a heading, spacing).

The failure mode this prevents is a card that only a sighted user with good
contrast perception can tell is a card.

---

## Type

Headings: **Poppins 600**.
Body: **Nunito 400**, bold **700**.

Self hosted as a latin subset WOFF2 in `/assets/fonts/`, taken from the
`@fontsource` package files. Four files, and only four:

- Poppins 400
- Poppins 600
- Nunito 400
- Nunito 700

Rules:

- Verify each file is under 30KB. If one is not, the subset is wrong.
- `font-display: swap` on every face.
- A metric matched system fallback stack, implemented with `@font-face`
  descriptors (`size-adjust`, `ascent-override`, `descent-override`,
  `line-gap-override`) against a named local fallback. The override values must
  be **measured** against the actual font files in PR #2. Do not copy values
  from a blog post and do not guess them.
- Fonts are loaded from this origin. Never from a third party CDN at runtime.
  That would be a third party request, which the site does not make.

**If the font files cannot be obtained cleanly, ship the system stack and open
an issue.** Do not add a build step to solve it. Do not fetch at runtime to
solve it. A system stack site that loads is better than a bespoke site that
compromises the two locked decisions in LOCK.md items 4 and 7.

### The type scale

Set in PR #2 and implemented in `assets/css/site.css`. Sizes and line heights
are a flat scale that components reference directly, which is the flat half of
the decision recorded in CHANGELOG.md (the three tier rule governs colour, not
these). No token value changed when this was set, so the contrast table above
and its verification date are untouched.

**Font stacks.** Two separate tokens, currently holding the same system stack,
so that the later font unit swaps two values rather than editing selectors. The
real faces (Poppins and Nunito) arrive with measured metric overrides.

```css
--font-heading: ui-sans-serif, system-ui, -apple-system, "Segoe UI", Roboto,
                "Helvetica Neue", Arial, sans-serif;
--font-body:    ui-sans-serif, system-ui, -apple-system, "Segoe UI", Roboto,
                "Helvetica Neue", Arial, sans-serif;
```

**Sizes.** Expressed in `rem`, never `px`. The two heading extremes use
`clamp()` so they scale with the viewport without a media query.

```css
--text-sm:   0.875rem;
--text-base: 1.0625rem;
--text-lg:   1.1875rem;
--text-h4:   1.125rem;
--text-h3:   1.375rem;
--text-h2:   clamp(1.5rem, 1.15rem + 1.4vw, 1.875rem);
--text-h1:   clamp(2rem, 1.4rem + 2.6vw, 2.75rem);
```

**Line heights.**

```css
--leading-tight:   1.15;
--leading-heading: 1.25;
--leading-body:    1.6;
```

Applied: `--leading-tight` on `h1`, `--leading-heading` on `h2` through `h4`,
and `--leading-body` on body copy. Every heading size is set through a token,
so no literal size appears in a selector.

---

## Spacing, radius, and measure

A 4px base scale.

```css
--space-1:  0.25rem;  /*   4px */
--space-2:  0.5rem;   /*   8px */
--space-3:  0.75rem;  /*  12px */
--space-4:  1rem;     /*  16px */
--space-5:  1.5rem;   /*  24px */
--space-6:  2rem;     /*  32px */
--space-7:  3rem;     /*  48px */
--space-8:  4rem;     /*  64px */
--space-9:  6rem;     /*  96px */
--space-10: 8rem;     /* 128px */

--radius: 4px;
--measure: 68ch;
```

- **Radius is a single small step.** One value, 4px, deliberately tighter than
  devEco.io. There is no large radius and there is no pill. If something needs
  a second radius, that is a brand decision, not a component decision.
- **Section spacing is at least 4rem** (`--space-8`). Generous vertical rhythm
  is one of the three levers that carries the civic shift, so it is not the
  first thing to trim when a page feels long.
- **The measure is capped at 68ch.** Body copy does not run wider.

**Elevation:** a single subtle step, and only one. No stacked shadow scale.

---

## Dark mode

**Reserved. Do not build it.**

The semantic tier is what makes this a token remap rather than a rewrite: a
dark theme redefines tier 2 against different primitives and tiers 1 and 3 stay
where they are. That is the entire reason the tier discipline is locked.

When it is built, the contrast table above gets recomputed in full for the dark
palette, and both tables live in this file.

---

## Naming

Lowercase `dev` plus a capitalised token. devEco, devAnon, devOSH.

Never `DevEco`. Never `deveco` in prose. The lowercase form appears only inside
domain names and identifiers where the medium requires it, such as
`thedeveco.org` and `github.com/thedeveco`.

---

## Voice

Plain, direct, and unmarketed. No growth language. No hype. No exclamation
points.

"High integrity" is load bearing, not decoration. It is a claim about how the
communities are run, and copy that uses it without meaning it undermines the
one thing the site is for.

The canonical mission line, used verbatim wherever the mission appears:

> devEco Foundation is an ecosystem of high integrity communities, governed by
> open source principles. Built by developers, for developers.
