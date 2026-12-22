# AWS Platform Engineering Capstone

Terraform + Amazon EKS + Ansible + GitHub Actions: a multi-environment continuous delivery platform.

```mermaid
flowchart LR
  Dev[Developer PR] --> GH[GitHub Actions + OIDC]
  GH --> TF[Terraform pipeline<br/>fmt, validate, tflint, checkov, plan, gated apply]
  GH --> AN[Ansible CI<br/>lint, syntax check]
  GH --> CI[App CI<br/>test, build, Trivy, SBOM, cosign]
  CI --> ECR[(ECR immutable tags)]
  ECR --> CD[CD: Ansible + Helm atomic]
  CD --> D[dev EKS] --> S[staging EKS] --> P[prod EKS<br/>manual approval]
  TF --> AWS[(VPC, EKS, ECR, IAM, EC2)]
```

## Status
Code and docs complete and **validated offline** (terraform validate/fmt, helm lint, yamllint, ansible syntax checks, app unit tests).
Nothing past the OIDC provider is deployed: the AWS free plan blocks S3/KMS via an SCP. AWS-dependent jobs are
guarded by repo variable `AWS_ENABLED` and stay skipped until the account is upgraded.

## Layout
`infra/` Terraform (bootstrap, global/iam, modules, envs) · `ansible/` · `app/` · `deploy/helm/myapp` · `policies/` (Kyverno) · `docs/` (ADRs, runbook)

See [docs/runbook.md](docs/runbook.md) and [docs/adr](docs/adr).
