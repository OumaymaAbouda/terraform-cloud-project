
variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement AWS"
  type        = string
}

variable "instance_type" {
  description = "Type des instances EC2"
  type        = string
  default     = "t3.micro"
}

variable "app_security_group_id" {
  description = "Security Group des instances EC2"
  type        = string
}

variable "app_subnet_ids" {
  description = "IDs des sous-reseaux applicatifs prives"
  type        = list(string)
}

variable "target_group_arn" {
  description = "ARN du Target Group"
  type        = string
}

variable "instance_profile_name" {
  description = "Nom du profil IAM associe aux instances EC2"
  type        = string
  default     = null
  nullable    = true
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
  description = "Taille du volume racine en Go"
  type        = number
  default     = 8
}
