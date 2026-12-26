# Separate state storage for the pipeline
resource "azurerm_storage_container" "workload_state" {
  name                  = "tfstate-workload"
  storage_account_id    = azurerm_storage_account.state.id
  container_access_type = "private"
}

# Apply: can make changes
resource "azurerm_user_assigned_identity" "apply" {
  name                = "id-tollgate-apply"
  location            = azurerm_resource_group.identity.location
  resource_group_name = azurerm_resource_group.identity.name
}

resource "azurerm_role_assignment" "apply_workload" {
  scope                = azurerm_resource_group.workload.id
  role_definition_name = "Contributor"
  principal_id         = azurerm_user_assigned_identity.apply.principal_id
}

resource "azurerm_role_assignment" "apply_state" {
  scope                = azurerm_storage_container.workload_state.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_user_assigned_identity.apply.principal_id
}

# Plan: look only
resource "azurerm_user_assigned_identity" "plan" {
  name                = "id-tollgate-plan"
  location            = azurerm_resource_group.identity.location
  resource_group_name = azurerm_resource_group.identity.name
}

resource "azurerm_role_assignment" "plan_workload" {
  scope                = azurerm_resource_group.workload.id
  role_definition_name = "Reader"
  principal_id         = azurerm_user_assigned_identity.plan.principal_id
}

resource "azurerm_role_assignment" "plan_state" {
  scope                = azurerm_storage_container.workload_state.id
  role_definition_name = "Storage Blob Data Reader"
  principal_id         = azurerm_user_assigned_identity.plan.principal_id
}