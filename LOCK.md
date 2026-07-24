# LOCK.md

The contract lock for thedeveco.org.

Locked 2026-07-23.

Everything in this file is a decision, not a default. Nothing here changes
without an explicit decision recorded in CHANGELOG.md under the date it was
made, naming what changed and why. A change that arrives as a side effect of
some other work is drift, and the correct response to drift is to revert it and
raise the decision on its own.

**Why this file rides inside PR #1.** The original plan had the contract lock
ship as its own pull request in phase 0. It did not. This is a deliberate
compression, not an omission: the bootstrap seed prompt was already the lock at
session zero, and a second document restating it would have created two sources
of truth that could drift apart. A later session reading a phase plan that
promised a separate lock PR should read this paragraph and stop looking.

**Which document wins.** This file. Where LOCK.md and any other file in this
repository disagree, LOCK.md is correct and the other file is a bug worth
fixing in the same pull request that discovered it.

---

## 1. The URL map

Directory URLs only. `/mission/index.html` serves at `/mission/`. Never
`mission.html`.

This is the single most expensive thing to get wrong. A generator arriving in
eighteen months can be swapped in over a weekend. Changing every URL on the
site cannot, because URLs are the one artefact that other people's links, other
people's bookmarks, and search engines all hold copies of.

Built, shipping in PR #2:

```
/             Home
/mission/     Mission
/initiatives/ Initiatives
/ecosystem/   Ecosystem
/contact/     Contact
```

Reserved. Do not create these. Do not link to them. Do not add navigation
entries for them. They exist here so that building them later is additive
rather than a restructure:

```
/initiatives/{slug}/   per initiative detail
/members/              contributors and core members
/calendar/             community events
/subscribe/            mailing list
/donate/               donations
```

No redirect map exists, because there is no prior site. The first time a URL in
the built list changes, a redirect map becomes mandatory.

Enforced by `.github/workflows/checks.yml`, job `conventions`, step
"Directory URLs only".

---

## 2. The content model

Field names are a contract. Renaming one after content exists is a migration,
not an edit. Adding a field is cheap. Renaming or removing one is not.

### Page

`title`, `slug`, `description`, `body`, `share_image`

### Initiative

`name`, `short_name`, `slug`, `summary`, `body`, `status`, `links[]`

`status` enum, closed set: `active`, `forming`, `paused`, `archived`.

Instances at launch: Developers Anonymous (`devAnon`) and Developers Open
Source Hardware (`devOSH`). Both render inline on `/initiatives/` in PR #2. The
per initiative URL is reserved so that detail pages are additive later.

### EcosystemEntry

`name`, `url`, `category`, `operator`, `description`

`category` enum, closed set: `property`, `platform`.

`operator` enum, closed set: `foundation`, `consulting`, `community`,
`unverified`.

**The `operator` field is a legal control, not a nicety. Do not remove it. Do
not make it optional. Do not default it.** devEco Foundation does not legally
exist. Any link presented without an owner invites the reader to assume the
foundation owns the thing on the other end. For most entries that assumption is
merely wrong. For anything involving money it is a representation about who
receives funds and whether they are deductible, and both of those answers are
currently "not the foundation" and "no".

Entries at launch: GitHub, YouTube, Instagram, Discord, LinkedIn, Twitch,
Patreon, devEco.io, thedeveco.com.

**Hard gate.** The Patreon entry does not ship until its `operator` value is
populated with a real answer. See ROADMAP.md, "Open questions", item 5. The
section framing is "Where the devEco ecosystem gathers", which claims no
ownership, so entries carrying `operator: unverified` are safe to ship. Patreon
is not, because Patreon involves money.

### Empty states

All three types have a defined empty state. These are content, not an absence
of content, and they are written in PR #2 rather than left to render blank.

- An initiatives list with no active initiatives.
- An ecosystem list with no entries.
- A page with no body.

---

## 3. The token set and the verified contrast table

Three tiers of CSS custom properties, from day one. Primitives, then semantic
tokens, then component tokens. **Components never reference a primitive
directly.** This is what makes dark mode a token remap later instead of a
rewrite, and it is why the tier discipline is locked rather than encouraged.

The full token set lives in `docs/BRAND.md`. It is not duplicated here, because
a duplicated token set is a token set that will disagree with itself.

**The contrast table in `docs/BRAND.md` was computed, not asserted.** Every
pair was calculated on 2026-07-23 and independently recomputed on the same date
during bootstrap, and the two computations agree to two decimal places on all
thirteen pairs plus the three focus ring figures. Do not change a token value
without recomputing the whole table and updating the verification date.

Two rules that fall out of the table and are locked with it:

- **The two tone focus ring is mandatory.** A single colour ring fails on this
  palette: sand against the accent measures 1.46 and against ink measures 2.97,
  both under the 3.0 floor. Never set `outline: none` or `outline: 0` anywhere
  in this codebase.
- **The hairline border is decoration only.** `--color-border-hairline`
  measures 1.23 against the surface. Any boundary that carries meaning, such as
  a card that is itself a link target, uses `--color-border-strong` or is
  identified by something other than its border.

---

## 4. The consent architecture

**Zero personal data collected at launch.** No forms, no cookies, no analytics,
no local storage, no session storage, no fingerprinting, no third party
requests of any kind.

**No third party embeds. Anywhere. Links only.** This is the rule a future
contributor will break first, and it will be broken with good intentions,
because a YouTube embed on the initiatives page looks like an obvious
improvement. It is not. One embed sets cookies before the visitor has agreed to
anything, and that single change drags a consent banner, a cookie policy, a
processor register entry, and a lawful basis analysis onto a site that
currently needs none of them. The cost is not the embed. The cost is the
compliance surface the embed opens.

Processor register at launch, in full: GitHub Pages request logs. That is the
entire list.

Policy pack at launch: a short privacy notice and an accessibility statement.
No cookie policy, no consent banner, no terms of use. Nothing on the site
triggers them.

**No 501(c)(3), charitable, tax deductible, or donation language anywhere.** No
determination letter exists. No entity exists. This is a hard launch gate, not
a preference, and it is checked in `docs/LAUNCH-CHECKLIST.md`.

The consent architecture for the day a mailing list arrives is specified in
`docs/LEGAL-PLAYBOOK.md` and implemented by nothing. It is written now so that
the design exists before the pressure to ship it does.

Enforced by `.github/workflows/checks.yml`, job `conventions`, step
"No third party embeds".

---

## 5. The performance budget

- LCP at or under **2.0s**
- INP at or under **200ms**
- CLS at or under **0.1**

The 2.0s LCP figure is stricter than Google's published threshold on purpose.
Google's documented "good" threshold for LCP is 2.5 seconds at the 75th
percentile, confirmed against web.dev on 2026-07-23. A cluster of low authority
SEO sources claiming a tightening to 2.0s in March 2026 could not be
substantiated against Google's own documentation, and current sources continue
to state 2.5s. See ROADMAP.md, "Open questions", item 6 for the resolution.

The stricter internal number stays. It costs nothing on a site with no
JavaScript and no third party requests, and it leaves headroom.

With no JavaScript and no third party requests, this budget is met structurally
rather than by tuning. The day it needs tuning is the day something was added
that should have been questioned.

---

## 6. The accessibility target

**WCAG 2.2 level AA.**

Explicit attention to the 2.2 additions that apply to a static site, because
these are the ones a team carrying a 2.1 habit will miss:

- **2.4.11 Focus Not Obscured (Minimum).** A focused element must not be
  entirely hidden by author created content. Sticky headers are the usual
  culprit.
- **2.5.8 Target Size (Minimum).** Interactive targets are at least 24 by 24
  CSS pixels, or spaced so that a 24 pixel circle centred on each does not
  overlap. Inline links in a paragraph are exempt.
- **3.2.6 Consistent Help.** If a help mechanism exists on multiple pages, it
  appears in the same relative order on each.

Never set `outline: none` or `outline: 0`. See item 3.

Testing method, target, and the full 2.2 checklist live in
`docs/ACCESSIBILITY.md`.

Partially enforced by `.github/workflows/checks.yml`, job `conventions`, step
"Never outline none".

---

## 7. The stack decision and the migration trigger

**Plain HTML and CSS. No build step, no dependencies, no package manager.
Hosted on GitHub Pages from the `thedeveco` organisation.**

Recorded so that a later session does not read this as neglect and "fix" it:

- **Standards based.** HTML and CSS age well. Framework idioms do not. This
  site should still build in 2036 without archaeology.
- **Zero supply chain surface.** This matters more than usual on a public
  repository that accepts pull requests from strangers. There is no transitive
  dependency to audit because there is no dependency.
- **Appropriately sized.** Five static pages do not justify a toolchain.
- **Reversible.** The renderer is not in the irreversible bucket. The URL
  structure and the content model are, and both are locked above. That is what
  makes this decision safe to revisit later rather than expensive.

**Rejected, with reasons, so they are not re-litigated from scratch:**

- **Astro 7**, released 2026-06-22, current 7.1.3 at bootstrap, Node 22
  minimum. Capable, and a good fit for the destination tier. Overbuilt for five
  pages today. Its governance moved to Cloudflare on 2026-01-16, which is worth
  knowing but was not the deciding factor.
- **Eleventy.** A build step for no present benefit.
- **A serif body face** for editorial gravity. Rejected because it breaks the
  sibling read with devEco.io, and the sibling read is the thing that must be
  preserved.

**The migration trigger. This is a commitment, not a hope.**

The moment this site reaches **seven pages**, or ships **its first repeating
content type** (initiative detail pages, member entries, or calendar events),
whichever lands first, the static site generator decision gets made. Not
deferred again, made. It is recorded in ROADMAP.md as decision D1, a named and
dated item, with a backstop review date.

Enforced by `.github/workflows/checks.yml`, job `conventions`, step
"No build step and no dependency manifests".

---

## 8. The GitHub Pages header gap and its trigger

**GitHub Pages cannot set custom HTTP response headers.** Confirmed against
GitHub's own community discussions on 2026-07-23, where GitHub staff state the
feature is unsupported and a meta tag is the only route. Pages serves from a
CDN with no server configuration layer exposed, so there is no `.htaccess`, no
`_headers` file, and no dashboard setting.

The practical consequences:

- `X-Content-Type-Options` cannot be set.
- `Permissions-Policy` cannot be set.
- `Strict-Transport-Security` cannot be set.
- CSP is only partially expressible through a meta tag. `frame-ancestors` is
  ignored when delivered that way, so clickjacking protection is unavailable.
- A meta tag CSP only applies to content that appears after it in the document,
  so it must be the first thing in `<head>`.

**This deviation from a normal security header baseline is accepted
deliberately.** It is not an oversight and it should not be filed as a finding.
The threat model is a site with no JavaScript, no forms, no authentication, and
no data. The unsettable headers guard against attacks that do not apply to that
site. A scanner will grade this site poorly and the scanner will be measuring
the wrong thing.

Mitigations, to implement in PR #2: a meta tag CSP as the first element in
`<head>`, and a meta referrer policy.

**The trigger.** The day this site adds any of the following, hosting moves to
a host that supports a headers file, and it moves before the change ships, not
after:

- JavaScript of any kind.
- A form of any kind.
- Third party content of any kind, including embeds.

At that point the threat model changes and the accepted gap stops being
acceptable. This is recorded in ROADMAP.md as decision D2.

---

## Changing something in this file

1. Raise it as its own decision. Not as part of other work.
2. Write down what changes, what it costs, and what it unblocks.
3. Update this file.
4. Record the decision in CHANGELOG.md with the date and the reasoning.
5. If it touches item 3, recompute the entire contrast table and update the
   verification date in `docs/BRAND.md`.
6. If it touches item 1, write the redirect map in the same pull request.
