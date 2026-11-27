output "db_instance_id" {
  description = "Identifiant de l'instance RDS"
  value       = aws_db_instance.main.id
}

output "db_endpoint" {
  description = "Adresse de connexion RDS"
  value       = aws_db_instance.main.endpoint
}

output "db_port" {
  description = "Port PostgreSQL"
  value       = aws_db_instance.main.port
}

output "db_name" {
  description = "Nom de la base de donnees"
  value       = aws_db_instance.main.db_name
}

output "db_secret_arn" {
  description = "ARN du secret contenant les identifiants"
  value       = aws_secretsmanager_secret.db_credentials.arn
}
