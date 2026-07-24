# Launch checklist

Everything that must be true before thedeveco.org is public.

Nothing here is checked yet, because the site does not exist. PR #1 shipped
documentation, configuration, and licensing only. The site ships in PR #2.

**How to read this file.** A hard gate blocks launch outright and no amount of
schedule pressure changes that. A verification item must be run and its result
recorded, not assumed. Working through this list is a task in its own right,
not something done in the last hour before announcing.

Last reviewed: 2026-07-23.

---

## Hard gates

These block launch. There is no partial credit and no "we will fix it after".

- [ ] **No charitable language anywhere.** No "501(c)(3)", "tax exempt", "tax
      deductible", "charitable", "charity", or "donation" in any sense implying
      a deductible gift. No determination letter exists, and no entity exists
      to hold one. Grep the built site, not just the source.
      See `docs/LEGAL-PLAYBOOK.md` rule 5.
- [ ] **No implication that devEco Foundation is a formed entity.** "Being
      formed" and "not yet formed" are true. "Is a non profit organisation" is
      not.
- [ ] **The Patreon ecosystem entry has a real `operator` value**, or it does
      not ship. Not `unverified`. A real answer to the question of which entity
      receives the money. See ROADMAP.md, "Open questions", item 5.
- [ ] **Every ecosystem entry has an `operator` value.** The field is required,
      has no default, and `unverified` is an acceptable answer for everything
      except Patreon.
- [ ] **Zero third party requests.** Open DevTools, load every page, and
      confirm the network panel shows requests to this origin and nowhere else.
      No embeds, no CDN fonts, no analytics, no favicons pulled from elsewhere.
- [ ] **Zero cookies and zero storage.** Application panel: no cookies, no
      local storage, no session storage, no IndexedDB.
- [ ] **No JavaScript.** If JavaScript has been added, launch stops and hosting
      moves first. See LOCK.md item 8.
- [ ] **Directory URLs only.** Every page serves from its own directory. No
      `.html` in any public URL. Checked automatically, and worth confirming by
      hand against the live site once.
- [ ] **The em dash and en dash check returns `clean`.** Run the exact check in
      CLAUDE.md. Do not substitute a grep.
- [ ] **Every `COUNSEL-REVIEW` marker has been reviewed by counsel**, or the
      sentence it marks has been removed.

---

## Content

- [ ] The canonical mission line appears verbatim wherever the mission appears.
- [ ] devAnon and devOSH copy written and reviewed. Blocked at bootstrap by
      ROADMAP.md, "Open questions", item 8.
- [ ] `status` set correctly for both initiatives, from the closed enum
      `active`, `forming`, `paused`, `archived`.
- [ ] All three empty states written and rendering correctly: initiatives with
      no active entries, ecosystem with no entries, page with no body.
- [ ] Naming is correct everywhere. Lowercase `dev` plus a capitalised token.
      No `DevEco`, no `deveco` in prose.
- [ ] Voice check. No growth language, no hype, no exclamation points. Read
      every page aloud once.
- [ ] `description` set on all five pages, and each one is distinct.
- [ ] `share_image` set, and the resulting card previews correctly.

---

## Accessibility

Full method in `docs/ACCESSIBILITY.md`.

- [ ] Keyboard only pass on all five pages. Every interactive element
      reachable, focus ring visible on every one, order matches visual order,
      no focus trap.
- [ ] axe DevTools or Lighthouse accessibility audit on all five pages. Zero
      violations, not zero critical violations.
- [ ] Screen reader smoke test, one desktop and one mobile.
- [ ] 320px width: no horizontal scroll, nothing clipped.
- [ ] 400% zoom: content readable and usable.
- [ ] Forced colors mode: the two tone focus indicator survives.
- [ ] `<html lang="en">` on every page.
- [ ] One `<h1>` per page, heading levels descend without skipping.
- [ ] Skip link to `<main>` present, visible on focus, and not obscured.
- [ ] Every image has an `alt` attribute. Decorative images use `alt=""`.
- [ ] Standalone links and buttons have a minimum 24 by 24 CSS pixel hit area.
- [ ] `prefers-reduced-motion` respected.
- [ ] Accessibility statement published, with an honest conformance status, a
      working contact route, and a review date.

---

## Performance

Budget locked in LOCK.md item 5: LCP at or under 2.0s, INP at or under 200ms,
CLS at or under 0.1.

- [ ] Lighthouse run on all five pages, mobile and desktop.
- [ ] LCP measured against the internal 2.0s budget, not Google's 2.5s
      threshold. **Resolved 2026-07-23:** Google's documented "good" threshold
      for LCP is 2.5 seconds at the 75th percentile, confirmed against web.dev.
      The claimed March 2026 tightening to 2.0s does not appear in Google's
      documentation and current sources continue to state 2.5s. The internal
      2.0s budget stays as a deliberate self imposed margin. See ROADMAP.md,
      "Open questions", item 6.
- [ ] Every font file under 30KB. Four files: Poppins 400 and 600, Nunito 400
      and 700, latin subset WOFF2.
- [ ] `font-display: swap` on every face.
- [ ] Metric matched fallback overrides measured against the real font files,
      not copied or guessed.
- [ ] No layout shift on font swap. Watch the hero heading specifically.
- [ ] Total page weight recorded per page, for a baseline to defend later.

---

## Security

- [ ] Meta tag CSP present, and it is the **first** element in `<head>`. A meta
      CSP does not apply to anything that appears before it.
- [ ] Meta referrer policy present.
- [ ] Accept and record the header gap. **Resolved 2026-07-23:** GitHub Pages
      does not support custom HTTP response headers. GitHub staff state the
      feature is unsupported and a meta tag is the only route, and Pages serves
      from a CDN with no exposed server configuration layer, so there is no
      `.htaccess`, no `_headers` file, and no dashboard setting.
      `X-Content-Type-Options`, `Permissions-Policy`, and
      `Strict-Transport-Security` cannot be set, and CSP `frame-ancestors` is
      ignored in a meta tag. Accepted deliberately. See LOCK.md item 8 and
      ROADMAP.md, "Open questions", item 7.
- [ ] Confirm the trigger is understood by everyone with merge rights: adding
      JavaScript, a form, or third party content moves hosting first.
- [ ] Branch protection on `main`: no direct pushes, pull request required,
      squash merge only, checks required to pass.
- [ ] Default workflow permissions set to read only at the organisation or
      repository level.
- [ ] No repository or environment secrets reachable from a fork pull request.
- [ ] No workflow uses `pull_request_target`. Checked by reading every file in
      `.github/workflows/`, not by memory.
- [ ] All third party actions pinned to a full commit SHA with the version in a
      trailing comment.
- [ ] HTTPS enforced in the Pages settings.

---

## Hosting and domain

- [ ] GitHub Pages enabled on the repository, source set to GitHub Actions.
      **Do not enable this before PR #2 ships.** The deploy workflow contains a
      guard that skips publishing while there is no `index.html`, so enabling
      early is safe, but there is no reason to.
- [ ] Custom domain configured. `thedeveco.org` is held by the operator and the
      handover has a named owner and a date. Blocked at bootstrap by
      ROADMAP.md, "Open questions", item 2.
- [ ] `CNAME` file committed, matching the configured custom domain. Not
      created at bootstrap, because the handover is unresolved.
- [ ] DNS records correct, both apex and `www`, and both resolve.
- [ ] The apex and `www` behaviour is decided and consistent. One redirects to
      the other. Pick one and do not change it later.
- [ ] TLS certificate issued and valid.
- [ ] Jekyll processing: the Actions deploy path does not run Jekyll, so no
      `.nojekyll` file is required. Confirm on the live site that no file has
      been silently dropped, particularly anything with a leading underscore.
- [ ] GitHub organisation handover has a named owner and a date. Blocked at
      bootstrap by ROADMAP.md, "Open questions", item 3.

---

## Repository hygiene

- [ ] `README.md` states the license split accurately.
- [ ] `LICENSE` and `LICENSE-CONTENT` copyright holders are still correct. If
      the entity has formed, they are not, and reassignment is a task.
- [ ] `CHANGELOG.md` has an entry for every merged pull request.
- [ ] `LOCK.md` still matches reality. Any divergence is either a bug in the
      site or an undocumented decision, and both need fixing.
- [ ] `HANDOFF.md` reflects the current state and is under 4,000 characters.
- [ ] `RAMPUP.md` is under 3,000 characters.
- [ ] `CONTRIBUTING.md` describes the DCO requirement and the sign off command.
- [ ] All commits on `main` are DCO signed off.

---

## After launch

- [ ] Record the live LCP, INP, and CLS figures as a baseline.
- [ ] Set a date to re review this checklist. Six months is reasonable.
- [ ] Watch the page count. At seven pages, or at the first repeating content
      type, decision D1 fires and the generator decision gets made. See
      ROADMAP.md.
