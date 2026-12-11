# ADR 0006: EKS access entries and IRSA
**Status:** accepted
**Decision:** Cluster access via EKS access entries (`authentication_mode = API`) instead of editing `aws-auth`. Pods get AWS permissions through IRSA.
**Consequences:** Access is managed as AWS resources in Terraform. Prod endpoint is private, reached through the self-hosted runner or bastion.
