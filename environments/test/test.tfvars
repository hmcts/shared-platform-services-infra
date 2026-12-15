project      = "spshmcts"
location     = "uksouth"
env          = "test"
subscription = "perftest"
autoShutdown = true

# Managed identities allowed to manage APIM subscription keys on sps-api-mgmt-perftest.
apim_subscription_managers = {
  # amp-perftest-mi (managed-identities-perftest-rg), used by service-api-marketplace
  service-api-marketplace = "c67ecc49-fb54-4475-bb5f-3ec03cb8baaa"
}

# User-assigned identity on sps-api-mgmt-perftest for token exchange.
apim_token_exchange_identity_enabled = true

# Shared token exchange fragment (token-exchange), included by API policies on sps-api-mgmt-perftest.
# Each API repo passes the tenant, audience and its own consumer map.
token_exchange = {}

global_policy_enabled = true

ssl_policy = {
  policy_type          = "Predefined"
  policy_name          = "AppGwSslPolicy20220101S"
  min_protocol_version = "TLSv1_2"
}

hub_app_gw_private_ip_address = ["10.180.9.10"]
apim_appgw_backend_pool_ips   = ["10.180.8.4"]
apim_appgw_backend_pool_fqdns = []

networking = {
  hub = {
    next_hop_ip         = "10.11.72.36"
    subscription_id     = "fb084706-583f-4c9a-bdab-949aac66ba5c"
    vnet_name           = "hmcts-hub-nonprodi"
    resource_group_name = "hmcts-hub-nonprodi"
  }
  vpn = {}
}

gateway_hostname = {
  key_vault_id       = "/subscriptions/4e0267c8-d18a-460b-8707-496f0b36954d/resourceGroups/sps-platform-test-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsperftest"
  cert_name          = "perftest-api-hmcts-net"
}

developer_portal = {
  custom_domain_name = "amp-portal.perftest.api.hmcts.net"
  key_vault_id       = "/subscriptions/4e0267c8-d18a-460b-8707-496f0b36954d/resourceGroups/sps-platform-test-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsperftest"
  cert_name          = "amp-portal-perftest-api-hmcts-net"
}

management = {
  custom_domain_name = "management.perftest.api.hmcts.net"
  key_vault_id       = "/subscriptions/4e0267c8-d18a-460b-8707-496f0b36954d/resourceGroups/sps-platform-test-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsperftest"
  cert_name          = "wildcard-perftest-api-hmcts-net"
}

deploy_extid_rg = false

apim_diagnostic_settings = {
  frontend_request_body_bytes  = 8192
  frontend_response_body_bytes = 8192
  backend_request_body_bytes   = 8192
  backend_response_body_bytes  = 8192
}

cpp_private_link_endpoints = {
  "nft-dmzwaf" = {
    pls_alias       = "pls-nft-dmzwaf-01.45a4a702-5cea-451f-98aa-d6b141f09df6.uksouth.azure.privatelinkservice"
    request_message = "SPS Preview (Dev) CPP Access to NFT WAF"
  }
}

debug_vm = {
  enabled = true
}

apim_gateway_logs_enabled = true
