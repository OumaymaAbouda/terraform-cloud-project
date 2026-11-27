output "alb_security_group_id" {
  description = "ID du Security Group ALB"
  value       = aws_security_group.alb.id
}

output "app_security_group_id" {
  description = "ID du Security Group applicatif"
  value       = aws_security_group.app.id
}

output "database_security_group_id" {
  description = "ID du Security Group de la base de donnees"
  value       = aws_security_group.database.id
}
