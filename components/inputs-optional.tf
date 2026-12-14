# Variables that have default values and are not required to be set by the user. These can be overridden if needed, but will not cause an error if left unset.

variable "location" {
  type    = string
  default = "UK South"
}

variable "networking" {
  type = object({
    hub = optional(object({
      next_hop_ip         = optional(string, "10.11.72.36")
      subscription_id     = optional(string, "fb084706-583f-4c9a-bdab-949aac66ba5c")
      vnet_name           = optional(string, "hmcts-hub-nonprodi")
      resource_group_name = optional(string, "hmcts-hub-nonprodi")
    }))
    vpn = optional(object({
      subscription_id     = optional(string, "ed302caf-ec27-4c64-a05e-85731c3ce90e")
      vnet_name           = optional(string, "mgmt-vpn-2-vnet")
      resource_group_name = optional(string, "mgmt-vpn-2-mgmt")
    }))
  })
  description = "Networking configuration for the virtual network."
  default = {
    hub = {}
    vpn = {}
  }
}

# Declared to satisfy the shared tfvars file; not used directly in components
variable "destinations" { default = {} }
variable "frontends" { default = {} }
variable "private_ip_address" { default = "" }

variable "department" { default = "sps" }
variable "apim_sku_name" { default = "Developer" }
variable "ssl_policy" { default = null }

variable "key_vault_subscription" {
  default = null
}

# Configuration for cross-tenant VNet peering providers and peering targets.
# Subscription ID defaults match the known sbox/nonlive values and can be overridden per environment.
variable "cross_tenant_peering" {
  type = object({
    # The CNP (hmcts) subscription that contains the SPS VNet to peer from
    cnp_subscription_id = optional(string, "bd2864ed-4f3e-45ed-9c6a-8d179674bab1")
    # The CPP non-live subscription that contains the target VNet to peer to
    cpp_subscription_id = optional(string, "e6b5053b-4c38-4475-a835-a025aeb3d8c7")
    # Map of VNet peerings to create — key is a logical name used as the Terraform resource key
    peerings = optional(map(object({
      source_name = string # Name of the peering link on the CNP/SPS side
      target_name = string # Name of the peering link on the CPP side
      vnet_name   = string # Name of the target VNet in the CPP subscription
      rg_name     = string # Resource group of the target VNet in the CPP subscription
    })), {})
  })
  description = "Configuration for cross-tenant VNet peering providers and peering targets."
  default     = {}
}

# Private Endpoints to CPP Private Link Services in another tenant, connected by PLS alias.
# Key is a logical name used in the endpoint resource names.
variable "cpp_private_link_endpoints" {
  type = map(object({
    pls_alias       = string                                  # Alias of the CPP Private Link Service
    request_message = optional(string, "SPS platform access") # Shown to the PLS owner on the connection request
  }))
  description = "Private Endpoints in the SPS private-endpoints subnet that connect to CPP Private Link Services."
  default     = {}
}

variable "hub_app_gw_private_ip_address" {
  default = []
}

variable "apim_appgw_backend_pool_ips" {
  default = []
}

variable "apim_appgw_backend_pool_fqdns" {
  default = []
}

variable "apim_appgw_exclusions" {
  default = []
}

variable "apim_appgw_min_capacity" {
  default = 2
}

variable "apim_appgw_max_capacity" {
  default = 10
}

variable "additional_routes_apim" {
  description = "A list of additional routes configurations"
  type = list(object({
    name                   = string
    address_prefix         = string
    next_hop_type          = string
    next_hop_in_ip_address = string
  }))
  default = []
}

variable "waf_mode" {
  default = "Detection"
}

variable "expiresAfter" {
  description = "Date when Sandbox resources can be deleted. Format: YYYY-MM-DD"
  default     = "3000-01-01"
}

variable "autoShutdown" {
  default = false
}

variable "ssl_mode" {
  default = "FrontDoor"
}

variable "send_access_logs_to_log_analytics" {
  description = "Whether to send access logs to log analytics workspace"
  type        = bool
  default     = false
}

variable "disable_trusted_service_connectivity" {
  description = "Disable Trusted Service Connectivity for APIM"
  type        = bool
  default     = false
}

variable "publisher_email" {
  description = "The email address of the APIM publisher."
  type        = string
  default     = "DTSPlatformOperations@justice.gov.uk"
}

variable "apim_custom_nsg_rules" {
  description = "A map of custom NSG rules to apply in addition to the default rules to the APIM NSG"
  type = map(object({
    priority                     = number
    direction                    = string
    access                       = string
    protocol                     = string
    source_port_range            = optional(string)
    source_port_ranges           = optional(list(string))
    destination_port_range       = optional(string)
    destination_port_ranges      = optional(list(string))
    source_address_prefix        = optional(string)
    source_address_prefixes      = optional(list(string))
    destination_address_prefix   = optional(string)
    destination_address_prefixes = optional(list(string))
    description                  = optional(string)
  }))
  default = {}
}

variable "gateway_hostname" {
  description = "Configuration for the APIM gateway custom domain and certificate"
  type = object({
    key_vault_id = optional(string)
    cert_name    = optional(string)
  })
  default = {}
}
variable "developer_portal" {
  description = "Configuration for the APIM developer portal custom domain and certificate"
  type = object({
    custom_domain_name = optional(string)
    key_vault_id       = optional(string)
    cert_name          = optional(string)
  })
  default = {}
}

variable "management" {
  description = "Configuration for the APIM management custom domain and certificate"
  type = object({
    custom_domain_name = optional(string)
    key_vault_id       = optional(string)
    cert_name          = optional(string)
  })
  default = {}
}

variable "deploy_extid_rg" {
  description = "Whether to deploy the external identity resource group"
  type        = bool
  default     = false
}

variable "developers_group" {
  description = "The name of the Azure AD group that will be granted access over infra."
  type        = string
  default     = "DTS AMp Developers"
}

variable "debug_vm" {
  description = "Configuration for a temporary Ubuntu VM deployed into the private-endpoints subnet, for troubleshooting cross-tenant/cross-network connectivity. Not deployed by default — set enabled = true per-environment in tfvars. `image` defaults to Ubuntu 26.04 LTS — confirm the offer/sku are still current for the target region (e.g. `az vm image list --publisher Canonical --all --output table`) before relying on the defaults in a new environment."
  type = object({
    enabled = optional(bool, false)
    size    = optional(string, "Standard_D2ds_v5")
    image = optional(object({
      publisher = optional(string, "Canonical")
      offer     = optional(string, "ubuntu-26_04-lts")
      sku       = optional(string, "server")
      version   = optional(string, "latest")
    }), {})
  })
  default = {}
}

variable "apim_gateway_logs_enabled" {
  description = "Send the APIM gateway logs (every request, unsampled) to the environment's Log Analytics workspace, in the ApiManagementGatewayLogs table."
  type        = bool
  default     = false
}

variable "apim_app_insights_sampling_percentage" {
  description = "Percentage of gateway telemetry the APIM Application Insights keeps. Null keeps the module default, which is 1% outside prod."
  type        = number
  default     = null
}

variable "apim_diagnostic_settings" {
  description = "Configuration for the APIM Application Insights diagnostic settings"
  type = object({
    sampling_percentage              = optional(number, 100)
    always_log_errors                = optional(bool, true)
    http_correlation_protocol        = optional(string, "W3C")
    verbosity                        = optional(string, "information")
    frontend_request_body_bytes      = optional(number, 0)
    frontend_response_body_bytes     = optional(number, 0)
    backend_request_body_bytes       = optional(number, 0)
    backend_response_body_bytes      = optional(number, 0)
    frontend_request_headers_to_log  = optional(list(string), [])
    frontend_response_headers_to_log = optional(list(string), [])
    backend_request_headers_to_log   = optional(list(string), [])
    backend_response_headers_to_log  = optional(list(string), [])
  })
  default = {}
}

variable "identity_provider" {
  description = "Configuration for the APIM identity provider"
  type = object({
    app_id_secret_name     = optional(string, "api-marketplace-apim-nonprod-app-id")
    app_secret_secret_name = optional(string, "api-marketplace-apim-nonprod-secret")
  })
  default = {}
}

variable "apim_subscription_managers" {
  description = "Managed identities granted the custom APIM subscription manager role (list/get/create/delete subscription keys) on the APIM instance. Key is a logical name, value is the identity's principal (object) ID."
  type        = map(string)
  default     = {}
}

variable "apim_token_exchange_identity_enabled" {
  description = "Create a user-assigned managed identity and attach it to APIM alongside its system-assigned identity. API policies use it to sign in as an app through a federated credential (token exchange), with no secret."
  type        = bool
  default     = false
}

variable "apim_additional_ca_certificates" {
  description = "Extra CA certificates for APIM to trust, on top of the CPP root and intermediate. Key: a name; certificate_file: a DER (.cer) file in components/apim/certificates. CA certificates are public, so they live in the repo."
  type = map(object({
    certificate_file = string
    store_name       = optional(string, "CertificateAuthority")
  }))
  default = {}
}

variable "token_exchange" {
  description = <<-EOT
    Creates the token-exchange policy fragment, which API policies include to swap a consumer's external
    token for a token from the backend's tenant. APIM signs in as the consumer's backend-access app, using
    the token exchange identity as a federated credential (no secret). Each API passes the tenant, audience
    and its own consumer map. Null: no fragment.
  EOT
  type = object({
    # The backend token is cached until this many seconds before it expires.
    cache_buffer_seconds = optional(number, 300)
  })
  default = null
}

variable "global_policy_enabled" {
  description = "Whether terraform owns the APIM global policy. Off by default: enabling it replaces whatever global policy is live in that environment, for every API on the instance."
  type        = bool
  default     = false
}

variable "gateway_fqdn_first" {
  description = "List <env>.api.hmcts.net first among the gateway hostnames, so the developer portal shows it as each API's request URL. Every hostname stays configured."
  type        = bool
  default     = false
}
