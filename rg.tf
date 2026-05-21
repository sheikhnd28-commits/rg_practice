
# resource "azurerm_resource_group" "rg" {
#   count    = 3
#   name     = "sonu22${count.index}"
#   location = "eastus"
# }




# # resource "azurerm_storage_account" "stg" {
# #   depends_on = [ azurerm_resource_group.rg ]
# #   name     = var.stg22
# #   resource_group_name = azurerm_resource_group.rg.name
# #   location = "eastus"
# #   account_tier = "Standard"
# #   account_replication_type = "LRS"

# # }

# resource "azurerm_storage_account" "stg" {
#   depends_on               = [azurerm_resource_group.rg]
#   count                    = 3
#   name                     = "stgsonu22${count.index}"
#   resource_group_name      = azurerm_resource_group.rg[count.index].name
#   location                 = "eastus"
#   account_tier             = "Standard"
#   account_replication_type = "LRS"
# }


resource "azurerm_resource_group" "rg" {
  count = length(var.rg)
  name = var.rg[count.index]
  location = "eastus"
}