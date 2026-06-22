variable "name" {
  description = "Name prefix for application resources"
  type        = string
}

variable "vpc_id" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "public_subnet_ids" {
  description = "A list of public subnet IDs"
  type        = list(string)
}

variable "vpc_cidr" {
  type = string
}

variable "instance_type" {
  description = "The instance type for the EC2 instances"
  type        = string
}

variable "volume_size" {
  description = "The size of the EBS volume"
  type        = number
}

variable "ami_id" {
  description = "The AMI ID for the EC2 instances"
  type        = string
}

variable "private_subnets_ids" {
  type = list(string)
}

variable "desired_capacity" {
  description = "The desired capacity of the Auto Scaling group"
  type        = number
}

variable "max_size" {
  description = "The maximum size of the Auto Scaling group"
  type        = number
}

variable "min_size" {
  description = "The minimum size of the Auto Scaling group"
  type        = number
}

variable "target_group_name_prefix" {
  description = "Short prefix for the ALB target group name"
  type        = string
  default     = "app-"
}
