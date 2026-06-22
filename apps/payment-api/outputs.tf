output "alb_dns_name" {
  description = "The DNS name of the Payment API load balancer"
  value       = module.payment_api.alb_dns_name
}
