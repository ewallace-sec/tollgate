variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "northcentralus"
}

variable "my_ip" {
  description = "IP allowed to SSH, in CIDR form"
  type        = string

  validation {
    condition     = !contains(["0.0.0.0/0", "*", "Internet"], var.my_ip)
    error_message = "SSH can't be open to the whole internet."
  }
}