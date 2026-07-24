# HANDOFF.md

State as of **2026-07-23**. Overwritten in full every session. Hard cap 4,000
characters, target 3,600. Do not append to it.

## What just shipped

Repository bootstrap. Documentation, configuration, licensing, and the
contributor pack. **No site code, no HTML, no CSS.** Branch
`chore/bootstrap-repo`.

Every file in the bootstrap manifest exists and is populated.

## What is next

**PR #2, the site.** Five pages, plain HTML and CSS, directory URLs, three tier
tokens, two tone focus ring, meta CSP first in `<head>`, meta referrer policy,
self hosted fonts. Acceptance criteria are in `ROADMAP.md`, phase 1.

**Blocked on:** devAnon and devOSH copy. Nothing has been supplied for either
initiative. Everything else in phase 1 can proceed without it, so the block is
partial. See `ROADMAP.md`, open question 8.

## Judgement calls made this session

Flagged so the next session reads them as decisions, not accidents. All four
are recorded in `CHANGELOG.md`.

1. **Tier 3 component tokens were derived**, in `docs/BRAND.md`. The source
   supplied tiers 1 and 2 but required three tiers. Every value aliases a tier
   2 token, no new colour, no contrast pair changed. Expected to grow in PR #2.
2. **`.github/workflows/checks.yml` was added** beyond the original manifest.
   Runs on `pull_request`, read only. Enforces the dash rule, directory URLs,
   no build step, never `outline: none`, no third party embeds.
3. **`deploy.yml` has a guard job** that skips publishing while there is no
   `index.html`. Remove it once the site has shipped.
4. **Decision D1 got a backstop review date, 2027-01-23**, so the generator
   decision cannot be deferred forever by its triggers never firing.

## Things that will trip you up

- **`CLAUDE.md` is at 15,153 of its 16,000 character ceiling.** Adding a
  section means trimming one. Push detail into `docs/` rather than growing it.
- **Do not enable GitHub Pages yet.** Wait for PR #2. The deploy guard makes
  enabling early harmless, but there is no reason to.
- **`CNAME` was deliberately not created.** The domain handover is unresolved.
  See open question 2.
- **The type scale in `docs/BRAND.md` is deliberately undefined.** It was not
  supplied and was not invented. Set it in PR #2. There is a worked example
  prompt for exactly this in `prompts/EXECUTOR-TEMPLATE.md`.
- **Font metric override values must be measured**, not copied from a blog
  post. Four files, latin subset WOFF2, each under 30KB.
- **The Patreon entry is hard gated** on a real `operator` value. Not
  `unverified`. See open question 5.

## Open questions

Eight carried in `ROADMAP.md`. Two resolved this session, both externally
verified on 2026-07-23:

- **6, LCP threshold.** Google's documented threshold is 2.5s at p75. The
  claimed 2.0s tightening is not in Google's documentation. The internal 2.0s
  budget stays as a deliberate margin.
- **7, GitHub Pages headers.** Confirmed unsettable. No `_headers`, no
  `.htaccess`, no dashboard setting. Meta tag CSP is the only route and
  `frame-ancestors` is ignored in it. Accepted gap, trigger is decision D2.

Six remain open. Two of those block work: **5** (which entity receives Patreon
funds) and **8** (initiative copy). The other four are all downstream of entity
formation, which has not started and has no timeline.

## Verification status

The em dash and en dash check returns `clean`, and the checker was proved
against a scratch file before being trusted. Contrast table independently
recomputed and matches to two decimal places on all thirteen pairs plus the
focus ring figures.
