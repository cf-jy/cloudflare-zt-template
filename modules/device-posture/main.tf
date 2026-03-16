###############################################################################
# Device Posture Rules Module
#
# Provisions baseline device posture checks for:
#   - WARP client connectivity (Gateway, Warp)
#   - Firewall enabled (macOS, Windows)
#   - Disk encryption (macOS, Windows, Linux)
#   - Minimum OS version (macOS, Windows)
###############################################################################

terraform {
  required_providers {
    cloudflare = {
      source = "cloudflare/cloudflare"
    }
  }
}

# ── WARP Connectivity Checks ────────────────────────────────────────────────

resource "cloudflare_zero_trust_device_posture_rule" "gateway_check" {
  account_id = var.account_id
  name       = "Gateway"
  type       = "gateway"
}

resource "cloudflare_zero_trust_device_posture_rule" "warp_check" {
  account_id = var.account_id
  name       = "Warp"
  type       = "warp"
}

# ── Firewall Checks ─────────────────────────────────────────────────────────

resource "cloudflare_zero_trust_device_posture_rule" "firewall_mac" {
  account_id = var.account_id
  name       = "Firewall (Mac)"
  schedule   = var.posture_check_schedule
  type       = "firewall"
  input = {
    enabled = true
  }
  match = [{
    platform = "mac"
  }]
}

resource "cloudflare_zero_trust_device_posture_rule" "firewall_windows" {
  account_id = var.account_id
  name       = "Firewall (Windows)"
  schedule   = var.posture_check_schedule
  type       = "firewall"
  input = {
    enabled = true
  }
  match = [{
    platform = "windows"
  }]
}

# ── Disk Encryption Checks ──────────────────────────────────────────────────

resource "cloudflare_zero_trust_device_posture_rule" "disk_encryption_mac" {
  account_id = var.account_id
  name       = "MacOS Encryption"
  schedule   = var.posture_check_schedule
  type       = "disk_encryption"
  input = {
    checkDisks = [""]
    requireAll = true
  }
  match = [{
    platform = "mac"
  }]
}

resource "cloudflare_zero_trust_device_posture_rule" "disk_encryption_linux" {
  account_id = var.account_id
  name       = "Linux Encryption"
  schedule   = var.posture_check_schedule
  type       = "disk_encryption"
  input = {
    checkDisks = [""]
    requireAll = true
  }
  match = [{
    platform = "linux"
  }]
}

resource "cloudflare_zero_trust_device_posture_rule" "disk_encryption_windows" {
  account_id = var.account_id
  name       = "Windows Encryption"
  schedule   = var.posture_check_schedule
  type       = "disk_encryption"
  input = {
    checkDisks = [""]
    requireAll = true
  }
  match = [{
    platform = "windows"
  }]
}

# ── OS Version Checks ───────────────────────────────────────────────────────

resource "cloudflare_zero_trust_device_posture_rule" "os_version_mac" {
  account_id = var.account_id
  name       = "MacOS Sequoia - Min Constraint ${var.macos_min_version}"
  schedule   = var.posture_check_schedule
  type       = "os_version"
  input = {
    operator = ">="
    version  = var.macos_min_version
  }
  match = [{
    platform = "mac"
  }]
}

resource "cloudflare_zero_trust_device_posture_rule" "os_version_windows" {
  account_id = var.account_id
  name       = "Windows - Min Constraint ${var.windows_min_version}"
  schedule   = var.posture_check_schedule
  type       = "os_version"
  input = {
    operator = ">"
    version  = var.windows_min_version
  }
  match = [{
    platform = "windows"
  }]
}
