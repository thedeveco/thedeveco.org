# Executor prompt template

The required shape of an executor prompt on thedeveco.org.

One prompt is one session is one unit of work is one pull request. An executor
session starts with no memory of any previous session, so a prompt has to be
self contained: a fresh session with only this prompt and a checkout must be
able to finish the work without asking anything.

Nothing about contributing to this project requires this file. See
[`../CONTRIBUTING.md`](../CONTRIBUTING.md) for the ordinary route.

---

## The nine sections

Every section is required. The two most often left out are the two that
actually prevent damage: **files that must not change**, and the **exact
`gh pr create` command**. Without the first, scope creeps. Without the second,
you get a branch pushed and no pull request, or a pull request with an empty
body.

1. Ramp up
2. Objective, one or two sentences
3. Acceptance criteria
4. Files that change
5. Files that must not change
6. Branch name and commit type
7. Verification
8. Bible file updates, named exactly
9. The pull request step

---

## The template

Copy from here. Replace everything in angle brackets. Delete nothing.

````markdown
# <short title of the unit of work>

## Ramp up

Read these before doing anything, in this order:

- `LOCK.md`, the eight locked decisions. Nothing in this task changes any of
  them.
- `HANDOFF.md`, current state.
- `CLAUDE.md`, working instructions and the do-not-touch section.
- `ROADMAP.md`, phases and open questions.
- `CHANGELOG.md`, what shipped and what was decided.
- <any docs/ file this task actually needs>

Do not read the whole repository. Read these, then start.

## Objective

<One or two sentences. One coherent unit of work. If it needs three sentences
or an "and also", it is two units, and this prompt should be split.>

## Acceptance criteria

- [ ] <Testable. A person or a command can determine yes or no.>
- [ ] <Not "the page looks right". Either a command, a measurable value, or a
      specific observation.>
- [ ] The em dash and en dash check returns `clean`.
- [ ] `.github/workflows/checks.yml` passes locally where it can be run.
- [ ] No locked decision changed. If one needed to, the work stopped and asked.

## Files that change

- `<exact/path.md>` <what changes in it>
- `<exact/path.yml>` <what changes in it>

## Files that must not change

- `LOCK.md`, unless this task is explicitly a lock change.
- `LICENSE`, `LICENSE-CONTENT`.
- <every other file this task has no business touching>

If the work seems to require touching one of these, stop and say so rather than
touching it.

## Branch and commit

Branch: `<type>/<kebab-case-description>`
Commit type: `<type>(<scope>):`

Conventional Commits. Imperative mood, lowercase after the colon, no trailing
period, subject under 72 characters. Sign off every commit with `git commit -s`.

## Verification

Run these and report the output. Do not summarise, paste it.

```bash
python3 -c "
import pathlib
hits=[f'{p}:{i}' for p in pathlib.Path('.').rglob('*') if p.is_file() and '.git' not in p.parts
      for i,l in enumerate(p.read_text(errors='ignore').splitlines(),1) if '\u2014' in l or '\u2013' in l]
print('\n'.join(hits) if hits else 'clean')"
```

<any task specific verification: character counts, a contrast recomputation, a
find command, a local server check>

## Bible file updates

- `CHANGELOG.md`: add an entry under `[Unreleased]` dated `<YYYY-MM-DD>`
  recording <exactly what>.
- `HANDOFF.md`: overwrite in full. State what just shipped, what is next, and
  anything the next session will trip over. Hard cap 4,000 characters, target
  3,600.
- `ROADMAP.md`: <name the section and what changes, or write "no change">.
- `README.md`: <name the section and what changes, or write "no change">.
- `CLAUDE.md`: <name the section and what changes, or write "no change">.

Do not write "update the bible files as needed". Name the file, the section,
and the content.

## Open the pull request

```bash
gh pr create \
  --base main \
  --head <branch name> \
  --title "<type>(<scope>): <subject>" \
  --body "$(cat <<'EOF'
## What this does

<one paragraph>

## Acceptance criteria

- [x] <criterion, checked>
- [x] <criterion, checked>

## Verification

Em dash and en dash check: `clean`

<any other verification output>

## Notes

<anything the reviewer should know: a judgement call made, something that
turned out differently than the prompt assumed, something deliberately left
undone>
EOF
)"
```

Open it ready for review, not as a draft. Report the pull request URL.
````

---

## A worked example

A real, small unit of work: the type scale is currently undefined in
`docs/BRAND.md` and was deliberately not invented at bootstrap.

````markdown
# Define the type scale in docs/BRAND.md

## Ramp up

Read `LOCK.md`, `HANDOFF.md`, `CLAUDE.md`, `ROADMAP.md`, `CHANGELOG.md`, and
`docs/BRAND.md`.

## Objective

Define the type scale, line heights, and heading sizes in `docs/BRAND.md`,
replacing the "Not yet defined" note in the Type section.

## Acceptance criteria

- [ ] A named scale with explicit values for body, small, and headings h1
      through h4.
- [ ] Line heights specified for body and for headings.
- [ ] Every size expressed in relative units. No px values for type.
- [ ] Body measure stays capped at 68ch. The scale does not contradict it.
- [ ] The "Not yet defined" paragraph is removed, not merely edited around.
- [ ] Nothing else in `docs/BRAND.md` changes. No token value moves, so the
      contrast table and its verification date stay exactly as they are.
- [ ] The em dash and en dash check returns `clean`.

## Files that change

- `docs/BRAND.md`, the Type section only.
- `CHANGELOG.md`, one entry.
- `HANDOFF.md`, overwritten.

## Files that must not change

- `LOCK.md`. This is a brand detail, not a lock change. The token set is
  locked; the type scale was explicitly left open.
- Every other file in the repository.

## Branch and commit

Branch: `docs/brand-type-scale`
Commit type: `docs(brand):`

## Verification

The em dash and en dash check, plus:

```bash
grep -n "Not yet defined" docs/BRAND.md || echo "removed"
```

## Bible file updates

- `CHANGELOG.md`: entry under `[Unreleased]` dated with today's date, recording
  that the type scale was defined and that no token value changed.
- `HANDOFF.md`: overwrite in full.
- `ROADMAP.md`, `README.md`, `CLAUDE.md`: no change.

## Open the pull request

```bash
gh pr create \
  --base main \
  --head docs/brand-type-scale \
  --title "docs(brand): define the type scale" \
  --body "$(cat <<'EOF'
## What this does

Defines the type scale, line heights, and heading sizes in docs/BRAND.md. These
were deliberately left undefined at bootstrap rather than guessed. No token
value changed, so the contrast table and its verification date are untouched.

## Acceptance criteria

- [x] Scale defined for body, small, and h1 through h4
- [x] Line heights specified
- [x] Relative units only
- [x] 68ch measure cap unaffected
- [x] "Not yet defined" paragraph removed

## Verification

Em dash and en dash check: `clean`

## Notes

<any judgement calls made>
EOF
)"
```
````

---

## Common failures

**The prompt was too big.** Symptom: the session runs long, the diff sprawls,
and half the acceptance criteria come back "partially". Fix: split earlier. Two
small prompts beat one that needs a correction prompt after it.

**Files that must not change was left vague.** Symptom: an unrequested
improvement to a file nobody asked about. It is often a genuine improvement,
and it still needs reverting, because unrequested improvements are how locked
decisions move without anyone deciding.

**The bible update said "as needed".** Symptom: no `CHANGELOG.md` entry, or a
`HANDOFF.md` that still describes the previous session. Fix: name the file, the
section, and the content in the prompt.

**The pull request step was missing or partial.** Symptom: a pushed branch and
no pull request, or a pull request with an empty body. Fix: paste the exact
command into the prompt, including the body heredoc.

**The verification was summarised instead of pasted.** "All checks passed" is
not evidence. Ask for the output.
