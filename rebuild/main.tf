# Create a resource group
resource "azurerm_resource_group" "rebuild" {
  name     = "rg-tollgate-rebuild"
  location = "North Central US"
}

# Create a virtual network within the resource group
resource "azurerm_virtual_network" "rebuild" {
  name                = "rebuild-vnet"
  resource_group_name = azurerm_resource_group.rebuild.name
  location            = azurerm_resource_group.rebuild.location
  address_space       = ["10.20.0.0/16"]
}

#create a subnet within the virtual network
resource "azurerm_subnet" "rebuild" {
  name                 = "rebuild-subnet"
  resource_group_name  = azurerm_resource_group.rebuild.name
  virtual_network_name = azurerm_virtual_network.rebuild.name
  address_prefixes     = ["10.20.1.0/24"]
}

# Create a network security group (NSG) for the subnet
resource "azurerm_network_security_group" "rebuild" {
    name                = "rebuild-nsg"
    location = azurerm_virtual_network.rebuild.location
    resource_group_name = azurerm_resource_group.rebuild.name
}

# Associate the NSG with the subnet

resource "azurerm_subnet_network_security_group_association" "rebuild" {
    subnet_id                 = azurerm_subnet.rebuild.id
    network_security_group_id = azurerm_network_security_group.rebuild.id
}

# Create a network security rule to allow HTTPS traffic from the virtual network
resource "azurerm_network_security_rule" "rebuild" {
    name                        = "Allow-HTTPS-From-VNet"
    priority                    = 100
    direction                   = "Inbound"
    access                      = "Allow"
    protocol                    = "Tcp"
    source_port_range           = "*"
    destination_port_range      = "443"
    source_address_prefix       = "VirtualNetwork"
    destination_address_prefix  = "*"
    resource_group_name         = azurerm_resource_group.rebuild.name
    network_security_group_name = azurerm_network_security_group.rebuild.name
} 
