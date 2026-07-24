# HANDOFF.md

State as of **2026-07-23**. Overwritten in full every session. Hard cap 4,000
characters, target 3,600. Do not append to it.

## What just shipped

The first site code, branch `feat/site-shell-and-home`. A shared page shell on
the home page and a custom 404, over a single stylesheet.

- `index.html` and `404.html`. Meta CSP first in `<head>`, charset second and
  inside the first 1024 bytes (measured at byte 401), meta referrer policy, a
  skip link first in the tab order, the two tone focus ring, real landmarks,
  and directory URL nav. Home carries `aria-current="page"`, 404 carries none.
- `assets/css/site.css`. The full three tier token set (hex only in tier 1,
  `var(--c-)` only in tier 2), the flat spacing, radius, and measure scale, and
  the newly defined type scale. Two skip link tier 3 tokens added.
- `docs/BRAND.md`, Type section: the "Not yet defined" paragraph replaced with
  the type scale.

Zero third party requests, zero JavaScript, zero cookies. Three
`COUNSEL-REVIEW` markers across the two pages.

## Fonts

**System font stack at launch.** No `@font-face`, no font files, no CDN. The
real faces, Poppins and Nunito, arrive in a later unit with measured metric
overrides. `--font-heading` and `--font-body` are two separate tokens holding
the same value, so that unit swaps two values rather than editing selectors.

## Decisions recorded this session

Four, all in `CHANGELOG.md`, none edits `LOCK.md`:

1. The three tier rule governs colour only. Radius, spacing, measure, and type
   are a flat scale referenced directly.
2. The type scale is defined. No token value changed, so the contrast table is
   untouched.
3. `404.html` ships. An error document, not a page in the URL map, so it does
   not count toward the D1 seven page trigger.
4. No `CNAME` file. The Actions publishing source ignores a committed one.

**`LOCK.md` and `docs/LAUNCH-CHECKLIST.md` still carry the superseded text.**
The item 3 wording and the CNAME line are corrected in a dedicated docs pull
request, so that no locked decision moves inside feature work.

## What is next

**The four inner pages.** `/mission/`, `/initiatives/`, `/ecosystem/`, and
`/contact/` are linked from the nav on both pages but do not exist yet, so those
links return 404 until the next unit builds them. Directory URLs, so each is an
`index.html` in its own directory.

**Still blocked on:** devAnon and devOSH copy for `/initiatives/`, open question
8. The Patreon entry is still hard gated on a real `operator` value, open
question 5.

**`/privacy/` and `/accessibility/` are now planned as real URLs**, the policy
pack. They are not in the `LOCK.md` item 1 built list yet. The five built pages
plus these two reach seven pages, which fires decision D1, so track it.

## Things that will trip you up

- **`CLAUDE.md` is at 15,153 of its 16,000 character ceiling.** Adding a section
  means trimming one. Push detail into `docs/`.
- **Do not enable GitHub Pages until this merges.** `index.html` now exists, so
  the deploy guard in `deploy.yml` can be removed once the site has shipped.
- The em dash and en dash check returns `clean`, proved against a scratch file.
