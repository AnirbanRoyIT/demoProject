variable "resource_group_name" {
  type= string
  description = "This defines the name of the resource group"
}

variable "location" {
  type= string
  description = "This defines the location of the resource group and the resources"
}

variable "tags" {
  description = "Tags to associate with the resource group"
  type        = map(string)
  default     = {}
}
