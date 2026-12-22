# Runbook

## Prerequisites
Terraform 1.13.5 (`.terraform-version`), AWS CLI, kubectl, helm, ansible, gh. Use a **personal** AWS profile only.

## Bootstrap (once)
1. `cd infra/bootstrap && cp terraform.tfvars.example terraform.tfvars` and set `aws_profile`.
2. `terraform init && terraform apply`. Add the S3 backend, then `terraform init -migrate-state`.
3. Apply `infra/global/iam`, then set repo variable `AWS_ENABLED=true`.

## Bring up an environment
`terraform apply` in `infra/envs/<env>/cluster`, then `addons`, then `compute`. Then `aws eks update-kubeconfig --name platform-<env>`.

## Deploy / promote
Merge to `main`: `app-ci` builds, scans, signs; `cd` promotes dev, staging, then prod (manual approval).
Manual: Actions, `cd`, Run workflow, enter an image tag.

## Rollback
`ansible-playbook ansible/playbooks/rollback.yml` (or `helm rollback myapp -n myapp`). Deploys are atomic and self-revert on failure.

## Teardown (do this after every session; EKS and NAT cost money)
Actions, `teardown`, choose env. Or `terraform destroy` in `compute`, `addons`, then `cluster`.

## Known limitation
This account is on the AWS free plan; an SCP blocks S3/KMS (and likely EKS) until upgraded (plan ends 2027-05-11). Code is validated offline only.
