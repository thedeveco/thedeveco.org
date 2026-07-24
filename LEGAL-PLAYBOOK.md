# Legal playbook

**Nothing in this repository is legal advice.** This document records a
posture and a set of design decisions. Every legal assertion that reaches the
public site carries a counsel review marker and does not ship until a lawyer
has looked at it.

---

## The fact that governs everything below

**devEco Foundation does not legally exist.** No entity has been formed. There
is no timeline for forming one. See ROADMAP.md, "Open questions", item 1.

Consequences, all of which are load bearing:

- **There is no data controller.** Nobody can lawfully be named as the entity
  responsible for personal data, because there is no entity. The only safe
  posture is to collect none.
- **There is no charitable status.** No 501(c)(3), no determination letter, no
  pending application. Nothing may be described as tax deductible.
- **There is nobody to receive funds.** Any payment route presented without an
  explicit owner implies the foundation receives the money. It does not.
- **There is no party to enter agreements.** No terms of use, because there is
  no party on one side of them.

This is not a temporary inconvenience to be worked around with careful wording.
It is the reason the site collects nothing, which turns out to be a better
design anyway.

---

## The six rules

Locked. See LOCK.md item 4.

### 1. Zero personal data collected

No forms. No cookies. No analytics. No local storage. No session storage. No
fingerprinting. No third party requests of any kind.

A visitor to this site leaves no record with us beyond what the host records to
serve the page.

### 2. No third party embeds, anywhere, links only

**This is the rule a future contributor will break first**, and it will be
broken with good intentions, because a YouTube embed on the initiatives page
looks like an obvious improvement and takes four minutes.

The reason it is not an improvement: an embed sets cookies and opens a
connection to a third party before the visitor has agreed to anything. That
single change requires a consent banner, a cookie policy, a lawful basis
analysis, a processor register entry, and a controller to name in all of them.
The site currently needs none of those. **The cost is not the embed. The cost
is the compliance surface the embed opens**, and that surface does not close
when the embed is removed six months later, because by then the policies exist
and are wrong.

Link to the video. The link is one line, costs nothing, and works.

Enforced automatically in `.github/workflows/checks.yml`.

### 3. The processor register at launch, in full

| Processor | What it processes | Why |
|---|---|---|
| GitHub Pages | HTTP request logs, including IP address | Serving the site |

That is the entire register. One row.

If a second row is ever needed, that is not a documentation task. It is a
signal that rule 1 has been broken and the change that broke it should be
reviewed on those terms.

### 4. The policy pack at launch

Two documents, and only two:

- **A short privacy notice.** What is collected (nothing), what the host logs,
  who to contact, when it was last reviewed.
- **An accessibility statement.** See `docs/ACCESSIBILITY.md`.

Not shipped, because nothing on the site triggers them:

- No cookie policy. No cookies are set.
- No consent banner. There is nothing to consent to.
- No terms of use. There is no party to be bound and no service being provided.

Adding one of these "to look professional" is worse than not having it. An
unnecessary policy is a set of promises nobody is checking, made by an entity
that does not exist.

### 5. No charitable language, anywhere

Forbidden on the site and in this repository until a determination letter
exists:

- "501(c)(3)", "tax exempt", "tax deductible", "charitable", "charity"
- "donation", "donate", "give", "support us" in a financial sense
- "nonprofit" used as a legal claim rather than a description of intent
- Any implication that a contribution is deductible

Permitted, because it is true and is a statement of intent rather than status:

- "a non profit that has not yet been formed"
- "devEco Foundation is being formed"

This is a hard launch gate. See `docs/LAUNCH-CHECKLIST.md`.

### 6. Every legal assertion carries a counsel review marker

Any sentence on the public site that makes a legal claim (about data, about
status, about rights, about liability) is marked in the source with a comment
identifying it as pending counsel review, and the marker stays until counsel
has actually reviewed it.

Marker format, in HTML:

```html
<!-- COUNSEL-REVIEW: pending as of YYYY-MM-DD. Claim: <one line>. -->
```

The marker is not a substitute for review. It is a list, so that the review can
happen in one pass instead of a scavenger hunt.

---

## The `operator` field is a legal control

Every entry in the ecosystem list carries an `operator` value from a closed
set: `foundation`, `consulting`, `community`, `unverified`.

**Do not remove this field. Do not make it optional. Do not give it a default.**
See LOCK.md item 2.

The reasoning. The ecosystem section is framed as "Where the devEco ecosystem
gathers". That framing claims no ownership, which is what makes it safe to list
an account whose ownership is genuinely unresolved: `operator: unverified` is
an honest answer and the reader can see it.

Money changes this. A Patreon link presented without an owner invites two
inferences: that the foundation receives the money, and that giving it is
deductible. Both are false. The first is a misrepresentation about where funds
go. The second is a statement about tax treatment made by an entity with no tax
status.

**Hard gate: the Patreon entry does not ship until its `operator` value is
populated with a real answer.** Not `unverified`. A real answer. See ROADMAP.md,
"Open questions", item 5.

The Patreon entry is included on operator decision, against the architect's
recommendation. The `operator` field is the structural mitigation that makes
that decision survivable. Removing the field removes the mitigation and leaves
the decision.

---

## The consent architecture, specified and implemented by nothing

The mailing list at `/subscribe/` is reserved, not built. LOCK.md item 1 keeps
the URL free. This section keeps the design free, so that when the entity forms
and someone wants a newsletter next week, the design already exists and nobody
has to invent it under time pressure.

**None of this is built. Building any of it requires an entity first.**

### Prerequisites, all of them

1. An entity exists and can be named as controller.
2. A named human is accountable for the list.
3. Counsel has reviewed the notice text.
4. A processor is chosen and a data processing agreement is signed.
5. Hosting has moved, or is moving, to a host that supports response headers.
   A form is one of the three triggers in LOCK.md item 8.

### The design

**Double opt in, no exceptions.** An address is added only after the owner of
that address clicks a confirmation link. Single opt in is cheaper, converts
better, and puts addresses on the list that their owners did not put there.
That is exactly the kind of trade this project does not make.

**Granular and specific.** One purpose per consent. If there is a newsletter
and an events announcement list, those are two consents, not one checkbox
covering "communications". No pre ticked boxes. No consent bundled into another
action.

**Purpose limitation.** The address is used for the thing it was given for.
Not for a different list. Not for a "related" announcement. Not shared, not
sold, not enriched, and not used to build a profile.

**Data minimisation.** Email address. Optionally a first name, and only if
there is a real use for it. Nothing else. Not company, not role, not country.

**Records of consent.** For each subscriber: timestamp of opt in, timestamp of
confirmation, the exact wording shown at the time, and the version of the
notice in force. Consent you cannot evidence is consent you do not have.

**Withdrawal is as easy as giving.** A one click unsubscribe in every message,
and an unsubscribe route that does not require logging in, replying, or
explaining. Withdrawal takes effect immediately, not "within 10 business days".

**Retention.** A stated retention period, and an actual process that enforces
it. Unconfirmed opt ins are deleted after 30 days rather than kept as a
"pending" list, because a pending list is a list.

**Transparency at the point of collection.** Beside the field, not behind a
link: who is collecting, for what, how long it is kept, and how to withdraw.

**Update the processor register** in the same change that adds the processor.
Not afterwards.

### What this design deliberately refuses

- Pre ticked consent.
- Consent bundled with another action.
- "By subscribing you agree to..." as a substitute for asking.
- Buying, renting, or importing a list from anywhere.
- Adding anyone who gave their address for a different purpose, including
  people who emailed the contact address.

---

## When the entity forms, this is the order of work

1. Name the controller. Update the privacy notice.
2. Counsel review pass on every `COUNSEL-REVIEW` marker in the source.
3. Reassign copyright in `LICENSE` and `LICENSE-CONTENT`. See ROADMAP.md,
   "Open questions", item 1.
4. Resolve the `operator` value for all nine ecosystem entries.
5. Resolve who receives Patreon funds, then ship or drop that entry.
6. Only then consider donations, and only with a determination letter in hand.
7. The mailing list comes last, and only after hosting has moved.

Nothing in this document is legal advice.
