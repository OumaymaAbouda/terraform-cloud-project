output "bucket_id" {
  description = "Nom du bucket S3"
  value       = aws_s3_bucket.app.id
}

output "bucket_arn" {
  description = "ARN du bucket S3"
  value       = aws_s3_bucket.app.arn
}

output "bucket_region" {
  description = "Region du bucket S3"
  value       = aws_s3_bucket.app.region
}
