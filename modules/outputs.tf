output "vpc_name" {
  description = "The name of the created VPC network."
  value       = google_compute_network.hub.name
}

output "subnet_names" {
  description = "The names of the created subnets."
  value       = [for subnet in google_compute_subnetwork.subnets : subnet.name]
}

output "subnet_self_links" {
  description = "Self-links of the created subnets."
  value       = [for subnet in google_compute_subnetwork.subnets : subnet.self_link]
}

output "firewall_rules" {
  description = "The names of the firewall rules associated with the network."
  value = [
    google_compute_firewall.allow_internal.name,
    google_compute_firewall.allow_ssh.name
  ]
}

output "router_name" {
  description = "The name of the Cloud Router (if created)."
  value       = try(google_compute_router.router.name, null)
}

output "nat_name" {
  description = "The name of the Cloud NAT configuration (if created)."
  value       = try(google_compute_router_nat.nat.name, null)
}
