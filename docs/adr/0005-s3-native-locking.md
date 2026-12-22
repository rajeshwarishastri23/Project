# ADR 0005: S3 native state locking
**Status:** accepted (pending: blocked by free-plan SCP in this account)
**Decision:** S3 backend with `use_lockfile = true` (Terraform >= 1.10); no DynamoDB table. Bucket is versioned, KMS-encrypted, private, TLS-only.
**Consequences:** One fewer resource to manage. Until the account is upgraded, stacks cannot be initialised against the bucket.
