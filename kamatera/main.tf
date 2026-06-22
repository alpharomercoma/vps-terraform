# Kamatera provider.
#
# Authentication is read from the environment — export these before running:
#   export KAMATERA_API_CLIENT_ID="<your client id>"
#   export KAMATERA_API_SECRET="<your secret>"
provider "kamatera" {
}

resource "kamatera_server" "my_server" {
  name          = var.server_name
  datacenter_id = var.datacenter_id
  image_id      = var.image_id
  cpu_type      = var.cpu_type
  cpu_cores     = var.cpu_cores
  ram_mb        = var.ram_mb
  disk_sizes_gb = var.disk_sizes_gb
  billing_cycle = var.billing_cycle
}
