rgs = {
  rg1 = {
    name       = "dev-rg1"
    location   = "eastus"
    managed_by = "Terraform"
    tags = {
      env = "dev"
    }
  }
}

networks = {
  vnet1 = {
    name                = "dev_vnet1"
    resource_group_name = "dev-rg1"
    location            = "eastus"
    address_space       = ["10.0.0.0/16"]
    tags = {
      environment = "dev"
    }

    subnets = [
      {
        name             = "frontend-subnet"
        address_prefixes = ["10.0.1.0/24"]
      },
      {
        name             = "backend-subnet"
        address_prefixes = ["10.0.2.0/24"]
      },
      {
        name             = "appgateway-subnet"
        address_prefixes = ["10.0.3.0/24"]
      }
    ]
  }
}

vms = {
  vm1 = {
    nic_name       = "frontend_nic"
    location       = "eastus2"
    rg_name        = "dev-rg1"
    vm_name        = "frontend-vm"
    subnet_name    = "frontend-subnet"
    vnet_name      = "dev_vnet1"
    pip_name       = "frontend_public_ip"
    size           = "Standard_B2s"
    admin_username = "adminuser1"
    admin_password = "Adminpassword@1"
  }
  vm2 = {
    nic_name       = "backend_nic"
    location       = "eastus2"
    rg_name        = "dev-rg1"
    vm_name        = "backend-vm"
    subnet_name    = "backend-subnet"
    pip_name       = "backend_public_ip"
    vnet_name      = "dev_vnet1"
    size           = "Standard_B2s"
    admin_username = "adminuser2"
    admin_password = "Adminpassword@2"
  }
}

public_ips = {
  vm1_ip = {
    name              = "frontend_public_ip"
    rg_name           = "dev-rg1"
    location          = "eastus"
    allocation_method = "Static"
  }
  vm2_ip = {
    name              = "backend_public_ip"
    rg_name           = "dev-rg1"
    location          = "eastus"
    allocation_method = "Static"
  }
}

dbs = {
  db1 = {
    sql_server_name              = "dev-sql-amit-server1321"
    db_name                      = "dev_db"
    rg_name                      = "dev-rg1"
    location                     = "eastus"
    version                      = "12.0"
    administrator_login          = "adminuser"
    administrator_login_password = "Cisco@1234"

  }
}

aks_clusters = {

  aks1 = {
    aks_cluster_name    = "dev-aks1"
    location            = "eastus"
    resource_group_name = "dev-rg1"
    node_count          = 1
    vm_size             = "Standard_B2s"
  }
}
