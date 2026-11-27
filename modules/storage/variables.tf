variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement AWS"
  type        = string
}

variable "bucket_name" {
  description = "Nom unique du bucket S3"
  type        = string
}

variable "force_destroy" {
  description = "Autoriser la suppression du bucket non vide"
  type        = bool
  default     = false
}
