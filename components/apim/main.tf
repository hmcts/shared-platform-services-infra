module "ctags" {
  source       = "git::https://github.com/hmcts/terraform-module-common-tags.git?ref=master"
  environment  = var.env
  product      = var.product
  builtFrom    = var.builtFrom
  expiresAfter = var.expiresAfter
}

module "api-mgmt" {
  source                               = "git::https://github.com/hmcts/cnp-module-api-mgmt-private.git?ref=change/top_level_domain"
  location                             = var.location
  custom_name                          = "sps-api-mgmt-${var.subscription}"
  sku_name                             = var.apim_sku_name
  virtual_network_resource_group       = local.vnet_rg
  virtual_network_name                 = local.vnet_name
  environment                          = var.env
  virtual_network_type                 = "Internal"
  additional_routes_apim               = var.additional_routes_apim
  department                           = var.department
  common_tags                          = module.ctags.common_tags
  route_next_hop_in_ip_address         = var.networking.hub.next_hop_ip
  publisher_email                      = var.publisher_email
  disable_trusted_service_connectivity = var.disable_trusted_service_connectivity
  custom_nsg_rules                     = var.apim_custom_nsg_rules
  cert_domain                          = "api"
  custom_gateway_hostnames = [
    { host_name = join(".", compact(["sps-api-mgmt", lookup(local.fqdn_map, var.subscription, var.subscription), "api.hmcts.net"])) },
    { host_name = join(".", compact(["sps-api-mgmt-appgw", lookup(local.fqdn_map, var.subscription, var.subscription), "api.hmcts.net"])), default_ssl_binding = false },
    { host_name = join(".", compact(["sps-mtls-api-mgmt-appgw", lookup(local.fqdn_map, var.subscription, var.subscription), "api.hmcts.net"])), default_ssl_binding = false },
    { host_name = join(".", compact([lookup(local.fqdn_map, var.subscription, var.subscription), "api.hmcts.net"])), cert_keyvault_id = length(data.azurerm_key_vault_certificate.certificate) > 0 ? replace(data.azurerm_key_vault_certificate.certificate[0].secret_id, "/${data.azurerm_key_vault_certificate.certificate[0].version}", "") : null, default_ssl_binding = false },
  ]
  developer_portal = {
    sign_in_enabled = false
    sign_up         = null
    custom_domain = {
      fqdn         = var.developer_portal.custom_domain_name
      key_vault_id = var.developer_portal.key_vault_id
      cert_name    = var.developer_portal.cert_name
    }
  }
  management = {
    fqdn         = var.management.custom_domain_name
    key_vault_id = var.management.key_vault_id
    cert_name    = var.management.cert_name
  }
  apim_diagnostic_settings = var.apim_diagnostic_settings
  acme_environment         = var.env == "dev" ? "preview" : var.env == "test" ? "perftest" : null
  acme_rg_name             = contains(["dev", "test"], var.env) ? "sps-platform-${var.env}-rg" : null
  key_vault_environment    = var.env == "dev" ? "preview" : var.env == "test" ? "perftest" : var.env == "stg" ? "aat" : null

  certificates = merge(
    {
      "cpp-root" = {
        base64     = data.azurerm_key_vault_secret.base64_cpp_root_ca.value
        store_name = "Root"
      }
    },
    # sbox's base64-cpp-intermediate-ca Key Vault secret holds the Dev intermediate CA, not a
    # valid sbox CA, so skip adding it here until the secret has correct sbox content.
    var.env == "sbox" ? {} : {
      "cpp-intermediate" = {
        base64     = data.azurerm_key_vault_secret.base64_cpp_intermediate_ca.value
        store_name = "CertificateAuthority"
      }
    },
    {
      for name, cert in var.apim_additional_ca_certificates : name => {
        base64     = filebase64("${path.module}/certificates/${cert.certificate_file}")
        store_name = cert.store_name
      }
    }
  )

  # Token exchange identity, attached alongside the system-assigned identity (see identity.tf).
  additional_user_assigned_managed_identity_ids = azurerm_user_assigned_identity.token_exchange[*].id
}

resource "azurerm_api_management_named_value" "environment" {
  name                = "environment"
  resource_group_name = local.vnet_rg
  api_management_name = module.api-mgmt.name
  display_name        = "environment"
  value               = var.env

  depends_on = [module.api-mgmt]
}

data "azurerm_key_vault_certificate" "portal" {
  count        = var.developer_portal.custom_domain_name != null ? 1 : 0
  name         = var.developer_portal.cert_name
  key_vault_id = var.developer_portal.key_vault_id
}

data "azurerm_key_vault" "this" {
  name                = "kvspsplatform${var.subscription}"
  resource_group_name = "rg-sps-platform-${var.subscription}"
}

data "azurerm_key_vault_secret" "base64_cpp_root_ca" {
  name         = "base64-cpp-root-ca"
  key_vault_id = data.azurerm_key_vault.this.id
}

data "azurerm_key_vault_secret" "base64_cpp_intermediate_ca" {
  name         = "base64-cpp-intermediate-ca"
  key_vault_id = data.azurerm_key_vault.this.id
}
