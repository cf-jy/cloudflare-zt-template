output "policy_ids" {
  description = "Map of gateway policy names to their IDs."
  value = {
    remove_doh_from_egress = cloudflare_zero_trust_gateway_policy.remove_doh_from_egress.id
    remove_dex_from_egress = cloudflare_zero_trust_gateway_policy.remove_dex_from_egress.id
    default_egress         = cloudflare_zero_trust_gateway_policy.default_egress.id
  }
}
