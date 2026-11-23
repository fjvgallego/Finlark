# Finlark docs

Product and engineering documentation for Finlark. Docs are written in English and live next to the code, so they
change in the same commits as the code they describe.

| Document | What it covers |
|---|---|
| [vision.md](vision.md) | What Finlark is, who it is for, guiding principles and non-goals |
| [glossary.md](glossary.md) | Domain terms used across docs, code and tickets |
| [requirements/v1.md](requirements/v1.md) | v1.0 scope: functional and non-functional requirements, out of scope, assumptions |
| [roadmap.md](roadmap.md) | Planned releases after v1.0 and their dependencies |
| [architecture.md](architecture.md) | How Finlark is built: modules, data flow, services, navigation, build and CI, rules |
| [design/](design/README.md) | The design chosen for each v1 screen, navigation, the look and default category icons |
| [adr/](adr/README.md) | Architecture Decision Records: why the architecture is the way it is |
| [technical/coding-style.md](technical/coding-style.md) | How Swift is written: design principles, functional style, formatting, naming, SwiftUI, localization, accessibility, logging, tests |
| [technical/git-workflow.md](technical/git-workflow.md) | Branches, commits, review before committing, pull requests and their descriptions, merging |
| [technical/cloudkit-checks.md](technical/cloudkit-checks.md) | Checks on the CloudKit development environment before the schema goes to production |

## Coming next

Created when their step starts, not before:

- More of `docs/technical/`: testing and security rules.
- `docs/technical/release.md`: the release process, covering signing, TestFlight, App Store submission, version and
  build numbers, the privacy policy URL (NFR-007, SET-001) and the manual checks before each release
  ([architecture.md](architecture.md#testing)).

## Conventions

- **Requirement IDs** (`SPL-003`, `NFR-005`…) are stable. They are never renumbered or reused. A removed requirement
  is marked *Withdrawn* and keeps its ID.
- Jira tickets, tests and ADRs reference requirement IDs. Tests and code comments cite an ADR instead when no
  requirement states the rule ([coding-style.md](technical/coding-style.md)).
- A requirement lives in the file of the release that introduced it. If a later release changes it, it’s edited in place with a _Changed in vX.Y_ note, and the new release file lists it under “Changed requirements” by ID.
- Terms in the [glossary](glossary.md) are used with exactly that meaning everywhere, especially **Spending** vs
  **Balance**.
