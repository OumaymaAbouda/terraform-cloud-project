variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement AWS"
  type        = string
}

variable "public_subnet_ids" {
  description = "IDs des deux sous-reseaux publics"
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "ID du Security Group du Load Balancer"
  type        = string
}

variable "vpc_id" {
  description = "ID du VPC"
  type        = string
}

variable "health_check_path" {
  description = "Chemin utilise pour verifier la disponibilite"
  type        = string
  default     = "/"
}
