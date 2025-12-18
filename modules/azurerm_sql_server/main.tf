# resource "azurerm_mssql_server" "sql_server" {
#     for_each = var.dbs
#   name                         = each.value.sql_server_name
#   resource_group_name          = each.value.rg_name
#   location                     = each.value.location
#   version                      = "12.0"
#   administrator_login          = each.value.administrator_login 
#   administrator_login_password = each.value.administrator_login_password
# }