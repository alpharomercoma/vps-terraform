terraform {
  required_version = ">= 1.3"

  required_providers {
    cherryservers = {
      source  = "cherryservers/cherryservers"
      version = "~> 1.5"
    }
  }
}
