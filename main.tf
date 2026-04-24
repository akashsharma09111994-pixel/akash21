resource "azurerm_resource_group" "rg9" {
  for_each = var.rg_map
  name     = each.key
  location = each.value
}
# resource "azurerm_storage_account" "sa9" {
#   name                     = "minestore971111"
#   resource_group_name      = azurerm_resource_group.rg9.name
#   location                 = azurerm_resource_group.rg9.location
#   account_tier             = "Standard"
#   account_replication_type = "GRS"
# }

# resource "azurerm_storage_container" "cont" {
#   name                  = "cont9"
#   storage_account_name  = azurerm_storage_account.sa9.name
#   container_access_type = "private"
# }