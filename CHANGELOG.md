# Changelog

All notable changes to thedeveco.org are recorded here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Dates are `YYYY-MM-DD`.

**Decisions belong here too, not only shipped work.** Anything in `LOCK.md`
that changes gets an entry naming what changed and why. A locked decision that
moves without an entry is drift, and the correct response to drift is to revert
it and raise the decision on its own.

---

## [Unreleased]

### Added

- **2026-07-23, bootstrap.** Repository bootstrapped for devEco Foundation.
  Documentation, configuration, licensing, and the contributor pack. No site
  code, no HTML, and no CSS: the site ships separately.

  - Bible files: `CLAUDE.md`, `README.md`, `ROADMAP.md`, `CHANGELOG.md`.
  - `LOCK.md`, recording the eight decisions that cannot change without an
    explicit decision recorded here.
  - `RAMPUP.md` and `HANDOFF.md`, the session continuity pair, at 3,000 and
    4,000 character hard caps respectively.
  - `CONTRIBUTING.md`, DCO sign off, no CLA.
  - `LICENSE` (MIT, code) and `LICENSE-CONTENT` (CC BY 4.0, content), with the
    split stated at the top of `README.md`.
  - `prompts/ARCHITECT-RAMPUP.md` and `prompts/EXECUTOR-TEMPLATE.md`,
    documenting this project's AI assisted contribution workflow in public.
  - `docs/BRAND.md` with the full three tier token set and the contrast table
    verified 2026-07-23.
  - `docs/ACCESSIBILITY.md`, targeting WCAG 2.2 level AA.
  - `docs/LEGAL-PLAYBOOK.md`, including the consent architecture specified and
    implemented by nothing.
  - `docs/LAUNCH-CHECKLIST.md`.
  - `.github/workflows/deploy.yml`, deploying to GitHub Pages on merge to
    `main`, read only by default, all actions pinned to full commit SHAs.
  - `.gitignore`.

### Decisions recorded

- **Tier 3 component tokens defined.** The bootstrap source supplied tier 1
  primitives and tier 2 semantic tokens but not tier 3, while also requiring
  three tiers from day one. Tier 3 was derived structurally in `docs/BRAND.md`:
  every value aliases a tier 2 token, no new colour was introduced, and no
  contrast pair changed. Expected to grow in the next phase.

- **Backstop review date added to decision D1.** The static site generator
  decision fires on seven pages or the first repeating content type. A backstop
  review date of 2027-01-23 was added so that the decision cannot be deferred
  indefinitely by the triggers simply never firing. See `ROADMAP.md`.

- **`.github/workflows/checks.yml` added beyond the original manifest.** A pull
  request check workflow running on `pull_request`, never
  `pull_request_target`, with read only permissions. It enforces the em dash and
  en dash rule, directory URLs only, no build step or dependency manifests,
  never `outline: none`, and no third party embeds. Several of these are
  absolute rules that were otherwise enforced by nothing.

- **Deploy guard added.** `deploy.yml` skips publishing while there is no
  `index.html` at the repository root, so the repository is safe to enable
  Pages on before the site exists. The guard is expected to be removed once the
  site has shipped.

- **Open questions 6 and 7 resolved.** Google's documented "good" LCP threshold
  is 2.5 seconds at the 75th percentile, confirmed against web.dev on
  2026-07-23; the claimed March 2026 tightening to 2.0s is not in Google's
  documentation. The internal 2.0s budget stays as a deliberate margin. GitHub
  Pages does not support custom HTTP response headers, confirmed against
  GitHub's own community discussions on 2026-07-23. Both resolutions are
  recorded in `ROADMAP.md` and reflected in `LOCK.md` items 5 and 8.

### Known open items

Eight open questions are carried in `ROADMAP.md`. Two are resolved above. Of
the remaining six, two are blocking: which entity receives Patreon funds
(blocks the Patreon ecosystem entry) and the devAnon and devOSH copy (blocks
the site build).

---

## Format notes

Each entry names the date, what shipped, and anything discovered while shipping
it. Post merge follow ups get written down here at the time, because a follow
up that lives only in someone's memory is a follow up that does not happen.
