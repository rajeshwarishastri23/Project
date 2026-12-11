# ADR 0002: Environment directories, not Terraform workspaces
**Status:** accepted
**Context:** Workspaces share one backend configuration, which makes applying to the wrong environment easy.
**Decision:** `infra/envs/{dev,staging,prod}/<stack>` each with its own state key; shared logic in `infra/modules`.
**Consequences:** Some duplication of small root files, but explicit, reviewable per-environment differences.
