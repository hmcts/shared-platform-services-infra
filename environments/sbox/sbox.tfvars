project      = "spshmcts"
location     = "uksouth"
env          = "sbox"
subscription = "sbox"
autoShutdown = true

# The developer portal shows sandbox.api.hmcts.net as each API's request URL.
gateway_fqdn_first = true

# Managed identities allowed to manage APIM subscription keys on sps-api-mgmt-sbox.
apim_subscription_managers = {
  # amp-sandbox-mi (DCD-CFT-Sandbox / managed-identities-sandbox-rg), used by service-api-marketplace
  service-api-marketplace = "c3de4f49-b1f5-47ac-b178-d236f14d3dfa"
}

# User-assigned identity on sps-api-mgmt-sbox for token exchange (API Marketplace token translation POC).
apim_token_exchange_identity_enabled = true

# Shared token exchange fragment (token-exchange), included by API policies on sps-api-mgmt-sbox.
# Each API repo passes the tenant, audience and its own consumer map.
token_exchange = {}

ssl_policy = {
  policy_type          = "Predefined"
  policy_name          = "AppGwSslPolicy20220101S"
  min_protocol_version = "TLSv1_2"
}

hub_app_gw_private_ip_address = ["10.180.1.10"]
apim_appgw_backend_pool_ips   = ["10.180.0.4"]
apim_appgw_backend_pool_fqdns = []


# Cross-tenant peering is being removed. Peerings are empty so the existing ones are destroyed;
# the subscription IDs stay so the providers can still reach them. Remove this block with the component code.
cross_tenant_peering = {
  cnp_subscription_id = "bd2864ed-4f3e-45ed-9c6a-8d179674bab1" # DTS-SPS-SBOX
  cpp_subscription_id = "e6b5053b-4c38-4475-a835-a025aeb3d8c7" # CPP Strategic Platform - non-live
}

# Private Endpoints to CPP Private Link Services (replaces VNet peering to the CPP WAF load balancer).
# Connection is auto-approved by the PLS for this subscription (cpp-automation-terraform, 71-private-link-service.tf).
cpp_private_link_endpoints = {
  "dev-dmzwaf" = {
    pls_alias       = "pls-dev-dmzwaf-01.38a035d0-3a20-411a-875e-1d72cb1f89c4.uksouth.azure.privatelinkservice"
    request_message = "SPS sbox access to CPP DEV DMZ WAF"
  }
}

networking = {
  hub = {
    next_hop_ip         = "10.10.200.36"
    subscription_id     = "ea3a8c1e-af9d-4108-bc86-a7e2d267f49c"
    vnet_name           = "hmcts-hub-sbox-int"
    resource_group_name = "hmcts-hub-sbox-int"
  }
  vpn = {}
}
gateway_hostname = {
  key_vault_id = "/subscriptions/bd2864ed-4f3e-45ed-9c6a-8d179674bab1/resourceGroups/sps-platform-sbox-rg/providers/Microsoft.KeyVault/vaults/acmedtsspssbox"
  cert_name    = "sandbox-api-hmcts-net"
}

developer_portal = {
  custom_domain_name = "amp-portal.sandbox.api.hmcts.net"
  key_vault_id       = "/subscriptions/bd2864ed-4f3e-45ed-9c6a-8d179674bab1/resourceGroups/sps-platform-sbox-rg/providers/Microsoft.KeyVault/vaults/acmedtsspssbox"
  cert_name          = "amp-portal-sandbox-api-hmcts-net"
}

management = {
  custom_domain_name = "management.sandbox.api.hmcts.net"
  key_vault_id       = "/subscriptions/bd2864ed-4f3e-45ed-9c6a-8d179674bab1/resourceGroups/sps-platform-sbox-rg/providers/Microsoft.KeyVault/vaults/acmedtsspssbox"
  cert_name          = "wildcard-sandbox-api-hmcts-net"
}

deploy_extid_rg = true

apim_gateway_logs_enabled = true

apim_app_insights_sampling_percentage = 100

apim_diagnostic_settings = {
  frontend_request_body_bytes      = 8192
  frontend_response_body_bytes     = 8192
  backend_request_body_bytes       = 8192
  backend_response_body_bytes      = 8192
  frontend_request_headers_to_log  = ["X-Correlation-Id"]
  frontend_response_headers_to_log = ["X-Correlation-Id"]
}

debug_vm = {
  enabled = true
}

global_policy_enabled = true
