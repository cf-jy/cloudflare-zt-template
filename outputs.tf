###############################################################################
# Root Outputs
###############################################################################

output "zt_list_ids" {
  description = "Map of Zero Trust list names to their IDs."
  value       = module.zt_lists.list_ids
}

output "device_posture_rule_ids" {
  description = "Map of device posture rule names to their IDs."
  value       = module.device_posture.rule_ids
}

output "gateway_policy_ids" {
  description = "Map of gateway policy names to their IDs."
  value       = module.gateway_policies.policy_ids
}

output "access_group_ids" {
  description = "Map of access group names to their IDs."
  value       = module.access_groups.group_ids
}

output "access_policy_ids" {
  description = "Map of access policy names to their IDs."
  value       = module.access_policies.policy_ids
}
