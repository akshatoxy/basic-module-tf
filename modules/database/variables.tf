variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  type        = string
}

variable "subnet_ids" {
  description = "A list of subnet IDs for the database"
  type        = list(string)
}

variable "db_name" {
  description = "The name of the database"
  type        = string
}

variable "engine_version" {
  description = "The version of the database engine"
  type        = string
}

variable "instance_class" {
  description = "The instance class for the database"
  type        = string
}

variable "username" {
  description = "The username for the database"
  type        = string
}

variable "password" {
  description = "The password for the database"
  type        = string
}

variable "allocated_storage" {
  description = "The allocated storage for the database in GB"
  type        = number
}

variable "engine" {
  description = "The database engine to use"
  type        = string

  validation {
    condition     = var.engine == "postgres"
    error_message = "For RDS PostgreSQL, engine must be \"postgres\", not \"postgresql\"."
  }
}
