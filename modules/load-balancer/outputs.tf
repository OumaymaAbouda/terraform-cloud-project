output "alb_id" {
  description = "ID du Load Balancer"
  value       = aws_lb.main.id
}

output "alb_arn" {
  description = "ARN du Load Balancer"
  value       = aws_lb.main.arn
}

output "alb_dns_name" {
  description = "Adresse DNS publique du Load Balancer"
  value       = aws_lb.main.dns_name
}

output "target_group_arn" {
  description = "ARN du Target Group"
  value       = aws_lb_target_group.app.arn
}

output "alb_zone_id" {
  description = "Zone ID du Load Balancer"
  value       = aws_lb.main.zone_id
}
output "certificate_arn" {
  description = "ARN du certificat HTTPS importe dans ACM"
  value       = aws_acm_certificate.self_signed.arn
}