output "vpc_id" {
  description = "The ID of the shared VPC"
  value       = module.network.vpc_id
}

output "vpc_cidr" {
  description = "The CIDR block of the shared VPC"
  value       = var.vpc_cidr
}

output "public_subnet_ids" {
  description = "Public subnet IDs used by internet-facing load balancers"
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs used by application instances and databases"
  value       = module.network.private_subnet_ids
}
