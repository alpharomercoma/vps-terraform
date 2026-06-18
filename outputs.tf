output "server_id" {
  description = "Kamatera server ID (also used as the server name suffix)."
  value       = kamatera_server.my_server.id
}

output "internal_server_id" {
  description = "Internal Kamatera server UUID."
  value       = kamatera_server.my_server.internal_server_id
}

output "public_ips" {
  description = "Public IP addresses assigned to the server."
  value       = kamatera_server.my_server.public_ips
}

output "private_ips" {
  description = "Private IP addresses assigned to the server."
  value       = kamatera_server.my_server.private_ips
}

output "price_hourly_on" {
  description = "Hourly price (USD) while the server is powered on."
  value       = kamatera_server.my_server.price_hourly_on
}

output "generated_password" {
  description = "Auto-generated root/administrator password. Retrieve with: terraform output -raw generated_password"
  value       = kamatera_server.my_server.generated_password
  sensitive   = true
}
