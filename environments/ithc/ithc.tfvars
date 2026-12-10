project      = "spshmcts"
location     = "uksouth"
env          = "ithc"
subscription = "ithc"
autoShutdown = true

ssl_policy = {
  policy_type          = "Predefined"
  policy_name          = "AppGwSslPolicy20220101S"
  min_protocol_version = "TLSv1_2"
}

hub_app_gw_private_ip_address = ["10.180.13.10"]
apim_appgw_backend_pool_ips   = ["10.180.12.4"]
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
  key_vault_id = "/subscriptions/3939bf63-a2a9-404f-a023-0d21f1f14548/resourceGroups/sps-platform-ithc-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsithc"
  cert_name    = "ithc-api-hmcts-net"
}

developer_portal = {
  custom_domain_name = "amp-portal.ithc.api.hmcts.net"
  key_vault_id       = "/subscriptions/3939bf63-a2a9-404f-a023-0d21f1f14548/resourceGroups/sps-platform-ithc-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsithc"
  cert_name          = "amp-portal-ithc-api-hmcts-net"
}

management = {
  custom_domain_name = "management.ithc.api.hmcts.net"
  key_vault_id       = "/subscriptions/3939bf63-a2a9-404f-a023-0d21f1f14548/resourceGroups/sps-platform-ithc-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsithc"
  cert_name          = "wildcard-ithc-api-hmcts-net"
}

deploy_extid_rg = false

apim_diagnostic_settings = {
  frontend_request_body_bytes      = 8192
  frontend_response_body_bytes     = 8192
  backend_request_body_bytes       = 8192
  backend_response_body_bytes      = 8192
  frontend_request_headers_to_log  = ["X-Correlation-Id"]
  frontend_response_headers_to_log = ["X-Correlation-Id"]
}
