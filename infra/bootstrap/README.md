# Bootstrap stack

1. `cp terraform.tfvars.example terraform.tfvars` and set `aws_profile` (personal account only).
2. `terraform init && terraform apply` (local state).
3. Add a `backend "s3"` block (bucket from output, `key = "bootstrap/terraform.tfstate"`, `use_lockfile = true`).
4. `terraform init -migrate-state`, then delete local `terraform.tfstate*`.
