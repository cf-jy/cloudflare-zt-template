###############################################################################
# Root Variables
###############################################################################

# ── Authentication ───────────────────────────────────────────────────────────

variable "cloudflare_api_token" {
  description = "Cloudflare API Token (Bearer token). Create at https://dash.cloudflare.com/profile/api-tokens"
  type        = string
  sensitive   = true
}

# ── Account ──────────────────────────────────────────────────────────────────

variable "account_id" {
  description = "Cloudflare Account ID (32-character hex string)."
  type        = string

  validation {
    condition     = can(regex("^[0-9a-f]{32}$", var.account_id))
    error_message = "account_id must be a 32-character hex string."
  }
}

# ── Identity Provider ────────────────────────────────────────────────────────

variable "okta_idp_id" {
  description = "UUID of the Okta Identity Provider configured in Zero Trust. Find at: Zero Trust > Settings > Authentication > Login methods."
  type        = string
}

# ── Device Posture Integration UUIDs ─────────────────────────────────────────

variable "tanium_posture_id" {
  description = "UUID of the Tanium device posture integration. Find at: Zero Trust > Devices > Device Posture."
  type        = string
  default     = ""
}

variable "warp_posture_id" {
  description = "UUID of the WARP client posture check used in Access Group require rules. Find at: Zero Trust > Devices > Device Posture."
  type        = string
  default     = ""
}

# ── Device Posture Settings ──────────────────────────────────────────────────

variable "macos_min_version" {
  description = "Minimum macOS version constraint."
  type        = string
  default     = "15.7.0"
}

variable "windows_min_version" {
  description = "Minimum Windows version constraint."
  type        = string
  default     = "10.0.0"
}

variable "posture_check_schedule" {
  description = "Re-evaluation interval for posture checks (e.g. 5m, 1h)."
  type        = string
  default     = "5m"
}

# ── Geo Restrictions ─────────────────────────────────────────────────────────

variable "local_country_codes" {
  description = "ISO country codes for the local/primary geo-fence (used in Builder geo access group)."
  type        = list(string)
  default     = ["SG", "MY"]
}

variable "overseas_country_codes" {
  description = "ISO country codes for overseas offices (used in Builder overseas geo access group)."
  type        = list(string)
  default     = ["IN", "ID", "VN"]
}

# ── Access Policy – Team Names ───────────────────────────────────────────────

variable "team_names" {
  description = "List of IdP group names that get individual compliance access policies. Each entry creates one access policy."
  type        = list(string)
  default     = ["VENDORS", "OVERSEAS-STAFF", "CLOUD TEAM", "FINANCE TEAM", "NETWORK TEAM", "HR TEAM"]
}
