variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement AWS"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR du VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR des sous-reseaux publics"
  type        = list(string)

  default = [
    "10.20.1.0/24",
    "10.20.2.0/24"
  ]

  validation {
    condition     = length(var.public_subnet_cidrs) == 2
    error_message = "Deux CIDR publics sont necessaires."
  }
}

variable "app_subnet_cidrs" {
  description = "CIDR des sous-reseaux applicatifs"
  type        = list(string)

  default = [
    "10.20.11.0/24",
    "10.20.12.0/24"
  ]

  validation {
    condition     = length(var.app_subnet_cidrs) == 2
    error_message = "Deux CIDR applicatifs sont necessaires."
  }
}

variable "db_subnet_cidrs" {
  description = "CIDR des sous-reseaux base de donnees"
  type        = list(string)

  default = [
    "10.20.21.0/24",
    "10.20.22.0/24"
  ]

  validation {
    condition     = length(var.db_subnet_cidrs) == 2
    error_message = "Deux CIDR DB sont necessaires."
  }
}

variable "enable_nat_gateway" {
  description = "Activer un NAT Gateway pour les sous-reseaux applicatifs"
  type        = bool
  default     = true
}
