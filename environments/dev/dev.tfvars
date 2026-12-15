project      = "spshmcts"
location     = "uksouth"
env          = "dev"
subscription = "preview"
autoShutdown = true

# User-assigned identity on sps-api-mgmt-preview for token exchange (API Marketplace token translation: preview -> CP SIT).
apim_token_exchange_identity_enabled = true

# Shared token exchange fragment (token-exchange), included by API policies on sps-api-mgmt-preview.
# Each API repo passes the tenant, audience and its own consumer map.
token_exchange = {}

# Preview calls CP SIT (ccp-marketplace.sit), whose certificates chain through the SIT intermediate CA.
# Was added to sps-api-mgmt-preview by hand; kept here so a Terraform apply does not remove it.
apim_additional_ca_certificates = {
  "cpp-sit-intermediate" = {
    certificate_file = "cpp-sit-intermediate-ca.cer"
  }
}

ssl_policy = {
  policy_type          = "Predefined"
  policy_name          = "AppGwSslPolicy20220101S"
  min_protocol_version = "TLSv1_2"
}

hub_app_gw_private_ip_address = ["10.180.5.10"]
apim_appgw_backend_pool_ips   = ["10.180.4.4"]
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
  key_vault_id = "/subscriptions/7cfd7e05-06a1-4d9b-a426-db304bc99aab/resourceGroups/sps-platform-dev-rg/providers/Microsoft.KeyVault/vaults/acmedtsspspreview"
  cert_name    = "preview-api-hmcts-net"
}
developer_portal = {
  custom_domain_name = "amp-portal.preview.api.hmcts.net"
  key_vault_id       = "/subscriptions/7cfd7e05-06a1-4d9b-a426-db304bc99aab/resourceGroups/sps-platform-dev-rg/providers/Microsoft.KeyVault/vaults/acmedtsspspreview"
  cert_name          = "amp-portal-preview-api-hmcts-net"
}

management = {
  custom_domain_name = "management.preview.api.hmcts.net"
  key_vault_id       = "/subscriptions/7cfd7e05-06a1-4d9b-a426-db304bc99aab/resourceGroups/sps-platform-dev-rg/providers/Microsoft.KeyVault/vaults/acmedtsspspreview"
  cert_name          = "wildcard-preview-api-hmcts-net"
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

# Live global policy was the empty default when this was enabled, so nothing on the instance is replaced.
global_policy_enabled = true

debug_vm = {
  enabled = true
}

# Cross-tenant peering is being removed. Peerings are empty so the existing ones are destroyed;
# the subscription IDs stay so the providers can still reach them. Remove this block with the component code.
cross_tenant_peering = {
  cnp_subscription_id = "7cfd7e05-06a1-4d9b-a426-db304bc99aab" # DTS-SPS-PREVIEW
  cpp_subscription_id = "e6b5053b-4c38-4475-a835-a025aeb3d8c7" # CPP Strategic Platform - non-live
}

# Private Endpoints to CPP Private Link Services (replaces VNet peering to the CPP WAF load balancer).
# Connection is auto-approved by the PLS for this subscription (cpp-automation-terraform, 71-private-link-service.tf).
cpp_private_link_endpoints = {
  "sit-dmzwaf" = {
    pls_alias       = "pls-sit-dmzwaf-01.d10f3735-ec6e-4ea2-87b0-4c6448376b8c.uksouth.azure.privatelinkservice"
    request_message = "SPS Preview (Dev) CPP Access to SIT WAF"
  }
}