variable "project_name" {
  description = "Nom du projet Cloud"
  type        = string
  default     = "cloud5"
}

variable "environment" {
  description = "Environnement de deploiement"
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "Region AWS"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR du VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR des sous-reseaux publics"
  type        = list(string)

  default = [
    "10.20.1.0/24",
    "10.20.2.0/24"
  ]
}

variable "app_subnet_cidrs" {
  description = "CIDR des sous-reseaux applicatifs"
  type        = list(string)

  default = [
    "10.20.11.0/24",
    "10.20.12.0/24"
  ]
}

variable "db_subnet_cidrs" {
  description = "CIDR des sous-reseaux DB"
  type        = list(string)

  default = [
    "10.20.21.0/24",
    "10.20.22.0/24"
  ]
}

variable "enable_nat_gateway" {
  description = "Activer le NAT Gateway"
  type        = bool
  default     = true
}

variable "instance_type" {
  description = "Type des instances EC2"
  type        = string
  default     = "t3.micro"
}

variable "min_size" {
  description = "Nombre minimum d'instances"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Nombre maximum d'instances"
  type        = number
  default     = 2
}

variable "desired_capacity" {
  description = "Nombre souhaite d'instances"
  type        = number
  default     = 1
}

variable "root_volume_size" {
  description = "Taille du volume racine EC2 en Go"
  type        = number
  default     = 8
}

variable "db_name" {
  description = "Nom de la base PostgreSQL"
  type        = string
  default     = "cloud5db"
}

variable "db_username" {
  description = "Utilisateur administrateur PostgreSQL"
  type        = string
  default     = "cloud5admin"
}

variable "db_instance_class" {
  description = "Classe de l'instance RDS"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Stockage RDS en Go"
  type        = number
  default     = 20
}

variable "bucket_name" {
  description = "Nom globalement unique du bucket S3 applicatif"
  type        = string
}

variable "force_destroy" {
  description = "Autoriser la suppression du bucket non vide"
  type        = bool
  default     = false
}

variable "ssh_allowed_cidr" {
  description = "CIDR autorise pour SSH, null pour desactiver SSH"
  type        = string
  default     = null
}