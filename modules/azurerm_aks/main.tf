
resource "azurerm_kubernetes_cluster" "aks" {
  for_each = var.aks_clusters

  name                = each.value.aks_cluster_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  dns_prefix = "${each.key}-dns"

  default_node_pool {
    name       = "default"
    node_count = each.value.node_count
    vm_size    = each.value.vm_size
  }

 identity {
    type = "SystemAssigned"
  }
  

}
