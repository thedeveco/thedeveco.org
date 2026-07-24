# HANDOFF.md

State as of **2026-07-23**. Overwritten in full every session. Hard cap 4,000
characters, target 3,600. Do not append to it.

## What just shipped

Branch `feat/mission-and-contact`. `/mission/` and `/contact/` ship as
directory URLs, each an `index.html` in its own directory, reusing the page
shell from the previous unit without touching it. Two of the four inner
navigation links now resolve.

- `mission/index.html`. Canonical mission line as the lead, then three
  sections: what high integrity means here, governed by open source principles,
  what the foundation is not yet. Two new counsel review markers, above the
  contributor ownership sentence and above the "has not been incorporated"
  paragraph. One inline repository link, the only external link on the page.
- `contact/index.html`. The contact route is the public repository, not an
  email address. A standalone, descriptive link to the issues page.
- `assets/css/site.css`. One rule added, `.action-link`, giving the standalone
  contact link a 24px minimum hit area via `inline-block` and `--space-1`
  padding. No token value changed.

Seven `COUNSEL-REVIEW` markers now: one home body, two mission body, four
footers. Zero third party requests, zero JavaScript, zero cookies.

## Decision recorded this session

**The contact route is the public repository, not an email address.** In
`CHANGELOG.md`. The foundation is not an entity, so it has no inbox of its own,
and an email presented as its route would imply correspondence reaches a party
that is not the foundation. An email may be added later, additively.

## What is next

**The two remaining inner pages.** `/initiatives/` and `/ecosystem/` are still
linked from the nav on all four pages and still return 404.

- `/initiatives/` is blocked on `ROADMAP.md` open question 8: no devAnon or
  devOSH copy has been supplied.
- `/ecosystem/` is waiting on the nine entry URLs. The Patreon entry is being
  dropped from launch and added later, additively, rather than shipped with an
  unresolved `operator`. Shipping it `unverified` is barred, open question 5.

`/privacy/` and `/accessibility/` remain planned but unbuilt. Do not link to
them yet. The five built pages plus these two reach seven pages and fire
decision D1, so track it.

## Things that will trip you up

- **The shell now exists in four copies**, since there is no build step. Only
  the drift check keeps the header and footer aligned. Change the shell in its
  own PR, against all four pages, never inside feature work.
- **`.github/workflows/checks.yml` needs hardening before any font or image
  lands.** The dash check reads every file as text, binaries included, so a
  WOFF2 or a PNG will make it noisy or slow. Scope it to text files first.
- **The deploy guard in `deploy.yml` is being kept, not removed.** It stays
  until the site has actually shipped to Pages.
- **GitHub's pull request numbers are offset by one** from the "PR #1" and
  "PR #2" language in the docs. The docs' "PR #1" (bootstrap) went in as direct
  commits, not a pull request, so the docs' "PR #2" build began shipping as
  GitHub PR #1 (the shell), and this pages unit is GitHub PR #2.
- **`CLAUDE.md` is near its character ceiling.** Push detail into `docs/`.
- The dash check returns `clean`, header and footer drift check reads `match`.
