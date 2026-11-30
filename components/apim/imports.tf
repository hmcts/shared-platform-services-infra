# The token exchange identity on preview was created by a cancelled apply (30 Nov 2026), so it exists in
# Azure but not in Terraform state. Adopt it instead of trying to create it again. Safe to remove once applied.
import {
  for_each = var.apim_token_exchange_identity_enabled && var.subscription == "preview" ? toset(["preview"]) : toset([])
  to       = azurerm_user_assigned_identity.token_exchange[0]
  id       = "/subscriptions/7cfd7e05-06a1-4d9b-a426-db304bc99aab/resourceGroups/rg-sps-platform-preview/providers/Microsoft.ManagedIdentity/userAssignedIdentities/sps-api-mgmt-token-exchange-preview"
}
