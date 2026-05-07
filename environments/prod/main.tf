resource "azurerm_resource_group" "this" {
  name     = "rg-prod-eastus"
  location = var.location

  tags = var.tags
}

module "vnet" {
  source = "../../modules/vnet"

  vnet_name           = "vnet-prod-eastus"
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  address_space       = ["10.1.0.0/16"]

  subnet_name      = "subnet-prod"
  subnet_prefixes  = ["10.1.1.0/24"]

  tags = var.tags
}

resource "azurerm_storage_account" "this" {
  name                     = "prodstorage12345abc"

  resource_group_name      = azurerm_resource_group.this.name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = var.tags
}
