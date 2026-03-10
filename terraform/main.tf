resource "azurerm_resource_group" "devops_rg" {
  name     = "devops-aks-rg"
  location = "West Europe"
}

resource "azurerm_container_registry" "acr" {
  name                = "rajivdevopsacr01"
  resource_group_name = azurerm_resource_group.devops_rg.name
  location            = azurerm_resource_group.devops_rg.location
  sku                 = "Basic"
  admin_enabled       = true
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "devops-aks-cluster"
  location            = azurerm_resource_group.devops_rg.location
  resource_group_name = azurerm_resource_group.devops_rg.name
  dns_prefix          = "devopsaks"

  default_node_pool {
    name       = "nodepool1"
    node_count = 1
    vm_size    = "Standard_D2s_v3"

    zones = []
  }

  identity {
    type = "SystemAssigned"
  }
}
