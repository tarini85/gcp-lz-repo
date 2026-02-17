output "vpc_name" {
  description = "Name of the VPC network created in the dev environment."
  value       = module.network.vpc_name
}

output "subnet_names" {
  description = "List of subnet names created in the dev environment."
  value       = module.network.subnet_names
}

output "firewall_rules" {
  description = "List of firewall rules created for the dev VPC."
  value       = module.network.firewall_rules
}

output "router_name" {
  description = "Cloud Router name (if created)."
  value       = module.network.router_name
}

output "nat_name" {
  description = "Cloud NAT name (if created)."
  value       = module.network.nat_name
}
