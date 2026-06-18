variable "server_name" {
  description = "Name of the Kamatera server. Only letters, digits, dashes (-) and dots (.) are allowed. Note: Kamatera may append a numeric suffix (e.g. \"-1\") at creation time."
  type        = string
  default     = "my-server-1"

  validation {
    condition     = can(regex("^[A-Za-z0-9.-]+$", var.server_name))
    error_message = "server_name may contain only letters, digits, dashes (-) and dots (.)."
  }
}

variable "datacenter_id" {
  description = "Kamatera datacenter ID (e.g. \"AS\" = Hong Kong/Asia, \"EU\" = Amsterdam, \"US-NY2\" = New York)."
  type        = string
  default     = "AS"
}

variable "image_id" {
  description = "Kamatera OS image ID to provision the server from."
  type        = string
  default     = "6000C293223080017b150b6f15ccf71c"
}

variable "cpu_type" {
  description = "CPU type: \"B\" (Burst), \"A\" (Availability), \"T\" (Type-T), \"D\" (Dedicated)."
  type        = string
  default     = "B"

  validation {
    condition     = contains(["A", "B", "T", "D"], var.cpu_type)
    error_message = "cpu_type must be one of: A, B, T, D."
  }
}

variable "cpu_cores" {
  description = "Number of CPU cores."
  type        = number
  default     = 1
}

variable "ram_mb" {
  description = "Amount of RAM in megabytes."
  type        = number
  default     = 1024
}

variable "disk_sizes_gb" {
  description = "List of disk sizes in gigabytes; each element is one attached disk."
  type        = list(number)
  default     = [10]
}

variable "billing_cycle" {
  description = "Billing cycle for the server: \"hourly\" or \"monthly\"."
  type        = string
  default     = "hourly"

  validation {
    condition     = contains(["hourly", "monthly"], var.billing_cycle)
    error_message = "billing_cycle must be either \"hourly\" or \"monthly\"."
  }
}
