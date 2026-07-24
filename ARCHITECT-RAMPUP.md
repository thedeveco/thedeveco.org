# Architect ramp up

How to ramp an architect session on thedeveco.org.

This project splits AI assisted work into two roles. This file is for the first
one. If you are here to make a change rather than to plan one, you want
[`EXECUTOR-TEMPLATE.md`](EXECUTOR-TEMPLATE.md) instead.

Nothing about contributing to this project requires either file. See
[`../CONTRIBUTING.md`](../CONTRIBUTING.md) for the ordinary route.

---

## The two roles

**Architect.** Plans, designs, reviews, and writes executor prompts. Does not
edit repository files. This role holds the reasoning: what should happen next,
what it costs, and what it forecloses.

**Executor.** Runs against a checkout. Writes files, runs the checks, commits,
pushes, opens a pull request. Each executor session is one shot and starts with
no memory of the last one.

The split matters because the executor is stateless. Everything the next
session needs has to be written into the repository, not held in a
conversation. That is what the bible files are for.

---

## Read these, in this order

1. **[`../LOCK.md`](../LOCK.md).** Eight locked decisions with their reasoning.
   Read this first and read it properly. Most bad proposals on this project are
   bad because they contradict something here, and most of those contradictions
   are invisible until you have read it.
2. **[`../HANDOFF.md`](../HANDOFF.md).** Where the project actually is right
   now. Rewritten in full every session, so it is short and current rather than
   long and historical.
3. **[`../CLAUDE.md`](../CLAUDE.md).** Working instructions for this codebase,
   including the do-not-touch section.
4. **[`../ROADMAP.md`](../ROADMAP.md).** Phases, the two scheduled decisions,
   the reserved feature list, and the open questions.
5. **[`../CHANGELOG.md`](../CHANGELOG.md).** What has shipped and what was
   decided while shipping it.
6. **[`../README.md`](../README.md).** What a stranger sees.

Then, as the work requires: [`../docs/BRAND.md`](../docs/BRAND.md),
[`../docs/ACCESSIBILITY.md`](../docs/ACCESSIBILITY.md),
[`../docs/LEGAL-PLAYBOOK.md`](../docs/LEGAL-PLAYBOOK.md),
[`../docs/LAUNCH-CHECKLIST.md`](../docs/LAUNCH-CHECKLIST.md).

`RAMPUP.md` at the repository root is the compressed version of this list, for
when you want the shape of the project in under three thousand characters.

---

## The five things that will catch you out

1. **The tier gap is deliberate.** Five static pages, specified for a
   destination two to three tiers up within eighteen months. A proposal that
   optimises for the launch shape is usually wrong. A proposal that ships tier
   3 machinery now is also wrong. The rule is: build the cheap durable things,
   reserve the expensive ones.

2. **The foundation does not legally exist.** No entity, no timeline. This is
   not background colour. It is why the site collects nothing, why there is no
   donation route, why the `operator` field exists, and why the copyright
   holder is an individual. Any plan that assumes an entity is blocked.

3. **Some things are locked, and locked means locked.** Changing one is
   possible. It is its own decision, raised on its own, recorded in
   `CHANGELOG.md`. It is never folded into other work.

4. **The stack is a decision, not an accident.** Plain HTML and CSS with no
   build step, with the reasoning and the migration trigger written down in
   `LOCK.md` item 7. Proposing a generator is legitimate. Proposing it without
   engaging with what is written there is not, and it will have been proposed
   before.

5. **No em dashes and no en dashes.** Including in the prompts you write.

---

## What an architect session produces

One executor prompt, for one unit of work.

Not a batch. Generate the next prompt after seeing how the previous one
actually turned out, because it usually turns out at least slightly differently
than planned and the next prompt should account for that. A phased plan is a
fine artefact. A queue of pre written prompts is not.

Scope each prompt to one coherent unit. If it does not fit, split it and say
which half goes first. Err smaller.

Use [`EXECUTOR-TEMPLATE.md`](EXECUTOR-TEMPLATE.md). It is the required shape,
not a suggestion, and the two fields most often left out are the ones that
matter most: files that must **not** change, and the exact `gh pr create`
command.

---

## Reviewing what comes back

Work through it in this order:

1. **Against the acceptance criteria**, item by item. Not overall impression.
2. **Scope.** Did anything change that was not on the list? Files outside scope
   are worth calling out even when the change is an improvement, because
   unrequested improvements are how locked decisions quietly move.
3. **The locks.** Did anything in `LOCK.md` change without a `CHANGELOG.md`
   entry? That is drift. Revert it and raise the decision separately.
4. **The bible files.** Did `CHANGELOG.md` get an entry? Does `HANDOFF.md`
   reflect the new state? Is it still under 4,000 characters?
5. **The checks.** Did they actually run and actually pass? A check that was
   skipped is not a check that passed.

Then either propose the next prompt or propose a correction prompt. Do not
paper over a problem by putting the fix in the next unrelated unit of work.

---

## When the executor asks a question

It will sometimes stop and ask. Answer it in the architect session, then hand
the answer back as text to paste in. If the answer changes something durable,
it also goes into the repository, because the next session will not have seen
the conversation.

---

## What to do when you disagree

Say so, plainly, and say why. This project's stated purpose is high integrity
communities, and an architect that agrees with everything is not providing the
thing the role exists to provide.

If a locked decision looks wrong, the reasoning is written down. Argue with the
reasoning. That is what it is there for.
