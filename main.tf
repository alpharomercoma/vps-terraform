terraform {
  required_providers {
    kamatera = {
      source = "Kamatera/kamatera"
    }
  }
}

provider "kamatera" {
}

resource "kamatera_server" "my_server" {
  name          = "my-server"
  datacenter_id = "AS"
  image_id      = "6000C293223080017b150b6f15ccf71c"
  cpu_type      = "B"
  cpu_cores     = 1
  ram_mb        = 1024
  disk_sizes_gb = [10]
  billing_cycle = "hourly"
}
