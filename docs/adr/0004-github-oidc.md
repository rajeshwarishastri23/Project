# ADR 0004: GitHub OIDC instead of stored AWS keys
**Status:** accepted
**Decision:** Pipelines assume IAM roles through the GitHub OIDC provider. The plan role trusts only `pull_request` tokens and is read-only. Apply and deploy roles trust only the matching GitHub Environment subject, so prod needs the Environment approval.
**Consequences:** No long-lived secrets in GitHub. A long-lived key is still used once, from a laptop, to bootstrap (to be deleted afterwards).
