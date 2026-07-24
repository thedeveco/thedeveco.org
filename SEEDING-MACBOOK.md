# Seeding thedeveco.org, MacBook runbook

Order matters in one place, so read step 6 before you start step 3.

---

## 0. Before you begin

- You are an owner or admin on the `thedeveco` organisation.
- `git` and `gh` are installed. `gh auth status` returns authenticated.
- Your git identity is the one you want on DCO sign offs from here on:

  ```sh
  git config --global user.name
  git config --global user.email
  ```

---

## 1. Prepare the folder

Download `thedeveco-org-pr1` and unzip it somewhere outside any repo, for
example `~/Downloads/thedeveco-org-pr1`.

Strip macOS metadata before uploading anything. The GitHub web uploader does
not respect `.gitignore`, so a stray `.DS_Store` will land in the commit.

```sh
cd ~/Downloads/thedeveco-org-pr1
find . -name '.DS_Store' -delete
find . -name '._*' -delete
ls -la
```

You should see 19 files across 4 locations:

```
.gitignore
CHANGELOG.md   CLAUDE.md   CONTRIBUTING.md   HANDOFF.md
LICENSE        LICENSE-CONTENT               LOCK.md
RAMPUP.md      README.md                     ROADMAP.md
.github/workflows/checks.yml
.github/workflows/deploy.yml
docs/ACCESSIBILITY.md   docs/BRAND.md
docs/LAUNCH-CHECKLIST.md   docs/LEGAL-PLAYBOOK.md
prompts/ARCHITECT-RAMPUP.md   prompts/EXECUTOR-TEMPLATE.md
```

---

## 2. Make hidden files visible in Finder

`.gitignore` and `.github/` are hidden by default, and you cannot drag what you
cannot see.

In Finder, press **Cmd + Shift + Period**. Press it again afterwards to
re-hide.

---

## 3. Upload to GitHub

Go to `github.com/thedeveco/thedeveco.org`, then **Add file**, then **Upload
files**.

**Drag the contents of the folder, not the folder itself.** Select everything
inside `thedeveco-org-pr1` (including `.gitignore`, `.github`, `docs`, and
`prompts`) and drop it into the uploader. Nested paths are preserved.

Commit directly to `main`. Use this as the commit message:

```
chore(repo): bootstrap bible files, licensing, and contributor pack
```

And paste this into the extended description box, because the web UI will not
add it for you and every commit on this repo is meant to carry it:

```
Documentation, configuration, licensing, and the contributor pack for
devEco Foundation. No site code, no HTML, no CSS.

Signed-off-by: Your Name <your.email@example.com>
```

### If the workflow files will not upload

Some browsers drop dot directories on drag and drop. If `.github/` does not
appear in the file list, upload everything else, then create the two workflow
files by hand:

**Add file**, then **Create new file**. In the filename box type
`.github/workflows/deploy.yml`. GitHub creates the directories as you type the
slashes. Paste the contents, commit. Repeat for
`.github/workflows/checks.yml`.

---

## 4. Verify the seed

On the repository home page, confirm:

- 19 files, matching the tree in step 1.
- `.github/workflows/` contains both YAML files.
- No `.DS_Store` anywhere.
- The README renders and the license split table is at the top.

Then open the **Actions** tab. The `deploy` workflow will have run on the push
to `main`. It should show a green run whose `guard` job emitted a notice saying
there is no `index.html` and the deploy was skipped. That is correct behaviour,
not a failure. `checks` will not have run, because it only triggers on pull
requests.

---

## 5. Do not enable GitHub Pages yet

Settings, Pages. Leave it off until the site ships. The deploy guard makes
enabling it early harmless, but there is no reason to.

---

## 6. Now enable branch protection

**After the seed commit, not before.** If you set this up first, the web upload
to `main` in step 3 gets blocked and you will be debugging the wrong thing.

Settings, Rules, Rulesets, New branch ruleset. Target `main`. Enable:

- Restrict deletions
- Block force pushes
- Require a pull request before merging
- Allowed merge method: **squash only**
- Require status checks to pass, and add the `conventions` check once it has
  run at least once on a pull request (it will not be selectable before then,
  so come back after PR #2 opens)

Settings, Actions, General. Set **Workflow permissions** to **Read repository
contents and packages permissions**.

---

## 7. Fresh local clone

```sh
cd ~/your/projects/dir
git clone git@github.com:thedeveco/thedeveco.org.git
cd thedeveco.org
```

Confirm the seed landed intact and the conventions hold:

```sh
git log --oneline -1
find . -type f -not -path './.git/*' | wc -l

python3 -c "
import pathlib
hits=[f'{p}:{i}' for p in pathlib.Path('.').rglob('*') if p.is_file() and '.git' not in p.parts
      for i,l in enumerate(p.read_text(errors='ignore').splitlines(),1) if '\u2014' in l or '\u2013' in l]
print('\n'.join(hits) if hits else 'clean')"
```

Expect one commit, `19`, and `clean`.

---

## 8. Start the architect session

Open a fresh Claude Chat session. Attach the twelve files listed in
`ARCHITECT-RAMPUP-PROMPT.md`, paste that prompt as your first message, and send.

Every Claude Code session after that runs in this clone:

```sh
cd ~/your/projects/dir/thedeveco.org
claude
```

One executor prompt per session. Fresh session each time. Squash merge each PR
yourself, then pull `main` before the next one.
