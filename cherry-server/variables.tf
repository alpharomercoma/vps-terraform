variable "project_id" {
  description = "ID of the Cherry Servers project the server belongs to. Find it in the portal URL or via the cherryservers_project data source. Required — has no default."
  type        = number

  validation {
    condition     = var.project_id > 0
    error_message = "project_id must be a positive number."
  }
}

variable "plan" {
  description = "Slug of the server plan (e.g. \"B1-1-1gb-20s-shared\"). See https://api.cherryservers.com/doc/#tag/Plans/operation/get-plans"
  type        = string
  default     = "B1-1-1gb-20s-shared"
}

variable "region" {
  description = "Slug of the region (e.g. \"LT-Siauliai\", \"EU-Nord-1\", \"US-Chicago\"). See https://api.cherryservers.com/doc/#tag/Regions/operation/get-regions"
  type        = string
  default     = "LT-Siauliai"
}

variable "image" {
  description = "Slug of the operating system image to provision. Changing this triggers a server re-install."
  type        = string
  default     = "ubuntu_22_04"
}

variable "hostname" {
  description = "Hostname of the server."
  type        = string
  default     = "cherry-server-1"
}

variable "ssh_key_ids" {
  description = "Set of SSH key IDs allowed to log in to the server. Manage keys with the cherryservers_ssh_key resource. Changing this triggers a server re-install."
  type        = set(string)
  default     = []
}

variable "spot_instance" {
  description = "If true, provisions the server as a (cheaper, preemptible) spot instance."
  type        = bool
  default     = false
}

variable "cycle" {
  description = "Billing cycle slug for the server: \"hourly\" or \"monthly\"."
  type        = string
  default     = "hourly"

  validation {
    condition     = contains(["hourly", "monthly"], var.cycle)
    error_message = "cycle must be either \"hourly\" or \"monthly\"."
  }
}

variable "tags" {
  description = "Key/value metadata applied to the server."
  type        = map(string)
  default     = {}
}
