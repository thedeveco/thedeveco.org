# RAMPUP.md

Fast context load. Hard cap 3,000 characters. Keep it that way.

## What this is

The website for **devEco Foundation**, a non profit that **does not legally
exist yet**. Five static pages at launch, specified for a destination two to
three tiers up within eighteen months.

> devEco Foundation is an ecosystem of high integrity communities, governed by
> open source principles. Built by developers, for developers.

Plain HTML and CSS. No build step, no dependencies, no JavaScript. GitHub
Pages, deployed on merge to `main`.

## Read in this order

1. `LOCK.md`, eight locked decisions with reasoning. Read it properly.
2. `HANDOFF.md`, where the project actually is right now.
3. `CLAUDE.md`, working instructions and the do-not-touch section.
4. `ROADMAP.md`, phases, scheduled decisions D1 and D2, open questions.
5. `CHANGELOG.md`, what shipped and what was decided.

Then as needed: `docs/BRAND.md`, `docs/ACCESSIBILITY.md`,
`docs/LEGAL-PLAYBOOK.md`, `docs/LAUNCH-CHECKLIST.md`.

Roles and review process: `prompts/ARCHITECT-RAMPUP.md`. Prompt shape:
`prompts/EXECUTOR-TEMPLATE.md`.

## Four things that will catch you out

1. **The tier gap is deliberate.** Build the cheap durable things now, reserve
   the expensive ones. Optimising for the launch shape is usually wrong.
2. **No entity exists.** That is why the site collects nothing, why there is no
   donation route, why the `operator` field exists, and why copyright sits with
   an individual. Any plan assuming an entity is blocked.
3. **Locked means locked.** Changing one is its own decision, recorded in
   `CHANGELOG.md`, never folded into other work.
4. **The stack is a decision, not an accident.** Reasoning and migration
   trigger in `LOCK.md` item 7. Read it before proposing a framework.

## Do not touch

- No third party embeds. Anywhere. Links only.
- Never `outline: none` or `outline: 0`.
- Never `pull_request_target`.
- Never remove or weaken the `operator` field.

Reasons for all four are in `CLAUDE.md`. Each is checked in
`.github/workflows/checks.yml`.

## Absolute conventions

No em dashes, no en dashes, anywhere. Conventional Commits. Kebab case
branches. Squash merge. `git commit -s` on every commit, DCO not a CLA. Dates
`YYYY-MM-DD`. Sentence case headings. Lowercase `dev` plus a capitalised token:
devEco, devAnon, devOSH.

## Before every commit

```bash
python3 -c "
import pathlib
hits=[f'{p}:{i}' for p in pathlib.Path('.').rglob('*') if p.is_file() and '.git' not in p.parts
      for i,l in enumerate(p.read_text(errors='ignore').splitlines(),1) if '\u2014' in l or '\u2013' in l]
print('\n'.join(hits) if hits else 'clean')"
```

Prints `clean` or `path:line`. Do not substitute a grep, and prove any checker
works before trusting it.
