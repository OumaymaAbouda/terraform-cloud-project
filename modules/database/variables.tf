variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement AWS"
  type        = string
}

variable "db_subnet_ids" {
  description = "IDs des sous-reseaux prives DB"
  type        = list(string)
}

variable "database_security_group_id" {
  description = "Security Group de la base de donnees"
  type        = string
}

variable "db_name" {
  description = "Nom de la base de donnees"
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
  description = "Stockage initial en Go"
  type        = number
  default     = 20
}
