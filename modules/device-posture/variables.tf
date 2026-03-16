###############################################################################
# Device Posture – Variables
###############################################################################

variable "account_id" {
  description = "Cloudflare Account ID."
  type        = string
}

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
