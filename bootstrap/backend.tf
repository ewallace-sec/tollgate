terraform {
  backend "azurerm" {
    use_cli              = true
    use_azuread_auth     = true
    storage_account_name = "sttollgatetncabs"
    container_name       = "tfstate"
    key                  = "bootstrap.tfstate"
  }
}
