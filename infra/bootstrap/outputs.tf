output "state_bucket" {
  value = aws_s3_bucket.tfstate.id
}

output "oidc_provider_arn" {
  value = aws_iam_openid_connect_provider.github.arn
}
