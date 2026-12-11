# ADR 0008: Ansible drives atomic Helm deployments
**Status:** accepted
**Decision:** Ansible configures hosts and runs `kubernetes.core.helm` with `atomic` and `wait`; a failed rollout rolls back automatically. One immutable, signed image is promoted dev, staging, prod.
**Consequences:** Rollback is automatic and also available as `rollback.yml`. Helm would also be enough alone; Ansible is used to keep host configuration and release orchestration in one tool.
