# Cherry Servers provider.
#
# Authentication is read from the environment — export one of these before running
# (no API token is stored in any file in this repo):
#   export CHERRY_AUTH_TOKEN="<your api token>"
#   # or the legacy name:
#   export CHERRY_AUTH_KEY="<your api token>"
#
# Create a token in the Cherry Servers portal: https://portal.cherryservers.com/settings/api-keys
provider "cherryservers" {
}

resource "cherryservers_server" "my_server" {
  project_id    = var.project_id
  plan          = var.plan
  region        = var.region
  image         = var.image
  hostname      = var.hostname
  ssh_key_ids   = var.ssh_key_ids
  spot_instance = var.spot_instance
  cycle         = var.cycle
  tags          = var.tags
}
