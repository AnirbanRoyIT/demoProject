variable "resource" {
  description = "Resource name (e.g., blob, sqlserver)"
  type        = string
}

variable "dns_name" {
  description = "dns name for blob, sqlserver)"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group" {
  description = "Resource group for networking components"
  type        = string
}

variable "vnet_id" {
  description = "Virtual Network ID"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for private endpoints"
  type        = string
}

variable "resource_id" {
  description = "Resource ID of the Storage Account or SQLDB"
  type        = string
}
