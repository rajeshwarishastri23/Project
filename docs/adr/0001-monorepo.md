# ADR 0001: Single monorepo
**Status:** accepted
**Context:** One person, one project, needs to be easy to review and demo.
**Decision:** Infra, Ansible, app, Helm chart, policies and docs live in one repo.
**Consequences:** Simple atomic changes and one set of Environments. In a larger organisation infra, app and config would be split with separate access control and release cadence.
