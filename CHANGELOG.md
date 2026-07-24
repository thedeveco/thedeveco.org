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

- **2026-07-23, the privacy notice and the accessibility statement.**
  `/privacy/` and `/accessibility/` ship as directory URLs, each an
  `index.html` in its own directory, reusing the page shell without modifying
  it. The footer navigation grew from four links to six on every page, adding
  Privacy and Accessibility after Ecosystem, and Contact stays first as the
  WCAG 3.2.6 help mechanism. The accessibility statement ships without a
  conformance claim, stating the target and what has actually been tested so
  far, because the pre launch testing pass has not been run. No stylesheet rule
  was added: the existing `.footer-nav` and `.action-link` rules already carry
  six links and a standalone link at the 24 CSS pixel target size. No token
  value changed and no locked decision moved. Zero third party requests, zero
  JavaScript, zero cookies.

- **2026-07-23, the mission and contact pages.** `/mission/` and `/contact/`
  ship as directory URLs, each an `index.html` in its own directory, reusing
  the page shell from the previous unit without modifying it. Two of the four
  inner navigation links now resolve. `/initiatives/` and `/ecosystem/` still
  return 404 and ship next. One stylesheet rule was added, `.action-link`,
  giving a standalone content link a 24 CSS pixel minimum hit area through
  `inline-block` and vertical padding drawn from the flat spacing scale. No
  token value changed and no locked decision moved. Zero third party requests,
  zero JavaScript, zero cookies.

- **2026-07-23, the site shell, the stylesheet, and the home page.** The first
  site code. A shared page shell renders on the home page and a custom 404, over
  a single stylesheet carrying the full three tier token set and the newly
  defined type scale. Four files carry the change: `index.html`, `404.html`, and
  `assets/css/site.css` are new, and `docs/BRAND.md` gains the type scale. Plain
  HTML and CSS, no build step, no JavaScript, and no third party requests. The
  site uses a system font stack at launch, with no `@font-face` and no font
  files. Poppins and Nunito arrive in a later unit with measured metric
  overrides.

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

- **The policy pack ships at two real URLs.** `/privacy/` and `/accessibility/`
  ship as directory URLs rather than as anchored sections on `/contact/`.
  `docs/LEGAL-PLAYBOOK.md` rule 4 requires both documents at launch and
  `LOCK.md` item 1 contained no URL for either, which is a gap in the lock
  rather than a reason to bury a privacy notice behind a fragment. Chosen over
  anchored sections because URLs are the one artefact in this project that is
  expensive to change later. The `LOCK.md` item 1 edit, and the consequent
  raise of the decision D1 page trigger from seven to nine, are deferred to a
  dedicated docs pull request so that no locked decision moves inside feature
  work.

- **One counsel review marker per policy page**, scoping the whole page, rather
  than one per sentence as `docs/LEGAL-PLAYBOOK.md` rule 6 describes. A privacy
  notice is a legal assertion end to end, and marking every sentence would
  produce a page of markers, which defeats the purpose of the marker list: a
  list counsel can work through in one pass. The per claim markers elsewhere on
  the site are unchanged.

- **The accessibility statement ships without a conformance claim**, because
  the pre launch testing pass in `docs/ACCESSIBILITY.md` has not been run. The
  statement records the target and what has actually been tested so far, and it
  is updated with a verified status, naming anything that does not conform, in
  the launch pass unit. Publishing an untested conformance claim is the one
  thing that document explicitly forbids.

- **The contact route is the public repository, not an email address.**
  `/contact/` directs correspondence to issues on
  `github.com/thedeveco/thedeveco.org` rather than to an email address. The
  foundation is not an entity, so it has no inbox that belongs to it, and a
  personal or consulting email presented as the foundation's contact route
  would imply that correspondence to the foundation reaches a party that is not
  the foundation, which is the same ownership ambiguity the `operator` field
  exists to prevent. Issues are public, monitored, and belong to no ambiguous
  party. An email address may be added later, additively.

- **Three tier rule scoped to colour.** Radius, spacing, measure, and type are a
  flat scale that components reference directly, which is why
  `--card-radius: var(--radius)` is correct rather than a tier violation.
  Recorded because `docs/BRAND.md` and the bootstrap changelog entry both
  claimed every tier 3 token aliases a tier 2 token, which was not true of
  `--card-radius`, `--button-radius`, and `--tag-radius`. The `LOCK.md` item 3
  text edit ships in a later pull request.

- **Type scale defined.** Set in `docs/BRAND.md` and implemented in
  `assets/css/site.css`. No token value changed, so the contrast table and its
  verification date are untouched.

- **`404.html` ships.** An error document, not a page in the URL map, so it does
  not count toward the D1 seven page trigger. Already exempted by
  `.github/workflows/checks.yml`.

- **No `CNAME` file.** With a GitHub Actions publishing source, GitHub ignores a
  committed `CNAME` and the custom domain is set in repository settings.
  `docs/LAUNCH-CHECKLIST.md` currently states otherwise and is corrected in a
  later pull request.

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
