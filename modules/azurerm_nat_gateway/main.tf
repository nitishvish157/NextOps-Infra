resource "azurerm_nat_gateway" "nat" {
    for_each = var.nat_gateways
    name                     = each.value.name
    resource_group_name      = each.value.resource_groups
    location                 = each.value.location
    sku_name                 = each.value.sku_name
}