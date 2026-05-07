resource "azurerm_resource_group" "this" {
  name     = "rg-dev-eastus"
  location = var.location

  tags = var.tags
}

module "vnet" {
  source = "../../modules/vnet"

  vnet_name           = "vnet-dev-eastus"
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  address_space       = ["10.0.0.0/16"]

  subnet_name     = "subnet-dev"
  subnet_prefixes = ["10.0.1.0/24"]

  tags = var.tags
}

resource "azurerm_storage_account" "this" {
  name = "devstorage12345abc"

  resource_group_name      = azurerm_resource_group.this.name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = var.tags
}
