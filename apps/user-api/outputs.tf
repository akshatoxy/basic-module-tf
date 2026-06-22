output "alb_dns_name" {
  description = "The DNS name of the User API load balancer"
  value       = module.user_api.alb_dns_name
}
