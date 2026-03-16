###############################################################################
# Device Posture – Outputs
###############################################################################

output "rule_ids" {
  description = "Map of device posture rule names to their resource IDs."
  value = {
    gateway_check         = cloudflare_zero_trust_device_posture_rule.gateway_check.id
    warp_check            = cloudflare_zero_trust_device_posture_rule.warp_check.id
    firewall_mac          = cloudflare_zero_trust_device_posture_rule.firewall_mac.id
    firewall_windows      = cloudflare_zero_trust_device_posture_rule.firewall_windows.id
    disk_encryption_mac   = cloudflare_zero_trust_device_posture_rule.disk_encryption_mac.id
    disk_encryption_linux = cloudflare_zero_trust_device_posture_rule.disk_encryption_linux.id
    disk_encryption_win   = cloudflare_zero_trust_device_posture_rule.disk_encryption_windows.id
    os_version_mac        = cloudflare_zero_trust_device_posture_rule.os_version_mac.id
    os_version_windows    = cloudflare_zero_trust_device_posture_rule.os_version_windows.id
  }
}
