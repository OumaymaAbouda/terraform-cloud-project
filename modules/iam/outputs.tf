output "ec2_role_arn" {
  description = "ARN du role IAM des instances EC2"
  value       = aws_iam_role.ec2.arn
}

output "ec2_role_name" {
  description = "Nom du role IAM"
  value       = aws_iam_role.ec2.name
}

output "ec2_instance_profile_name" {
  description = "Nom de l'Instance Profile pour le Launch Template"
  value       = aws_iam_instance_profile.ec2.name
}

output "ec2_policy_arn" {
  description = "ARN de la politique IAM"
  value       = aws_iam_policy.ec2_access.arn
}
