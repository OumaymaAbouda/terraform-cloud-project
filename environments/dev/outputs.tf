
output "project_name" {
  description = "Nom du projet"
  value       = var.project_name
}

output "environment" {
  description = "Environnement deploye"
  value       = var.environment
}

output "aws_region" {
  description = "Region AWS utilisee"
  value       = var.aws_region
}

output "vpc_id" {
  description = "ID du VPC"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "Sous-reseaux publics"
  value       = module.network.public_subnet_ids
}

output "app_subnet_ids" {
  description = "Sous-reseaux applicatifs"
  value       = module.network.app_subnet_ids
}

output "db_subnet_ids" {
  description = "Sous-reseaux DB"
  value       = module.network.db_subnet_ids
}

output "alb_dns_name" {
  description = "Adresse DNS du Load Balancer"
  value       = module.load_balancer.alb_dns_name
}

output "autoscaling_group_name" {
  description = "Nom du groupe Auto Scaling"
  value       = module.compute.autoscaling_group_name
}

output "db_endpoint" {
  description = "Endpoint de la base PostgreSQL"
  value       = module.database.db_endpoint
}

output "s3_bucket_name" {
  description = "Nom du bucket existant non gere par Terraform"
  value       = var.bucket_name
}

output "iam_instance_profile" {
  description = "Profil IAM non configure dans DEV"
  value       = "Not configured - AWS Academy restrictions"
}

output "nat_gateway_id" {
  description = "ID du NAT Gateway"
  value       = module.network.nat_gateway_id
}
