resource "azurerm_network_interface" "nic" {
  for_each = var.network_interfaces

  name                = each.value.name
  resource_group_name = each.value.resource_groups
  location            = each.value.location

  ip_configuration {
    name                          = each.value.ip_configuration.name
    subnet_id = var.subnet_ids[each.value.ip_configuration.subnet_id]
    private_ip_address_allocation = each.value.ip_configuration.private_ip_address_allocation
    public_ip_address_id = var.public_ip_ids[each.value.ip_configuration.public_ip_address_id]
  }
}

# NSG Association with NIC

resource "azurerm_network_interface_security_group_association" "nsg_nic" {
  for_each = var.network_interfaces

  network_interface_id = azurerm_network_interface.nic[each.key].id

  network_security_group_id = var.nsg_ids[each.value.network_security_groups]
}