# CLAUDE.md

Working instructions for thedeveco.org.

Read this before writing anything. Read `LOCK.md` before proposing anything.

---

## What this is

The website for **devEco Foundation**, a non profit that does not legally exist
yet. Five static pages at launch, specified for a destination two to three
tiers above that within eighteen months.

The canonical mission line, used verbatim wherever the mission appears:

> devEco Foundation is an ecosystem of high integrity communities, governed by
> open source principles. Built by developers, for developers.

Operator: Robert Wolff, devEco Consulting LLC, on behalf of the foundation
being formed. Repository: `github.com/thedeveco/thedeveco.org`, public.

---

## Do not touch

Four rules. Each has a reason, because a rule without a reason gets overridden
by the next person who has a good idea.

### 1. No third party embeds. Anywhere. Links only.

**This is the rule that will be broken first.** It will be broken with good
intentions, because a YouTube embed on the initiatives page looks like an
obvious improvement and takes four minutes.

**The reason:** an embed sets cookies and opens a connection to a third party
before the visitor has agreed to anything. That single change requires a
consent banner, a cookie policy, a lawful basis analysis, a processor register
entry, and a data controller to name in all of them. There is no data
controller, because there is no entity. **The cost is not the embed. It is the
compliance surface the embed opens**, and that surface does not close when the
embed is removed later, because by then the policies exist and are wrong.

Link to the video. One line, costs nothing, works.

This covers `<iframe>`, `<embed>`, `<object>`, any `<script src="http...">`,
fonts from a CDN, analytics of any kind, and hosted comment widgets. Checked in
`.github/workflows/checks.yml`.

### 2. Never `outline: none`. Never `outline: 0`.

**The reason:** a single colour focus ring **fails** on this palette. Sand
against the accent measures 1.46 and against ink measures 2.97, both under the
3.0 floor. There is no single colour that clears on every surface here, which
is why the focus indicator is two tone and why it is not optional.

```css
:focus-visible {
  outline: 3px solid var(--color-focus-outer);
  outline-offset: 2px;
  box-shadow: 0 0 0 2px var(--color-focus-inner);
}
```

On light surfaces the outer ring carries the indicator. On dark and saturated
surfaces the inner ring does. Remove either and half the site loses its focus
indicator. Full verification matrix in `docs/BRAND.md`. Checked in
`.github/workflows/checks.yml`.

### 3. Never `pull_request_target`. Use `pull_request`.

**The reason:** `pull_request_target` runs with the base repository's token and
secrets while checking out code from the fork. On a public repository that
accepts pull requests from strangers, that is the single most common route to a
compromised Actions workflow. Under `pull_request`, a fork's job gets a read
only token and no secrets, which is exactly right for running checks on code
someone else wrote.

Also: default workflow permissions are read only, no secrets are reachable from
a fork pull request, deploys are gated on merge to `main`, and every third
party action is pinned to a full commit SHA with the version in a trailing
comment.

### 4. Never remove the `operator` field. Never make it optional or defaulted.

**The reason:** it is a legal control, not a schema nicety. Every ecosystem
entry declares who runs the thing on the other end of the link, from the closed
set `foundation`, `consulting`, `community`, `unverified`.

devEco Foundation does not legally exist. A link presented without an owner
invites the reader to assume the foundation owns it. For most entries that
assumption is merely wrong. For anything involving money it is a
representation about who receives funds and whether they are deductible, and
both answers are currently "not the foundation" and "no".

**Hard gate: the Patreon entry does not ship until its `operator` value is a
real answer.** Not `unverified`. See `docs/LEGAL-PLAYBOOK.md`.

---

## The locked decisions

Eight of them, in `LOCK.md`, with reasoning. Summarised here so that you know
when to go read it:

1. The URL map, built and reserved. Directory URLs only.
2. The content model, all field names and enums.
3. The token set and the verified contrast table.
4. The consent architecture, meaning zero collection at launch.
5. The performance budget.
6. The accessibility target.
7. The stack decision, its reasoning, and the migration trigger.
8. The GitHub Pages header gap and its trigger.

**Locked means locked.** Changing one is possible and is its own decision,
raised on its own and recorded in `CHANGELOG.md` with the date and the
reasoning. It is never folded into other work. A locked decision that moves
without a changelog entry is drift, and the fix for drift is to revert it and
raise the decision separately.

Where `LOCK.md` and any other file disagree, `LOCK.md` is correct and the other
file is a bug worth fixing in the same pull request that found it.

---

## Stack

Plain HTML and CSS. **No build step, no dependencies, no package manager, no
JavaScript.** Hosted on GitHub Pages, deployed by GitHub Actions on merge to
`main`.

This is a decision, not an accident of the current size. The reasoning and the
migration trigger are in `LOCK.md` item 7. Read it before suggesting a
framework. The case for one is already half made there, and so is the trigger
that would make it the right call.

**Do not add:** a package manager, a bundler, a preprocessor, a linter that
needs installing, a framework, a CSS library, or a runtime dependency. Checked
in `.github/workflows/checks.yml`.

Local development: clone and open the files. For directory URLs to resolve the
way they do in production, `python3 -m http.server 8000`.

---

## The four conditions that keep migration cheap

Non negotiable. Violating any one makes the future generator migration
expensive rather than cheap.

1. **Directory URLs only.** `/mission/index.html` serving at `/mission/`. Never
   `mission.html`. Getting this wrong changes every URL on the day a generator
   arrives, and URLs are the one artefact that other people hold copies of.
2. **Three tier CSS custom properties from day one.** Primitives, then semantic
   tokens, then component tokens. **Components never reference a primitive
   directly.** This is what makes dark mode a token remap later instead of a
   rewrite.
3. **The content model is written in `LOCK.md` and enforced by nothing.**
   Defined before built. Field names are a contract; renaming one after content
   exists is a migration, not an edit.
4. **The migration trigger lives in `ROADMAP.md`** as decision D1, a named and
   dated item with a backstop review date.

---

## URLs

Built, shipping with the site:

```
/             Home
/mission/     Mission
/initiatives/ Initiatives
/ecosystem/   Ecosystem
/contact/     Contact
```

Reserved. **Do not create. Do not link. Do not add navigation entries.**

```
/initiatives/{slug}/   per initiative detail
/members/              contributors and core members
/calendar/             community events
/subscribe/            mailing list
/donate/               donations
```

Every HTML file is named `index.html` inside its own directory. The only
exceptions are `./index.html` and `./404.html`. Checked automatically.

No redirect map exists, because there is no prior site. The first time a built
URL changes, a redirect map becomes mandatory in the same pull request.

---

## Content model

**Page:** `title`, `slug`, `description`, `body`, `share_image`

**Initiative:** `name`, `short_name`, `slug`, `summary`, `body`, `status`,
`links[]`
`status` enum, closed: `active`, `forming`, `paused`, `archived`.
Instances: Developers Anonymous (`devAnon`), Developers Open Source Hardware
(`devOSH`). Both render inline on `/initiatives/`. No detail pages.

**EcosystemEntry:** `name`, `url`, `category`, `operator`, `description`
`category` enum, closed: `property`, `platform`.
`operator` enum, closed: `foundation`, `consulting`, `community`, `unverified`.
Entries: GitHub, YouTube, Instagram, Discord, LinkedIn, Twitch, Patreon,
devEco.io, thedeveco.com.

**Empty states are content, not an absence of content.** All three types have
one written: an initiatives list with no active initiatives, an ecosystem list
with no entries, and a page with no body. Do not leave them to render blank.

---

## Brand

Full system in `docs/BRAND.md`. Civic. A sibling of devEco.io, not a clone, and
clearly not devEco Consulting.

The type spine carries from devEco.io. The civic shift comes entirely from
palette depth, reduced radius, and increased whitespace. **No gradients. No
glow. No soft shadows beyond a single subtle elevation step.**

- Headings Poppins 600, body Nunito 400, bold 700. Self hosted latin subset
  WOFF2 in `/assets/fonts/`, four files, each under 30KB, `font-display: swap`.
  Never from a CDN at runtime.
- Radius is one step, `--radius: 4px`. No second radius, no pill.
- Section spacing at least 4rem. Measure capped at 68ch.
- **The contrast table was computed, not asserted.** Do not change a token value
  without recomputing the whole table and updating its verification date.
- **The hairline border is decoration only.** It measures 1.23 against the
  surface. Any boundary that carries meaning uses `--color-border-strong` or is
  identified by something other than its border.
- Dark mode is reserved. Do not build it.

---

## Accessibility

**WCAG 2.2 level AA.** Full method in `docs/ACCESSIBILITY.md`.

Give explicit attention to the 2.2 additions, because a 2.1 habit will pass 2.1
and miss these:

- **2.4.11 Focus Not Obscured (Minimum).** A focused element must not be
  entirely hidden. Sticky headers are the usual culprit.
- **2.5.8 Target Size (Minimum).** 24 by 24 CSS pixels, or adequate spacing.
  Inline links in a sentence are exempt. Footer link lists are the likely
  failure here.
- **3.2.6 Consistent Help.** The contact route sits in the same relative place
  on every page.

Before requesting review on anything touching markup or CSS: keyboard only pass
on the changed page, 320px width, 400% zoom.

---

## Performance

LCP at or under **2.0s**, INP at or under **200ms**, CLS at or under **0.1**.

The 2.0s figure is stricter than Google's published 2.5s threshold on purpose.
It costs nothing on a site with no JavaScript and no third party requests. See
`LOCK.md` item 5.

With no JavaScript and no third party requests, this budget is met structurally
rather than by tuning. The day it needs tuning is the day something was added
that should have been questioned.

---

## Security

**GitHub Pages cannot set custom HTTP response headers.** Confirmed. There is
no `.htaccess`, no `_headers` file, and no dashboard setting.
`X-Content-Type-Options`, `Permissions-Policy`, and `Strict-Transport-Security`
cannot be set, and CSP `frame-ancestors` is ignored in a meta tag.

**This gap is accepted deliberately.** It is not an oversight and should not be
filed as a finding. The threat model is a site with no JavaScript, no forms, no
authentication, and no data, so the unsettable headers guard against attacks
that do not apply. A scanner will grade this site poorly and will be measuring
the wrong thing.

Mitigations: a meta tag CSP as the **first** element in `<head>` (a meta CSP
does not apply to anything appearing before it), and a meta referrer policy.

**The trigger:** the day this site adds JavaScript, a form, or third party
content, hosting moves to a host that supports a headers file, and it moves
**before** that change ships. Decision D2 in `ROADMAP.md`.

---

## Legal posture

Full detail in `docs/LEGAL-PLAYBOOK.md`. The short version:

- **The foundation does not legally exist. There is no data controller.**
- Zero personal data collected. No forms, no cookies, no analytics, no local
  storage, no session storage.
- Processor register at launch, in full: GitHub Pages request logs. One row.
- Policy pack at launch: a short privacy notice and an accessibility statement.
  No cookie policy, no consent banner, no terms of use. Nothing triggers them.
- **No 501(c)(3), charitable, tax deductible, or donation language anywhere.**
  Hard launch gate.
- Every legal assertion on the site carries a `COUNSEL-REVIEW` marker in the
  source until counsel has actually reviewed it.
- Nothing in this repository is legal advice.

---

## Conventions

- **No em dashes. No en dashes. Anywhere.** Prose, docs, commit messages, code
  comments, pull request bodies. Use commas, periods, or parentheses.
- **Conventional Commits.** Imperative mood, lowercase after the colon, no
  trailing period, subject under 72 characters.
- **Kebab case branches**, prefixed `feat/`, `fix/`, `chore/`, `docs/` where
  natural.
- **Squash merge only.** Sign off every commit with `git commit -s`. DCO, not a
  CLA.
- **Dates in `YYYY-MM-DD`.**
- **Sentence case headings.** Not Title Case.
- **Naming:** lowercase `dev` plus a capitalised token. devEco, devAnon, devOSH.
  Never `DevEco`, never `deveco` in prose.
- **Voice:** plain, direct, unmarketed. No growth language, no hype, no
  exclamation points. "High integrity" is load bearing, not decoration.
- **Be specific.** `docs/BRAND.md`, not "the brand file".

---

## The check

Run this before every commit. **Use it exactly. Do not substitute a grep.**
Three grep formulations were tested and all three can silently report success
while matching nothing: `grep -P '\x{2014}'` errors on a non UTF-8 locale, and
`$'\u2014'` expands to a literal backslash-u string when `LANG` is unset. Both
exit non zero, which reads as clean. This version is locale, shell, and grep
independent.

```bash
python3 -c "
import pathlib
hits=[f'{p}:{i}' for p in pathlib.Path('.').rglob('*') if p.is_file() and '.git' not in p.parts
      for i,l in enumerate(p.read_text(errors='ignore').splitlines(),1) if '\u2014' in l or '\u2013' in l]
print('\n'.join(hits) if hits else 'clean')"
```

It prints `clean` or a list of `path:line`.

**Prove a checker works before trusting it.** Write a scratch file containing
the character, confirm the check reports it, delete the file, confirm the check
returns to `clean`. A verification you have not verified is worse than none.

---

## Session shape

1. **Ramp up.** Read `LOCK.md`, `HANDOFF.md`, this file, `ROADMAP.md`,
   `CHANGELOG.md`.
2. **Execute.** One unit of work.
3. **Update the bible files.** `CHANGELOG.md` always. `HANDOFF.md` overwritten
   in full, hard cap 4,000 characters, target 3,600. Others when the work
   changes what they describe.
4. **Open a pull request** with `gh pr create`, ready for review, with a title
   and a body. Squash merge.

`RAMPUP.md` is the compressed context load, hard cap 3,000 characters.
`prompts/EXECUTOR-TEMPLATE.md` is the required prompt shape.

**If the work seems to require changing a locked decision, stop and say so.**
Do not route around it, and do not do it quietly because it was the obvious way
to finish the task.
