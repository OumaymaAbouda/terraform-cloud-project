
output "state_bucket_name" {
  description = "Nom du bucket S3 Terraform State"
  value       = aws_s3_bucket.terraform_state.id
}

output "state_bucket_arn" {
  description = "ARN du bucket S3"
  value       = aws_s3_bucket.terraform_state.arn
}
