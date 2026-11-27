output "vpc_id" {
  description = "ID du VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs des sous-reseaux publics"
  value       = aws_subnet.public[*].id
}

output "app_subnet_ids" {
  description = "IDs des sous-reseaux applicatifs"
  value       = aws_subnet.app[*].id
}

output "db_subnet_ids" {
  description = "IDs des sous-reseaux DB"
  value       = aws_subnet.db[*].id
}

output "availability_zones" {
  description = "Zones de disponibilite utilisees"
  value = [
    local.az_a,
    local.az_b
  ]
}

output "nat_gateway_id" {
  description = "ID du NAT Gateway, si active"
  value       = try(aws_nat_gateway.main[0].id, null)
}
