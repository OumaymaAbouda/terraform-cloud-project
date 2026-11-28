
output "launch_template_id" {
  description = "ID du Launch Template"
  value       = aws_launch_template.app.id
}

output "autoscaling_group_name" {
  description = "Nom du groupe Auto Scaling"
  value       = aws_autoscaling_group.app.name
}

output "autoscaling_group_arn" {
  description = "ARN de l'Auto Scaling Group"
  value       = aws_autoscaling_group.app.arn
}

output "ami_id" {
  description = "AMI Amazon Linux 2023 utilisee"
  value       = data.aws_ami.amazon_linux.id
}
