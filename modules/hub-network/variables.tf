variable "resource_group_name" {
  type        = string
  default     = "rg-hub"
  description = "Resource group name for the Hub network."
}

variable "location" {
  type        = string
  default     = "centralindia"
  description = "Azure region for Hub resources."
}

variable "hub_vnet_name" {
  type        = string
  default     = "hub-vnet"
}

variable "hub_address_space" {
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "firewall_subnet_prefix" {
  type    = string
  default = "10.0.1.0/26"
}

variable "bastion_subnet_prefix" {
  type    = string
  default = "10.0.2.0/26"
}

variable "gateway_subnet_prefix" {
  type    = string
  default = "10.0.3.0/27"
}

variable "tags" {
  type    = map(string)
  default = {}
}
