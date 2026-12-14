module "logworkspace" {
  source      = "git::https://github.com/hmcts/terraform-module-log-analytics-workspace-id.git?ref=master"
  environment = var.env
}

# Every gateway request, unsampled, in ApiManagementGatewayLogs. Bodies are not part of GatewayLogs.
resource "azurerm_monitor_diagnostic_setting" "apim_gateway_logs" {
  count                          = var.apim_gateway_logs_enabled ? 1 : 0
  name                           = "sps-api-mgmt-${var.subscription}-gateway-logs"
  target_resource_id             = module.api-mgmt.id
  log_analytics_workspace_id     = module.logworkspace.workspace_id
  log_analytics_destination_type = "Dedicated"

  enabled_log {
    category = "GatewayLogs"
  }
}
