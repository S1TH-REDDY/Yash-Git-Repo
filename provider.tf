provider "azurerm" {
  features {}
  client_id       = "dc0d66ba-4788-44ac-8d58-c43e1b1c174c"
  client_secret   = "Epu8Q~CsRDmn-65RDdL_LE9NL_LJkUNKcm6.ycYl"
  tenant_id       = "465899a6-91ad-48c8-9c8d-e81790175409"
  subscription_id = "b92e8a3c-9e1b-4643-9df9-bea61f286443"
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