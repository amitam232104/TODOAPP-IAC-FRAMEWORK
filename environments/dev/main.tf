module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_virtual_network"
  networks   = var.networks
}

# module "pubic_ip" {
#   depends_on = [module.virtual_network]
#   source     = "../../modules/azurerm_public_ip"
#   public_ips = var.public_ips
# }

# module "compute" {
#   depends_on = [module.pubic_ip]
#   source     = "../../modules/azurerm_compute"
#   vms        = var.vms
# }

# module "sql_server" {
#   depends_on = [ module.resource_group ]
#   source = "../../modules/azurerm_sql_server"
#   dbs = var.dbs
# }

# module "database" {
#   depends_on = [module.resource_group]
#   source     = "../../modules/azurerm_sql_database"
#   dbs        = var.dbs
# }

# module "aks_cluster" {
#   depends_on   = [module.resource_group]
#   source       = "../../modules/azurerm_aks"
#   aks_clusters = var.aks_clusters
# }