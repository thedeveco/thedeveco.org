#!/usr/bin/env bash
#
# apply-thedeveco-bootstrap.sh
#
# Applies PR #1 for github.com/thedeveco/thedeveco.org: documentation,
# configuration, licensing, and the contributor pack. No site code.
#
# Generated 2026-07-23. Payload sha256 is verified before extraction.
#
# Usage, from a directory that is NOT inside the repo:
#
#   bash apply-thedeveco-bootstrap.sh /path/to/thedeveco.org
#
# Flags:
#   --yes       skip the confirmation prompt before pushing
#   --no-push   stop after the local commit, print the remaining commands
#   --force     proceed even if the git remote does not look like the target
#
set -euo pipefail

PAYLOAD_SHA256="8c669da8bcff403fd603e6aa4a6fb8c69263afb375bf573a36ad66115da5ce80"
BRANCH="chore/bootstrap-repo"
COMMIT_SUBJECT="chore(repo): bootstrap bible files, licensing, and contributor pack"
PR_TITLE="chore(repo): bootstrap bible files, licensing, and contributor pack"

REPO_DIR=""
ASSUME_YES=0
NO_PUSH=0
FORCE=0

for arg in "$@"; do
  case "$arg" in
    --yes)     ASSUME_YES=1 ;;
    --no-push) NO_PUSH=1 ;;
    --force)   FORCE=1 ;;
    -*)        echo "Unknown flag: $arg" >&2; exit 2 ;;
    *)         REPO_DIR="$arg" ;;
  esac
done

say()  { printf '\n\033[1m%s\033[0m\n' "$*"; }
ok()   { printf '  ok    %s\n' "$*"; }
warn() { printf '  warn  %s\n' "$*"; }
die()  { printf '\n  FAIL  %s\n\n' "$*" >&2; exit 1; }

# ---------------------------------------------------------------------------
# 0. Portable helpers. macOS and Linux differ on both of these.
# ---------------------------------------------------------------------------

b64decode() {
  if base64 --decode </dev/null >/dev/null 2>&1; then base64 --decode
  else base64 -D
  fi
}

sha256of() {
  if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | awk '{print $1}'
  elif command -v shasum   >/dev/null 2>&1; then shasum -a 256 "$1" | awk '{print $1}'
  else echo "UNAVAILABLE"
  fi
}

# ---------------------------------------------------------------------------
# 1. Locate and validate the repository
# ---------------------------------------------------------------------------

say "1. Locating the repository"

[ -n "$REPO_DIR" ] || die "Pass the path to your thedeveco.org checkout as the first argument."
[ -d "$REPO_DIR" ] || die "Not a directory: $REPO_DIR"

cd "$REPO_DIR"
REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || die "$REPO_DIR is not inside a git work tree."
cd "$REPO_ROOT"
ok "repository root: $REPO_ROOT"

# Refuse to run if this script lives inside the work tree. git add -A would
# otherwise sweep the script itself into the commit.
SCRIPT_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/$(basename "${BASH_SOURCE[0]}")"
case "$SCRIPT_PATH" in
  "$REPO_ROOT"/*) die "This script is inside the repository at $SCRIPT_PATH. Move it outside the work tree and run it again, so it does not end up in the commit." ;;
esac
ok "script is outside the work tree"

REMOTE="$(git remote get-url origin 2>/dev/null || echo none)"
case "$REMOTE" in
  *thedeveco/thedeveco.org*) ok "remote: $REMOTE" ;;
  *)
    if [ "$FORCE" -eq 1 ]; then warn "remote does not look like thedeveco/thedeveco.org: $REMOTE (continuing, --force)"
    else die "Remote does not look like thedeveco/thedeveco.org: $REMOTE. Re-run with --force if this is intentional."
    fi
    ;;
esac

# ---------------------------------------------------------------------------
# 2. Git sync block. Read only. Nothing is changed in this section.
# ---------------------------------------------------------------------------

say "2. Git sync"

if [ -n "$(git status --porcelain)" ]; then
  git status --short
  die "Working tree is not clean. Commit, stash, or discard the above first."
fi
ok "working tree clean"

git fetch origin --prune
ok "fetched origin"

DEFAULT_BRANCH="main"
git checkout "$DEFAULT_BRANCH"
git pull --ff-only origin "$DEFAULT_BRANCH"
ok "on $DEFAULT_BRANCH, up to date"

if git show-ref --verify --quiet "refs/heads/$BRANCH"; then
  die "Branch $BRANCH already exists locally. Delete it or rename it, then re-run."
fi
ok "branch $BRANCH is free"

# ---------------------------------------------------------------------------
# 3. Create the branch and extract the payload
# ---------------------------------------------------------------------------

say "3. Creating branch and extracting files"

git checkout -b "$BRANCH"
ok "created $BRANCH"

TMPDIR_APPLY="$(mktemp -d)"
trap 'rm -rf "$TMPDIR_APPLY"' EXIT

sed -n '/^__PAYLOAD_BEGIN__$/,/^__PAYLOAD_END__$/p' "$SCRIPT_PATH" \
  | sed '1d;$d' \
  | b64decode > "$TMPDIR_APPLY/payload.tgz"

ACTUAL_SHA="$(sha256of "$TMPDIR_APPLY/payload.tgz")"
if [ "$ACTUAL_SHA" = "UNAVAILABLE" ]; then
  warn "no sha256 tool found, skipping payload integrity check"
elif [ "$ACTUAL_SHA" != "$PAYLOAD_SHA256" ]; then
  die "Payload checksum mismatch. Expected $PAYLOAD_SHA256, got $ACTUAL_SHA. The script may be truncated or corrupted."
else
  ok "payload sha256 verified: $ACTUAL_SHA"
fi

tar -xzf "$TMPDIR_APPLY/payload.tgz" -C "$REPO_ROOT"
ok "extracted 19 files"

# ---------------------------------------------------------------------------
# 4. Verification. Prove the checker works, then trust it.
# ---------------------------------------------------------------------------

say "4. Verification"

DASH_CHECK='
import pathlib
hits=[f"{p}:{i}" for p in pathlib.Path(".").rglob("*") if p.is_file() and ".git" not in p.parts
      for i,l in enumerate(p.read_text(errors="ignore").splitlines(),1) if "\u2014" in l or "\u2013" in l]
print("\n".join(hits) if hits else "clean")
'

# Prove it. A verification you have not verified is worse than none. Note the
# scratch file is written by python3, not by printf: /bin/sh printf does not
# expand \x escapes and silently writes the literal characters instead, which
# produces a false clean.
python3 -c "open('scratch-dash-probe.txt','w',encoding='utf-8').write('probe \u2014 em\nprobe \u2013 en\n')"
PROBE_RESULT="$(python3 -c "$DASH_CHECK")"
rm -f scratch-dash-probe.txt

case "$PROBE_RESULT" in
  *scratch-dash-probe*) ok "dash checker proved: it detected the planted characters" ;;
  *) die "The dash checker reported '$PROBE_RESULT' on a file that contains an em dash. The checker is broken. Do not trust the result below." ;;
esac

DASH_RESULT="$(python3 -c "$DASH_CHECK")"
if [ "$DASH_RESULT" = "clean" ]; then
  ok "dash check: clean"
else
  echo "$DASH_RESULT"
  die "Em dash or en dash found. Fix before committing."
fi

BAD_MARKUP="$(find . -type f -not -path './.git/*' \( -name '*.html' -o -name '*.css' \) || true)"
if [ -n "$BAD_MARKUP" ]; then echo "$BAD_MARKUP"; die "No .html or .css belongs in this pull request. That is PR #2."; fi
ok "no .html or .css in the diff"

for pair in "CLAUDE.md 16000" "RAMPUP.md 3000" "HANDOFF.md 4000"; do
  set -- $pair
  n="$(wc -c < "$1" | tr -d ' ')"
  [ "$n" -le "$2" ] || die "$1 is $n characters, over its $2 cap."
  ok "$1: $n characters, cap $2"
done

CLAUDE_CHARS="$(wc -c < CLAUDE.md | tr -d ' ')"
[ "$CLAUDE_CHARS" -ge 10000 ] || die "CLAUDE.md is $CLAUDE_CHARS characters, under the 10000 floor."

if grep -rn 'pull_request_target' .github/ | grep -qv ':[0-9]*: *#'; then
  die "pull_request_target found outside a comment."
fi
ok "no pull_request_target"

say "5. Review the change"
git add -A
git status --short
echo
git diff --cached --stat

# ---------------------------------------------------------------------------
# 6. Commit
# ---------------------------------------------------------------------------

say "6. Commit"

git commit -s -m "$COMMIT_SUBJECT" -m "Documentation, configuration, licensing, and the contributor pack for
devEco Foundation. No site code, no HTML, no CSS.

Includes LOCK.md recording the eight decisions that cannot change without an
explicit decision in CHANGELOG.md, the contrast table verified 2026-07-23, and
the contributor pack documenting this project's AI assisted workflow in public.

Open questions 6 (LCP threshold) and 7 (GitHub Pages header limitation) were
resolved against external sources and are recorded in ROADMAP.md."

ok "committed on $BRANCH"
git --no-pager log -1 --stat | head -40

if [ "$NO_PUSH" -eq 1 ]; then
  say "Stopping before push, as requested"
  cat <<'REMAINING'

Run these when ready:

  git push -u origin chore/bootstrap-repo
  gh pr create --base main --head chore/bootstrap-repo --title "chore(repo): bootstrap bible files, licensing, and contributor pack" --body-file /dev/stdin

REMAINING
  exit 0
fi

# ---------------------------------------------------------------------------
# 7. Push and open the pull request
# ---------------------------------------------------------------------------

if [ "$ASSUME_YES" -eq 0 ]; then
  say "7. Push and open the pull request"
  printf '  Push %s to origin and open a pull request? [y/N] ' "$BRANCH"
  read -r reply
  case "$reply" in
    [yY]|[yY][eE][sS]) : ;;
    *) echo; echo "  Stopped. The commit is on $BRANCH locally. Push when ready."; exit 0 ;;
  esac
fi

git push -u origin "$BRANCH"
ok "pushed"

command -v gh >/dev/null 2>&1 || die "gh CLI not found. The branch is pushed. Open the pull request manually with the title: $PR_TITLE"

gh pr create \
  --base main \
  --head "$BRANCH" \
  --title "$PR_TITLE" \
  --body "$(cat <<'PRBODY'
## What this does

Bootstraps the repository for devEco Foundation. Documentation, configuration,
licensing, and the contributor pack. **No site code, no HTML, no CSS.** The
site ships in PR #2.

## Manifest

Bible files and the contract lock:

- `CLAUDE.md`, executor instructions, 15,153 characters, with a do-not-touch
  section covering third party embeds, `outline: none`, `pull_request_target`,
  and the `operator` field.
- `README.md`, public facing, with the license split stated at the top.
- `ROADMAP.md`, phases, scheduled decisions D1 and D2, reserved features, the
  eight open questions, and the four recorded deviations.
- `CHANGELOG.md`, dated bootstrap entry under `[Unreleased]`.
- `LOCK.md`, all eight locked items.
- `RAMPUP.md`, 2,757 characters, cap 3,000.
- `HANDOFF.md`, 3,592 characters, cap 4,000, target 3,600.

Licensing and contribution:

- `LICENSE` (MIT, code) and `LICENSE-CONTENT` (CC BY 4.0, content).
- `CONTRIBUTING.md`, DCO sign off, no CLA.
- `prompts/ARCHITECT-RAMPUP.md` and `prompts/EXECUTOR-TEMPLATE.md`.

Documentation and CI:

- `docs/BRAND.md`, full three tier token set and the contrast table verified
  2026-07-23.
- `docs/ACCESSIBILITY.md`, WCAG 2.2 AA target and testing method.
- `docs/LEGAL-PLAYBOOK.md`, legal posture and the consent architecture.
- `docs/LAUNCH-CHECKLIST.md`.
- `.github/workflows/deploy.yml`, Pages deploy on merge to `main`, read only by
  default, all actions pinned to full commit SHAs.
- `.github/workflows/checks.yml`, pull request checks, `pull_request` only.
- `.gitignore`.

## Verification

- Em dash and en dash check: `clean`. The checker was proved against a planted
  scratch file before being trusted.
- Contrast table independently recomputed. All thirteen pairs and the three
  focus ring figures match to two decimal places.
- Two tone focus ring verified to clear 3:1 on all eight defined surfaces.
- No `.html`, no `.css`, no page copy in the diff.
- No `pull_request_target` outside explanatory comments.
- Character caps met on `CLAUDE.md`, `RAMPUP.md`, and `HANDOFF.md`.

## Decisions recorded in this PR

Four judgement calls, all noted in `CHANGELOG.md`:

1. Tier 3 component tokens were derived. The source supplied tiers 1 and 2
   while requiring three tiers. Every value aliases a tier 2 token, no new
   colour, no contrast pair changed.
2. `.github/workflows/checks.yml` was added beyond the original manifest, so
   that several absolute rules are enforced by something rather than nothing.
3. `deploy.yml` carries a guard job that skips publishing while there is no
   `index.html`, making the repo safe to enable Pages on at any time.
4. Decision D1 was given a backstop review date of 2027-01-23, so the generator
   decision cannot be deferred indefinitely by its triggers never firing.

## Open questions

Carried in `ROADMAP.md`. Two resolved in this PR, six still open.

1. **Entity formation.** Not started, no timeline. Blocks the policy pack, the
   domain handover, the organisation handover, donations, all charitable
   language, naming a data controller, the mailing list, and copyright
   reassignment. **Open.**
2. **Domain handover.** thedeveco.org is held by the operator. Needs a named
   owner and a target date. **Open.**
3. **GitHub organisation handover.** Same problem, same fix. **Open.**
4. **Per platform account ownership**, for the `operator` field. Nine entries,
   mixed ownership. **Open.**
5. **Which entity receives Patreon funds.** Blocks the Patreon ecosystem entry
   outright. **Open and blocking.**
6. **LCP threshold, 2.0s versus 2.5s. Resolved 2026-07-23.** Google's
   documented threshold is 2.5s at the 75th percentile, confirmed against
   web.dev. The claimed March 2026 tightening to 2.0s does not appear in
   Google's documentation. The internal 2.0s budget stays as a deliberate
   margin.
7. **GitHub Pages custom header limitation. Resolved 2026-07-23.** Confirmed
   unsupported. No `.htaccess`, no `_headers` file, no dashboard setting. A
   meta tag CSP is the only route, `frame-ancestors` is ignored in it, and a
   meta CSP does not apply to content appearing before it. Accepted gap, with
   decision D2 as the trigger that closes it.
8. **devAnon and devOSH copy.** None supplied. Blocks PR #2, did not block this
   one. **Open and blocking phase 1.**

## Notes for the reviewer

`CLAUDE.md` sits at 15,153 of its 16,000 character ceiling, leaving under 900
characters of headroom. Worth deciding whether to trim before PR #2 adds to it.

The type scale in `docs/BRAND.md` and the font metric override values are
deliberately left undefined rather than guessed. `CNAME` was deliberately not
created, because the domain handover is unresolved.
PRBODY
)"

say "Done"
echo "  Branch: $BRANCH"
echo "  Squash merge only."
echo
exit 0

# The payload follows. Do not edit anything below this line.
__PAYLOAD_BEGIN__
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
/vz/X0hTAABYAgA=
__PAYLOAD_END__
