resource "azurerm_resource_group" "RG" {
  name = "${var.prefix}-RG"
  location = "canadacentral"
}

resource "azurerm_app_service_plan" "ASP" {
  name                = "${var.prefix}-ASP"
  location            = "${azurerm_resource_group.RG.location}"
  resource_group_name = "${azurerm_resource_group.RG.name}"
  sku {
    tier = "Standard"
    size = "S1"
  }
}

resource "azurerm_app_service" "AS" {
  name                = "${var.prefix}-webapp"
  location            = "${azurerm_resource_group.RG.location}"
  resource_group_name = "${azurerm_resource_group.RG.name}"
  app_service_plan_id = "${azurerm_app_service_plan.ASP.id}"

}

resource "azurerm_app_service_slot" "SLOT" {
  name                = "${var.prefix}-staging"
  location            = "${azurerm_resource_group.RG.location}"
  resource_group_name = "${azurerm_resource_group.RG.name}"
  app_service_plan_id = "${azurerm_app_service_plan.ASP.id}"
  app_service_name    = "${azurerm_app_service.AS.name}"

}

resource "azurerm_app_service_source_control" "SCM" {
  app_id   = azurerm_app_service.AS.id
  repo_url = "https://github.com/TheGreek-god/voting-app.git"
  branch   = "main"
}

resource "azurerm_app_service_source_control_slot" "SCM1" {
  slot_id   = azurerm_app_service_slot.SLOT.id
  repo_url = "hhttps://github.com/TheGreek-god/voting-app.git"
  branch   = "main"
}

