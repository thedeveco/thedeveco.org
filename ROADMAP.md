# Roadmap

Forward plan for thedeveco.org.

Last updated 2026-07-23.

The site launches as five static pages and is specified for a destination two
to three tiers above that within eighteen months. Every durable decision was
made for the destination rather than the launch: the cheap things get built
now, and the expensive things get reserved so that they are additive later
rather than a rebuild. That gap is the organising idea behind this file.

---

## Phase 0, bootstrap

**Status: complete, 2026-07-23.**

Documentation, configuration, licensing, and the contributor pack. No site
code.

Shipped:

- The four bible files: `CLAUDE.md`, `README.md`, `ROADMAP.md`, `CHANGELOG.md`.
- `LOCK.md`, the contract lock.
- `RAMPUP.md` and `HANDOFF.md`, the session continuity pair.
- `CONTRIBUTING.md`, DCO based, no CLA.
- `LICENSE` (MIT) and `LICENSE-CONTENT` (CC BY 4.0).
- `prompts/ARCHITECT-RAMPUP.md` and `prompts/EXECUTOR-TEMPLATE.md`.
- `docs/BRAND.md`, `docs/ACCESSIBILITY.md`, `docs/LEGAL-PLAYBOOK.md`,
  `docs/LAUNCH-CHECKLIST.md`.
- `.github/workflows/deploy.yml` and `.github/workflows/checks.yml`.

---

## Phase 1, the site

**Status: not started. Next.**

Five static pages, plain HTML and CSS, directory URLs, three tier tokens, two
tone focus ring, meta CSP, meta referrer policy, self hosted fonts.

Acceptance:

- All five URLs in LOCK.md item 1 serve from their own directory.
- The token set in `docs/BRAND.md` implemented across all three tiers, with no
  component referencing a primitive.
- devAnon and devOSH render inline on `/initiatives/`. No detail pages.
- All nine ecosystem entries render with an `operator` value, or the entry does
  not ship. Patreon is gated on open question 5.
- All three empty states written and rendering.
- `docs/LAUNCH-CHECKLIST.md` fully worked, with every hard gate cleared.
- Zero third party requests. Zero cookies. Zero JavaScript.

**Blocked on:** devAnon and devOSH copy. See open question 8. Everything else
in this phase can proceed without it.

---

## Phase 2, entity and policy

**Status: blocked. No timeline.**

Blocked on entity formation, which has not started. See open question 1.

When it unblocks:

1. Name the controller and publish the privacy notice with a real controller.
2. Counsel review pass across every `COUNSEL-REVIEW` marker.
3. Reassign copyright in `LICENSE` and `LICENSE-CONTENT`.
4. Resolve `operator` for all nine ecosystem entries.
5. Resolve who receives Patreon funds, then ship or drop that entry.
6. Domain and organisation handover.

---

## Phase 3 and beyond, reserved

Specified, reserved in the URL map, and **built by nothing**. Do not start any
of these. They are listed so that work in earlier phases does not accidentally
foreclose them.

| Feature | Reserved URL | Notes |
|---|---|---|
| Per initiative detail pages | `/initiatives/{slug}/` | First repeating content type. Fires decision D1. |
| Members and contributors | `/members/` | Repeating content type. Fires decision D1. |
| Community calendar | `/calendar/` | Repeating content type. Fires decision D1. |
| Mailing list | `/subscribe/` | Needs an entity, and moves hosting. Fires decision D2. Design in `docs/LEGAL-PLAYBOOK.md`. |
| Donations | `/donate/` | Needs a determination letter. Not before. |
| Dark mode | none | A token remap, not a rewrite. See `docs/BRAND.md`. |

---

## Scheduled decisions

These are commitments with named triggers, not intentions. When a trigger
fires, the decision gets made rather than deferred again.

### D1, static site generator

**Recorded 2026-07-23. Status: pending trigger.**

**Trigger:** the site reaches **seven pages**, or ships **its first repeating
content type** (initiative detail pages, member entries, or calendar events),
whichever lands first.

**Backstop review date: 2027-01-23.** If neither trigger has fired by then, the
decision still gets reviewed once, briefly, to confirm that plain HTML is still
the right answer rather than merely the incumbent one. The backstop date was
set at bootstrap and is the one part of D1 not carried from the seed prompt.

**What gets decided:** whether to adopt a generator, and if so which. Astro was
evaluated and rejected at bootstrap as overbuilt for five pages, not as
unsuitable. It is the leading candidate when the trigger fires. The full
reasoning, including what was rejected and why, is in LOCK.md item 7.

**What makes this cheap:** four conditions held since day one. Directory URLs,
three tier tokens, a content model defined before it was built, and this
scheduled decision. Violating any of them makes the migration expensive.

### D2, move off GitHub Pages

**Recorded 2026-07-23. Status: pending trigger.**

**Trigger:** the day the site adds JavaScript, a form, or third party content
of any kind.

**What gets decided:** which host. The requirement is support for a headers
file, so that `X-Content-Type-Options`, `Permissions-Policy`,
`Strict-Transport-Security`, and a real CSP including `frame-ancestors` can be
set.

**Why this is a trigger and not a task:** GitHub Pages cannot set custom
response headers, which is an accepted gap today precisely because the site has
no JavaScript, no forms, and no data. Any one of those three additions changes
the threat model, and the gap stops being acceptable at that moment rather than
at the end of the sprint. **The move happens before the change ships, not
after.** See LOCK.md item 8.

---

## Open questions

Carried, not invented. Do not answer any of these by guessing. If you resolve
one, record the resolution here with its date and its source, and update
whatever it unblocks.

### 1. Entity formation

**Status: open. Not started, no timeline.**

devEco Foundation has not been incorporated.

Blocks: the policy pack, the domain handover, the organisation handover,
donations, all charitable language, naming a data controller, the mailing list,
and reassigning copyright in `LICENSE` and `LICENSE-CONTENT`. The copyright
consequence is recorded here rather than as a separate question because it is
purely downstream of this one.

### 2. Domain handover

**Status: open.**

`thedeveco.org` is held by the operator. Needs a named owner and a target date.

Blocks: the `CNAME` file, the custom domain configuration, and closing the gap
between who the site says it belongs to and who actually controls it.

### 3. GitHub organisation handover

**Status: open.**

The `thedeveco` organisation has the same problem as the domain and the same
fix. Needs a named owner and a target date.

### 4. Per platform account ownership

**Status: open.**

Nine ecosystem entries, mixed ownership, currently unresolved: GitHub, YouTube,
Instagram, Discord, LinkedIn, Twitch, Patreon, devEco.io, thedeveco.com.

Each needs an `operator` value from the closed set `foundation`, `consulting`,
`community`, `unverified`. `unverified` is an honest answer and is safe to
ship for eight of the nine.

### 5. Which entity receives Patreon funds

**Status: open. Blocking.**

Blocks the Patreon ecosystem entry outright. `unverified` is not an acceptable
answer here, because money makes the omission a representation about where
funds go and whether they are deductible. See `docs/LEGAL-PLAYBOOK.md`.

### 6. LCP threshold, 2.0s versus 2.5s

**Status: resolved 2026-07-23. Carried here for the record.**

Google's documented "good" threshold for LCP is **2.5 seconds** at the 75th
percentile, confirmed against web.dev. The claimed March 2026 tightening to
2.0s does not appear in Google's documentation, and current sources continue to
state 2.5s. The 2.0s figure traces to low authority SEO sources.

**Resolution:** the internal budget stays at 2.0s as a deliberate self imposed
margin. It costs nothing on a site with no JavaScript and no third party
requests. LOCK.md item 5 now records both the internal budget and the external
threshold, so the difference is legible rather than looking like an error.

### 7. GitHub Pages custom header limitation

**Status: resolved 2026-07-23. Carried here for the record.**

Confirmed. GitHub Pages does not support custom HTTP response headers. GitHub
staff state the feature is unsupported and that a meta tag is the only route.
Pages serves from a CDN with no exposed server configuration layer, so there is
no `.htaccess`, no `_headers` file, and no dashboard setting. CSP
`frame-ancestors` is ignored when delivered by meta tag, and a meta CSP applies
only to content appearing after it in the document.

**Resolution:** the gap is real and is accepted deliberately, with decision D2
as the trigger that closes it. See LOCK.md item 8.

### 8. devAnon and devOSH copy

**Status: open. Blocking phase 1.**

No descriptions supplied for either initiative. Blocks PR #2. Did not block
PR #1.

Needed for each: `name`, `short_name`, `slug`, `summary`, `body`, `status` from
the closed enum, and `links[]`.

---

## Recorded deviations

Flagged so that a later session reads these as decisions rather than mistakes.

1. **Phase 0's contract lock rides inside PR #1** rather than shipping as its
   own pull request. The seed prompt was already the lock at session zero, and
   a second document restating it would have created two sources of truth.
   Noted in `LOCK.md` itself.
2. **The security header baseline is partially unmet, deliberately**, with a
   written trigger. See decision D2 and LOCK.md item 8.
3. **Patreon is included on operator decision, against architect
   recommendation.** Mitigated structurally by the required `operator` field,
   which is why that field cannot be removed or made optional.
4. **Deep mode planning was applied to a tier 0 launch**, gated on the
   eighteen month trajectory rather than the present shape. This is why a five
   page site has a contract lock, a computed contrast table, and two scheduled
   decisions.
