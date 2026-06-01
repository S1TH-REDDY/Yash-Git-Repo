provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "RG" {
    name     = "3-TIER-RG"
    location = "East US"
}

resource "azurerm_virtual_network" "VNET" {
    name                = "3-TIER-VNET"
    address_space       = ["10.1.0.0/16"]
    resource_group_name = azurerm_resource_group.RG.name
    location            = azurerm_resource_group.RG.location  
}  

resource "azurerm_subnet" "WSNET" {
    name                 = "WEB-SUBNET"
    resource_group_name  = azurerm_resource_group.RG.name
    virtual_network_name = azurerm_virtual_network.VNET.name
    address_prefixes     = ["10.1.1.0/24"]
    depends_on           = [azurerm_virtual_network.VNET]
}

resource "azurerm_subnet" "ASNET" {
    name                 = "APP-SUBNET"
    resource_group_name  = azurerm_resource_group.RG.name
    virtual_network_name = azurerm_virtual_network.VNET.name
    address_prefixes     = ["10.1.2.0/24"]
    depends_on = [ azurerm_virtual_network.VNET ]
  
}