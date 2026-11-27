variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement AWS"
  type        = string
}

variable "bucket_arn" {
  description = "ARN du bucket S3 de l'application"
  type        = string
}

variable "db_secret_arn" {
  description = "ARN du secret contenant les identifiants RDS"
  type        = string
}
