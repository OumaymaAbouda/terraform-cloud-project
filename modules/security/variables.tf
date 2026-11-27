variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement AWS"
  type        = string
}

variable "vpc_id" {
  description = "ID du VPC"
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "Adresse IP autorisee pour SSH"
  type        = string
  default     = null
}
