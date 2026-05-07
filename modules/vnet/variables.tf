variable "vnet_name" {}
variable "location" {}
variable "resource_group_name" {}
variable "address_space" {}
variable "subnet_name" {}
variable "subnet_prefixes" {}

variable "tags" {
  type = map(string)
}
