variable "rg_test_name" {
  type        = string
  default     = "RG-Networking"
  description = "Networking RG group name"
}

variable "main_region" {
  type        = string
  default     = "East US"
  description = "Main region for infrastructure deployments"
}