project      = "spshmcts"
location     = "uksouth"
env          = "demo"
subscription = "demo"
autoShutdown = true

# Managed identities allowed to manage APIM subscription keys on sps-api-mgmt-demo.
apim_subscription_managers = {
  # amp-demo-mi (managed-identities-demo-rg), used by service-api-marketplace
  service-api-marketplace = "45bcd085-15b1-4fe6-b70b-feb9e8a55ecc"
}

ssl_policy = {
  policy_type          = "Predefined"
  policy_name          = "AppGwSslPolicy20220101S"
  min_protocol_version = "TLSv1_2"
}

hub_app_gw_private_ip_address = ["10.180.17.10"]
apim_appgw_backend_pool_ips   = ["10.180.16.4"]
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
  key_vault_id = "/subscriptions/058bf954-ac1f-462b-bca4-42a30314bd74/resourceGroups/sps-platform-demo-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsdemo"
  cert_name    = "demo-api-hmcts-net"
}

developer_portal = {
  custom_domain_name = "amp-portal.demo.api.hmcts.net"
  key_vault_id       = "/subscriptions/058bf954-ac1f-462b-bca4-42a30314bd74/resourceGroups/sps-platform-demo-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsdemo"
  cert_name          = "amp-portal-demo-api-hmcts-net"
}

management = {
  custom_domain_name = "management.demo.api.hmcts.net"
  key_vault_id       = "/subscriptions/058bf954-ac1f-462b-bca4-42a30314bd74/resourceGroups/sps-platform-demo-rg/providers/Microsoft.KeyVault/vaults/acmedtsspsdemo"
  cert_name          = "wildcard-demo-api-hmcts-net"
}

deploy_extid_rg = false

apim_gateway_logs_enabled = true

apim_diagnostic_settings = {
  frontend_request_body_bytes      = 8192
  frontend_response_body_bytes     = 8192
  backend_request_body_bytes       = 8192
  backend_response_body_bytes      = 8192
  frontend_request_headers_to_log  = ["X-Correlation-Id"]
  frontend_response_headers_to_log = ["X-Correlation-Id"]
}

global_policy_enabled = true

cpp_private_link_endpoints = {
  "sit-dmzwaf" = {
    pls_alias       = "pls-sit-dmzwaf-01.d10f3735-ec6e-4ea2-87b0-4c6448376b8c.uksouth.azure.privatelinkservice"
    request_message = "SPS Demo (DTS-SPS-DEMO) CNP Access to SIT WAF (CPP)"
  }
}