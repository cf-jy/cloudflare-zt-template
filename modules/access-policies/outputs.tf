output "policy_ids" {
  description = "Map of access policy team names to their IDs."
  value       = { for k, v in cloudflare_zero_trust_access_policy.compliance : k => v.id }
}
