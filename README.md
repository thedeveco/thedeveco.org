# thedeveco.org

The website for devEco Foundation.

> devEco Foundation is an ecosystem of high integrity communities, governed by
> open source principles. Built by developers, for developers.

---

## License

This repository is dual licensed, and which license applies depends on what you
are taking.

| What | License | File |
|---|---|---|
| Code (HTML structure, CSS, workflows, configuration) | MIT | [`LICENSE`](LICENSE) |
| Content (prose, copy, documentation, media) | CC BY 4.0 | [`LICENSE-CONTENT`](LICENSE-CONTENT) |

In short: take the code and do what you like with it. Take the words and give
credit. The full split, including how mixed files are treated, is in
[`LICENSE-CONTENT`](LICENSE-CONTENT).

Third party assets such as web fonts carry their own licenses, recorded
alongside them.

---

## Status

**devEco Foundation is not yet a formed legal entity.** No incorporation has
happened and there is no timeline for it.

This is stated plainly here because it governs a great deal about this site.
There is no charitable status, nothing is tax deductible, no donations are
solicited, and the site collects no personal data because there is no entity to
be responsible for it. If any of that changes, it will change here first.

The repository is currently at bootstrap. The site itself has not been built.

---

## What this repository is

The source for a small static website. Five pages at launch:

```
/             Home
/mission/     Mission
/initiatives/ Initiatives
/ecosystem/   Ecosystem
/contact/     Contact
```

The foundation's initiatives are Developers Anonymous (`devAnon`) and
Developers Open Source Hardware (`devOSH`).

## How it is built

Plain HTML and CSS. No build step, no dependencies, no package manager, no
JavaScript. Hosted on GitHub Pages and deployed by GitHub Actions on merge to
`main`.

To work on it locally, clone the repository and open the files. There is
nothing to install. If you want a local server for directory URLs to resolve
the way they do in production:

```sh
python3 -m http.server 8000
```

This is a deliberate choice rather than an accident of size, and the reasoning
is written down in [`LOCK.md`](LOCK.md) along with the trigger that would cause
it to be revisited. If you are about to suggest a framework, read that first.
It may still be a good suggestion, and the case for it is already half made
there.

## Contributing

Contributions are welcome. Start with [`CONTRIBUTING.md`](CONTRIBUTING.md).

Two things worth knowing before you open a pull request:

1. **Commits must be signed off** under the Developer Certificate of Origin,
   with `git commit -s`. There is no CLA.
2. **Some decisions are locked.** [`LOCK.md`](LOCK.md) records eight of them,
   with the reasoning. Changing one is possible and is its own conversation,
   not something folded into other work.

This project also documents its own AI assisted contribution workflow in
public, in [`prompts/`](prompts/). If you use an AI assistant to contribute
here, those files describe how this project does it. If you do not, ignore them
entirely. Nothing about contributing requires them.

## Documentation map

| File | What is in it |
|---|---|
| [`LOCK.md`](LOCK.md) | The eight locked decisions. Read this first. |
| [`CLAUDE.md`](CLAUDE.md) | Working instructions for this codebase. |
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | How to propose a change. |
| [`ROADMAP.md`](ROADMAP.md) | Phases, scheduled decisions, open questions. |
| [`CHANGELOG.md`](CHANGELOG.md) | What has shipped, dated. |
| [`RAMPUP.md`](RAMPUP.md) | Fast context load for a new session. |
| [`HANDOFF.md`](HANDOFF.md) | Current state, rewritten each session. |
| [`docs/BRAND.md`](docs/BRAND.md) | Tokens, contrast table, type, spacing. |
| [`docs/ACCESSIBILITY.md`](docs/ACCESSIBILITY.md) | WCAG 2.2 AA target and testing method. |
| [`docs/LEGAL-PLAYBOOK.md`](docs/LEGAL-PLAYBOOK.md) | Legal posture and consent architecture. |
| [`docs/LAUNCH-CHECKLIST.md`](docs/LAUNCH-CHECKLIST.md) | Everything true before launch. |

## Operator

This repository and the thedeveco.org domain are currently held by Robert
Wolff, operating through devEco Consulting LLC, on behalf of the foundation
being formed. Handover of both the domain and the GitHub organisation is an
open item, tracked in [`ROADMAP.md`](ROADMAP.md).
