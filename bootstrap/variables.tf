
variable "aws_region" {
  description = "Region AWS du backend Terraform"
  type        = string
  default     = "us-east-1"
}

variable "state_bucket_name" {
  description = "Nom unique du bucket S3 pour Terraform State"
  type        = string
  default     = "cloud5-tfstate-216518267075-2026"

  validation {
    condition = (
      length(var.state_bucket_name) >= 3 &&
      length(var.state_bucket_name) <= 63
    )

    error_message = "Le nom du bucket doit contenir entre 3 et 63 caracteres."
  }
}

variable "tags" {
  description = "Tags du bucket Terraform"
  type        = map(string)

  default = {
    Project   = "cloud5"
    ManagedBy = "Terraform"
    Purpose   = "TerraformState"
  }
}
