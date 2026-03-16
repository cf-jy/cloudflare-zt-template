###############################################################################
# Cloudflare Zero Trust - Terraform Template
#
# Provisions a baseline Zero Trust configuration including:
#   - Zero Trust Lists (IP allowlist, device serial allowlist)
#   - Device Posture Rules (firewall, disk encryption, OS version)
#   - Gateway Egress Policies (DoH bypass, DEX bypass, default egress)
#   - Access Groups (builder groups, baseline groups)
#   - Access Policies (compliance policies per team/role)
#
# Usage:
#   1. Copy terraform.tfvars.example -> terraform.tfvars
#   2. Fill in your account-specific values
#   3. terraform init && terraform plan && terraform apply
###############################################################################

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.18"
    }
  }
}

# --------------------------------------------------------------------------
# Provider – uses a scoped API Token (Bearer token) for authentication.
# Create one at: https://dash.cloudflare.com/profile/api-tokens
# Required permissions: Account > Zero Trust: Edit
# --------------------------------------------------------------------------
provider "cloudflare" {
  api_token = var.cloudflare_api_token
}

# --------------------------------------------------------------------------
# Module: Zero Trust Lists
# --------------------------------------------------------------------------
module "zt_lists" {
  source = "./modules/zt-lists"

  account_id = var.account_id
}

# --------------------------------------------------------------------------
# Module: Device Posture Rules
# --------------------------------------------------------------------------
module "device_posture" {
  source = "./modules/device-posture"

  account_id = var.account_id

  macos_min_version      = var.macos_min_version
  windows_min_version    = var.windows_min_version
  posture_check_schedule = var.posture_check_schedule
}

# --------------------------------------------------------------------------
# Module: Gateway Egress Policies
# --------------------------------------------------------------------------
module "gateway_policies" {
  source = "./modules/gateway-policies"

  account_id = var.account_id
}

# --------------------------------------------------------------------------
# Module: Access Groups
# --------------------------------------------------------------------------
module "access_groups" {
  source = "./modules/access-groups"

  account_id             = var.account_id
  okta_idp_id            = var.okta_idp_id
  tanium_posture_id      = var.tanium_posture_id
  warp_posture_id        = var.warp_posture_id
  allowed_ip_list_id     = module.zt_lists.allowed_ip_list_id
  allowed_serial_list_id = module.zt_lists.allowed_serial_list_id

  local_country_codes    = var.local_country_codes
  overseas_country_codes = var.overseas_country_codes

  # Device posture rule IDs from the device posture module
  os_version_mac_id          = module.device_posture.rule_ids["os_version_mac"]
  os_version_windows_id      = module.device_posture.rule_ids["os_version_windows"]
  firewall_mac_id            = module.device_posture.rule_ids["firewall_mac"]
  firewall_windows_id        = module.device_posture.rule_ids["firewall_windows"]
  disk_encryption_mac_id     = module.device_posture.rule_ids["disk_encryption_mac"]
  disk_encryption_linux_id   = module.device_posture.rule_ids["disk_encryption_linux"]
  disk_encryption_windows_id = module.device_posture.rule_ids["disk_encryption_win"]
}

# --------------------------------------------------------------------------
# Module: Access Policies
# --------------------------------------------------------------------------
module "access_policies" {
  source = "./modules/access-policies"

  account_id  = var.account_id
  okta_idp_id = var.okta_idp_id

  # Access group IDs from the access groups module
  baseline_allstaff_group_id = module.access_groups.baseline_allstaff_id
  baseline_overseas_group_id = module.access_groups.baseline_overseas_id
  baseline_vendors_group_id  = module.access_groups.baseline_vendors_id

  # Team names from IdP (customise per account)
  team_names = var.team_names
}
