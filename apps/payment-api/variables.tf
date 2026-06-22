variable "aws_region" {
  description = "AWS region for the application stack"
  type        = string
  default     = "us-east-2"
}

variable "foundation_state_bucket" {
  description = "S3 bucket containing the foundation Terraform state"
  type        = string
  default     = "velafi-candidate-tfstate-bucket"
}

variable "foundation_state_key" {
  description = "S3 key for the foundation Terraform state"
  type        = string
  default     = "assessment.tfstate"
}

variable "foundation_state_region" {
  description = "AWS region for the foundation Terraform state bucket"
  type        = string
  default     = "us-east-2"
}
