output "server_id" {
  description = "Cherry Servers server identifier."
  value       = cherryservers_server.my_server.id
}

output "hostname" {
  description = "Hostname assigned to the server."
  value       = cherryservers_server.my_server.hostname
}

output "ip_addresses" {
  description = "All IP addresses attached to the server (address, family, CIDR, type)."
  value       = cherryservers_server.my_server.ip_addresses
}

output "public_ips" {
  description = "Public (primary-ip / floating-ip) addresses attached to the server."
  value = [
    for ip in cherryservers_server.my_server.ip_addresses :
    ip.address if contains(["primary-ip", "floating-ip"], ip.type)
  ]
}

output "power_state" {
  description = "Power state of the server, e.g. \"Powered on\"."
  value       = cherryservers_server.my_server.power_state
}

output "state" {
  description = "Provisioning state of the server, e.g. \"pending\" or \"active\"."
  value       = cherryservers_server.my_server.state
}

output "pricing" {
  description = "Server pricing data (price and currency)."
  value       = cherryservers_server.my_server.pricing
}
