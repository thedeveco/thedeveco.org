# Contributing

Thanks for considering it.

This is a small static website for a foundation that does not legally exist
yet. It has more written rules than a five page site normally would, and that
is on purpose: the site is specified for where it is going rather than where it
is, and the rules are what keep the cheap decisions cheap.

You do not need to read all of it. Read this file. If your change touches a
locked decision, read [`LOCK.md`](LOCK.md) too, and it will tell you.

---

## Before you start

**Read [`LOCK.md`](LOCK.md).** It records eight decisions with their reasoning.
Some things that look like oversights are recorded choices, and the file will
tell you which. If your idea is already in there as rejected, the reasoning is
there too, and you may still have a better argument.

**Open an issue first for anything non trivial.** A pull request that changes a
locked decision, adds a page, adds a dependency, or changes the visual system
should start as a conversation. Typos, broken links, accessibility fixes, and
factual corrections need no issue. Just send them.

---

## How to propose a change

1. Fork the repository and create a branch. Kebab case, prefixed where there is
   a natural prefix: `feat/`, `fix/`, `chore/`, `docs/`.

   ```sh
   git checkout -b fix/footer-link-target-size
   ```

2. Make the change. There is nothing to install and no build step. Open the
   files, or run a local server so directory URLs resolve the way they do in
   production:

   ```sh
   python3 -m http.server 8000
   ```

3. Run the checks locally. See "Checks" below.

4. Commit with a sign off (see "Sign off" below) and a Conventional Commits
   subject:

   ```sh
   git commit -s -m "fix(footer): meet 24px minimum target size on link list"
   ```

5. Open a pull request against `main`. Describe what changed and why. If it
   touches something in `LOCK.md`, say which item and make the case.

Pull requests are squash merged. The squash commit message follows Conventional
Commits, so a clean subject line on your commits helps.

---

## Sign off, not a CLA

This project uses the **Developer Certificate of Origin**. There is no
contributor license agreement to sign, no form to fill in, and no email
exchange. You certify the DCO by signing off your commits:

```sh
git commit -s -m "docs(brand): correct the hairline border ratio"
```

That adds a line to the commit message:

```
Signed-off-by: Your Name <your.email@example.com>
```

Use your real name and an email address you can be reached at. If you forget,
`git commit --amend -s` fixes the last commit, and
`git rebase --signoff HEAD~n` fixes the last `n`.

The DCO is a short statement about your right to submit the code, published at
<https://developercertificate.org/>. In substance, by signing off you certify
that:

- you wrote the contribution yourself and have the right to submit it under
  this project's license, or
- it is based on work covered by a suitable open source license and you have
  the right to submit it, possibly modified, under that license, or
- someone who certified one of the above gave it to you directly and you have
  not modified it, and
- you understand the contribution and your sign off are public and will be kept
  indefinitely.

Read the full text at the link above rather than relying on this summary.

---

## Conventions, and these are absolute

**No em dashes. No en dashes. Anywhere.** Not in prose, not in documentation,
not in commit messages, not in code comments, not in pull request bodies. Use
commas, periods, or parentheses. This is checked automatically and it is the
most common reason a pull request needs a second push.

**Conventional Commits.** Imperative mood, lowercase after the colon, no
trailing period, subject under 72 characters.

```
docs(lock): record the backstop review date for decision D1
fix(nav): restore the focus ring on the skip link
chore(ci): pin actions to full commit SHAs
```

Types in use: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `build`,
`ci`, `perf`, `style`, `revert`.

**Dates are `YYYY-MM-DD`.** Everywhere, including in prose.

**Sentence case headings.** Not Title Case.

**Be specific.** Write `docs/BRAND.md`, not "the brand file". Write
`.github/workflows/checks.yml`, not "the CI config". A vague reference costs
the reader more than it saved you.

**Naming.** Lowercase `dev` plus a capitalised token: devEco, devAnon, devOSH.
Never `DevEco`. Never `deveco` in prose, only inside domains and identifiers
where the medium requires it.

**Voice.** Plain, direct, unmarketed. No growth language, no hype, no
exclamation points. "High integrity" is load bearing, not decoration.

---

## Checks

Every pull request runs `.github/workflows/checks.yml`. You can run the same
things locally before pushing.

**Em dash and en dash check.** Use this exact command. Do not substitute a
grep: three grep formulations were tested and all three can silently report
success while matching nothing, because they exit non zero on a non UTF-8
locale and a non zero exit reads as clean.

```bash
python3 -c "
import pathlib
hits=[f'{p}:{i}' for p in pathlib.Path('.').rglob('*') if p.is_file() and '.git' not in p.parts
      for i,l in enumerate(p.read_text(errors='ignore').splitlines(),1) if '\u2014' in l or '\u2013' in l]
print('\n'.join(hits) if hits else 'clean')"
```

It prints `clean` or a list of `path:line`.

**Directory URLs.** Every HTML file must be named `index.html` inside its own
directory, so that `/mission/index.html` serves at `/mission/`. The only
exceptions are `./index.html` and `./404.html`.

**Accessibility.** Before requesting review, do a keyboard only pass on the
page you changed: tab through it, confirm every interactive element is
reachable, the focus ring is visible on all of them, and the order matches the
visual order. Then check it at 320px width. Full method in
[`docs/ACCESSIBILITY.md`](docs/ACCESSIBILITY.md).

---

## What gets rejected

Not to be discouraging. These are the things that come up, and knowing them in
advance saves you the work.

**Rejected outright, no discussion needed:**

- Em dashes or en dashes.
- `outline: none` or `outline: 0`. A single colour focus ring fails on this
  palette, so the two tone ring is the only working indicator. Removing it
  removes the only thing a keyboard user has to locate themselves.
- Any third party embed. Links only. One embed sets cookies and drags a consent
  banner, a cookie policy, and a processor register onto a site that needs
  none of them. The cost is the compliance surface, not the embed.
- Removing the `operator` field from the ecosystem model, or making it optional
  or defaulted. It is a legal control.
- `pull_request_target` in any workflow.
- Analytics, cookies, local storage, session storage, or any form.
- Charitable, 501(c)(3), tax deductible, or donation language. No determination
  letter exists and no entity exists.
- A page file named `something.html` rather than `something/index.html`.

**Rejected as written, but worth a conversation first:**

- Adding a framework, a build step, a package manager, or a dependency. The
  reasoning against is in `LOCK.md` item 7, and so is the trigger that would
  revisit it. If the trigger has fired, say so and the answer may be yes.
- Adding a page. Five are built and five are reserved. A sixth is a decision.
- Changing a colour token. Every value is bound to a computed contrast table.
  Changing one means recomputing the whole table, which is fine, but it has to
  actually happen.
- Building anything in the reserved list: members, calendar, mailing list,
  donations, per initiative detail pages, dark mode.
- Dark mode specifically. It is reserved and the token structure already
  supports it. Building it early spends the budget before the site exists.

**Usually accepted, quickly:**

- Typos, broken links, and factual corrections.
- Accessibility fixes with a stated criterion.
- Clarity improvements to documentation.
- Anything that makes a locked decision more legible without changing it.

---

## The AI assisted workflow

This project documents its own AI assisted contribution workflow in public, in
[`prompts/`](prompts/). Two files: how to ramp an architect session on this
project, and the shape of an executor prompt.

This exists because the workflow is real and pretending otherwise would be
dishonest on a site about high integrity communities. If you use an assistant,
those files describe how this project does it and you may find them useful. If
you do not, ignore them completely. **Nothing about contributing here requires
them**, and a hand written pull request is not held to a different standard
than a generated one. The standard is the same either way: you signed off on
it, so it is yours.

---

## Reporting a security issue

Do not open a public issue. Contact the operator directly through the route on
`/contact/` once the site is live, or through the repository owner's GitHub
profile until then.

Known and accepted: this site cannot set custom HTTP response headers, because
GitHub Pages does not support them. That is a deliberate, documented gap with a
written trigger, not an oversight. See `LOCK.md` item 8 before reporting it.

---

## Code of conduct

Be decent. Assume good faith, disagree about the work rather than the person,
and take a break before replying when a thread gets hot.

The foundation's stated purpose is high integrity communities. A repository
that does not manage itself that way is not a good advertisement for the idea.
