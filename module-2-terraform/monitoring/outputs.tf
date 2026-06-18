output "resource_group_name" {
  description = "Monitoring resource group name"
  value       = azurerm_resource_group.main.name
}

output "log_analytics_workspace_id" {
  description = "Log Analytics workspace ID"
  value       = azurerm_log_analytics_workspace.main.id
}

output "log_analytics_workspace_workspace_id" {
  description = "Log Analytics workspace workspace ID"
  value       = azurerm_log_analytics_workspace.main.workspace_id
}

output "application_insights_id" {
  description = "Application Insights resource ID"
  value       = azurerm_application_insights.main.id
}

output "application_insights_instrumentation_key" {
  description = "Application Insights instrumentation key"
  value       = azurerm_application_insights.main.instrumentation_key
}

output "application_insights_app_id" {
  description = "Application Insights app ID"
  value       = azurerm_application_insights.main.app_id
}

output "action_group_id" {
  description = "Monitor action group ID"
  value       = azurerm_monitor_action_group.main.id
}

output "activity_log_alert_id" {
  description = "Activity log alert resource ID"
  value       = azurerm_monitor_activity_log_alert.resource_deletion.id
}

output "metric_alert_id" {
  description = "Metric alert resource ID"
  value       = azurerm_monitor_metric_alert.app_insights_failure_rate.id
}

output "budget_id" {
  description = "Cost budget resource ID"
  value       = azurerm_consumption_budget_subscription.main.id
}

output "diagnostic_setting_names" {
  description = "Names of diagnostic settings created"
  value       = keys(azurerm_monitor_diagnostic_setting.settings)
}
