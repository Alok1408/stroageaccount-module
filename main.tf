
resource "azurerm_resource_group" "alpha" {
  for_each = var.rg
  name     = each.value.name
  location = each.value.location
}

resource "azurerm_storage_account" "storage" {
    for_each = var.rg
  name                     = each.value.storage_name
  resource_group_name      = azurerm_resource_group.alpha[each.key].name
  location                 = each.value.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = each.value.name
  }
}