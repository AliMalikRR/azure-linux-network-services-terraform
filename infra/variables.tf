variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "East US"
}
variable "admin_username" {
  description = "Admin username for the Linux VMs."
  type        = string
  default     = "azureuser"
}

variable "admin_ssh_public_key" {
  description = "SSH public key for logging in to the Linux VMs."
  type        = string
}