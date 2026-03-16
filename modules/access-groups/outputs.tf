output "group_ids" {
  description = "Map of access group names to their IDs."
  value = {
    builder_os_min_version  = cloudflare_zero_trust_access_group.builder_os_min_version.id
    builder_firewall        = cloudflare_zero_trust_access_group.builder_firewall.id
    builder_disk_encryption = cloudflare_zero_trust_access_group.builder_disk_encryption.id
    builder_local_geo       = cloudflare_zero_trust_access_group.builder_local_geo.id
    builder_overseas_geo    = cloudflare_zero_trust_access_group.builder_overseas_geo.id
    baseline_allstaff       = cloudflare_zero_trust_access_group.baseline_allstaff.id
    baseline_overseas       = cloudflare_zero_trust_access_group.baseline_overseas.id
    baseline_vendors        = cloudflare_zero_trust_access_group.baseline_vendors.id
    baseline_special        = cloudflare_zero_trust_access_group.baseline_special.id
  }
}

output "baseline_allstaff_id" {
  value = cloudflare_zero_trust_access_group.baseline_allstaff.id
}

output "baseline_overseas_id" {
  value = cloudflare_zero_trust_access_group.baseline_overseas.id
}

output "baseline_vendors_id" {
  value = cloudflare_zero_trust_access_group.baseline_vendors.id
}
