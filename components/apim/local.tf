locals {
  vnet_rg    = "rg-${var.product}-${local.naming_env}"
  vnet_name  = "${var.product}-networking-vnet-${local.naming_env}"
  naming_env = var.env == "dev" ? "preview" : var.env == "test" ? "perftest" : var.env == "stg" ? "aat" : var.env

  fqdn_map = {
    "prod" = ""
    "stg"  = "aat"
    "sbox" = "sandbox"
    "dev"  = "preview"
  }

  # Every entry carries the same attributes, null meaning the module default, so the two orderings
  # below are lists of one type.
  gateway_hostnames = {
    sps = {
      host_name           = join(".", compact(["sps-api-mgmt", lookup(local.fqdn_map, var.subscription, var.subscription), "api.hmcts.net"]))
      default_ssl_binding = null
      cert_keyvault_id    = null
    }
    appgw = {
      host_name           = join(".", compact(["sps-api-mgmt-appgw", lookup(local.fqdn_map, var.subscription, var.subscription), "api.hmcts.net"]))
      default_ssl_binding = false
      cert_keyvault_id    = null
    }
    mtls_appgw = {
      host_name           = join(".", compact(["sps-mtls-api-mgmt-appgw", lookup(local.fqdn_map, var.subscription, var.subscription), "api.hmcts.net"]))
      default_ssl_binding = false
      cert_keyvault_id    = null
    }
    fqdn = {
      host_name           = join(".", compact([lookup(local.fqdn_map, var.subscription, var.subscription), "api.hmcts.net"]))
      default_ssl_binding = false
      cert_keyvault_id    = length(data.azurerm_key_vault_certificate.certificate) > 0 ? replace(data.azurerm_key_vault_certificate.certificate[0].secret_id, "/${data.azurerm_key_vault_certificate.certificate[0].version}", "") : null
    }
  }

  # The developer portal shows an API's first gateway hostname as its request URL.
  custom_gateway_hostnames = [
    for key in(var.gateway_fqdn_first ? ["fqdn", "sps", "appgw", "mtls_appgw"] : ["sps", "appgw", "mtls_appgw", "fqdn"]) :
    local.gateway_hostnames[key]
  ]
}
data "azurerm_key_vault_certificate" "certificate" {
  count        = var.gateway_hostname.cert_name != null && var.gateway_hostname.key_vault_id != null ? 1 : 0
  name         = var.gateway_hostname.cert_name
  key_vault_id = var.gateway_hostname.key_vault_id
}
