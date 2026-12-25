resource "azurerm_subnet" "subnet" {
    for_each = var.subnets
    name                     = each.value.name
    resource_group_name      = each.value.resource_groups
    virtual_network_name = var.virtual_network_names[each.value.virtual_networks]
    address_prefixes         = each.value.address_prefixes
}