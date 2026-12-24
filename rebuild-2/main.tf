# Create a resource group
resource "azurerm_resource_group" "example" {
  name     = "rg-tollgate-rebuild2"
  location = "northcentralus"
}

# Create a virtual network within the resource group
resource "azurerm_virtual_network" "example" {
  name                = "vnet-tollgate-rebuild-2"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  address_space       = ["10.30.0.0/16"]
}

resource "azurerm_subnet" "example" {
  name                 = "subnet-tollgate-rebuild-2"
  resource_group_name  = azurerm_resource_group.example.name
  virtual_network_name = azurerm_virtual_network.example.name
  address_prefixes     = ["10.30.5.0/24"]
}

resource "azurerm_network_security_group" "example" {
  name                = "nsg-tollgate-rebuild2"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
}

resource "azurerm_network_security_rule" "custom" {
  name = "allow-ssh-from-vnet"

  resource_group_name         = azurerm_resource_group.example.name
  network_security_group_name = azurerm_network_security_group.example.name

  priority                   = 100
  direction                  = "Inbound"
  access                     = "Allow"
  protocol                   = "Tcp"
  source_port_range          = "*"
  destination_port_range     = "22"
  destination_address_prefix = "*"
  source_address_prefix      = "VirtualNetwork"
}

resource "azurerm_subnet_network_security_group_association" "example" {
  subnet_id                 = azurerm_subnet.example.id
  network_security_group_id = azurerm_network_security_group.example.id
}