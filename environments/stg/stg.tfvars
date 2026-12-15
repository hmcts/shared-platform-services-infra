project      = "spshmcts"
env          = "stg"
subscription = "aat"

# Managed identities allowed to manage APIM subscription keys on sps-api-mgmt-aat.
apim_subscription_managers = {
  # amp-aat-mi (managed-identities-aat-rg), used by service-api-marketplace
  service-api-marketplace = "6e337a81-8e59-4ae4-8feb-9108f9a49a27"
}

# User-assigned identity on sps-api-mgmt-aat for token exchange (API Marketplace: aat -> CP prp, CP live directory).
apim_token_exchange_identity_enabled = true

# Shared token exchange fragment (token-exchange), included by API policies on sps-api-mgmt-aat.
# Each API repo passes the tenant, audience and its own consumer map.
token_exchange = {}

hub_app_gw_private_ip_address = ["10.180.21.10"]
apim_appgw_backend_pool_ips   = ["10.180.20.4"]
apim_appgw_backend_pool_fqdns = []
apim_sku_name                 = "Developer"
networking = {
  hub = {
    next_hop_ip         = "10.11.8.36"
    subscription_id     = "0978315c-75fe-4ada-9d11-1eb5e0e0b214"
    vnet_name           = "hmcts-hub-prod-int"
    resource_group_name = "hmcts-hub-prod-int"
  }
  vpn = {}
}

gateway_hostname = {
  key_vault_id       = "/subscriptions/70bea6e3-384f-4cf4-b551-743a78d716cd/resourceGroups/sps-platform-stg-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsstg"
  cert_name          = "aat-api-hmcts-net"
}

developer_portal = {
  custom_domain_name = "amp-portal.aat.api.hmcts.net"
  key_vault_id       = "/subscriptions/70bea6e3-384f-4cf4-b551-743a78d716cd/resourceGroups/sps-platform-stg-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsstg"
  cert_name          = "amp-portal-aat-api-hmcts-net"
}

management = {
  custom_domain_name = "management.aat.api.hmcts.net"
  key_vault_id       = "/subscriptions/70bea6e3-384f-4cf4-b551-743a78d716cd/resourceGroups/sps-platform-stg-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsstg"
  cert_name          = "wildcard-aat-api-hmcts-net"
}

deploy_extid_rg = true

apim_app_insights_sampling_percentage = 100

apim_diagnostic_settings = {
  frontend_request_body_bytes      = 8192
  frontend_response_body_bytes     = 8192
  backend_request_body_bytes       = 8192
  backend_response_body_bytes      = 8192
  frontend_request_headers_to_log  = ["X-Correlation-Id"]
  frontend_response_headers_to_log = ["X-Correlation-Id"]
}

identity_provider = {
  app_id_secret_name     = "api-marketplace-apim-prod-app-id"
  app_secret_secret_name = "api-marketplace-apim-prod-secret"
}

global_policy_enabled = true

cpp_private_link_endpoints = {
  "prp-dmzwaf" = {
    pls_alias       = "pls-prp-dmzwaf-01.4aed83b1-6cc1-4521-8c38-53796cba0e00.uksouth.azure.privatelinkservice"
    request_message = "SPS Staging CPP Access to PRP WAF"
  }
}

debug_vm = {
  enabled = true
}

apim_gateway_logs_enabled = true
