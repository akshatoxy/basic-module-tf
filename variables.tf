variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "public_subnets_cidrs" {
  description = "A map of public subnet CIDR blocks"
  type        = list(string)
}

variable "private_subnets_cidrs" {
  description = "A map of private subnet CIDR blocks"
  type        = list(string)
}

variable "availability_zones" {
  type = list(string)
}