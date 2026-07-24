# HANDOFF.md

State as of **2026-07-23**. Overwritten in full every session. Hard cap 4,000
characters, target 3,600. Do not append to it.

## What just shipped

Branch `feat/privacy-and-accessibility`. The policy pack is complete.
`/privacy/` and `/accessibility/` ship as directory URLs, each an `index.html`
reusing the page shell unchanged. The site is now six pages.

- `privacy/index.html`. Collects nothing. The host records GitHub Pages request
  logs including IP address, one processor, one row, matching
  `docs/LEGAL-PLAYBOOK.md` rule 3.
- `accessibility/index.html`. Targets WCAG 2.2 AA and does **not** claim
  conformance, because the pre launch testing pass has not been run.
- Footer navigation grew from four links to six on every page, adding Privacy
  and Accessibility after Ecosystem. Contact stays first, the WCAG 3.2.6 help
  mechanism. Header and footer are byte identical across all six HTML files.
- No stylesheet change: `.footer-nav` and `.action-link` already carried six
  links and a standalone link at the 24 CSS pixel target size.

Eleven `COUNSEL-REVIEW` markers now: one home body, two mission body, one each
on the two policy bodies, six footers. Zero third party requests, zero
JavaScript, zero cookies.

## Decisions recorded this session

In `CHANGELOG.md`: two real policy URLs rather than anchored `/contact/`
sections; one whole page counsel marker per policy page rather than one per
sentence; the accessibility statement ships without a conformance claim.

## What is next

`/initiatives/` and `/ecosystem/` are the only remaining 404s in the primary
nav.

- `/initiatives/` is blocked on `ROADMAP.md` open question 8: no devAnon or
  devOSH copy has been supplied.
- `/ecosystem/` waits on the nine entry URLs. Patreon is dropped from launch
  and added later, additively, rather than shipped with an unresolved
  `operator`, open question 5. The other eight are safe as `unverified`.

The accessibility statement must be updated with a verified status, naming
anything that does not conform, in the launch pass unit.

## The deferred docs pull request

It now owes four edits, none of which belong in feature work:

1. `LOCK.md` item 1 gains `/privacy/` and `/accessibility/`.
2. `LOCK.md` item 7, the D1 page trigger raised from seven to nine.
3. `LOCK.md` item 3, the contrast count and tier wording.
4. `docs/LAUNCH-CHECKLIST.md` `CNAME` line, which is wrong because an Actions
   publishing source ignores a committed `CNAME`.

## Things that will trip you up

- **The shell exists in six copies**, since there is no build step. Only the
  drift check keeps the header and footer aligned. Change the shell in its own
  PR, against all six pages, never inside feature work.
- **The deploy guard in `deploy.yml` is kept, not removed**, until the site has
  actually shipped to Pages.
- **`.github/workflows/checks.yml` needs hardening before any font or image
  lands.** The dash check reads every file as text, binaries included, so a
  WOFF2 or a PNG will make it noisy or slow. Scope it to text files first.
- **GitHub pull request numbers are offset by one** from the "PR #1" and
  "PR #2" language in the docs. The docs' "PR #1" went in as direct commits, so
  the shell shipped as GitHub PR #1, mission and contact as PR #2, and this
  policy pack is GitHub PR #3.
- The dash check returns `clean`, and the header and footer drift check reads
  `match` on all twelve lines.
