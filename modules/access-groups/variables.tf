variable "account_id" {
  description = "Cloudflare Account ID."
  type        = string
}

variable "okta_idp_id" {
  description = "UUID of the Okta Identity Provider."
  type        = string
}

variable "tanium_posture_id" {
  description = "UUID of the Tanium device posture integration."
  type        = string
  default     = ""
}

variable "warp_posture_id" {
  description = "UUID of the WARP client posture check."
  type        = string
}

variable "allowed_ip_list_id" {
  description = "ID of the Allowed IP address ZT list."
  type        = string
}

variable "allowed_serial_list_id" {
  description = "ID of the Allowed Device Serial ZT list."
  type        = string
}

# Device posture rule IDs (from device-posture module outputs)

variable "os_version_mac_id" {
  description = "ID of the macOS OS version posture rule."
  type        = string
}

variable "os_version_windows_id" {
  description = "ID of the Windows OS version posture rule."
  type        = string
}

variable "firewall_mac_id" {
  description = "ID of the macOS firewall posture rule."
  type        = string
}

variable "firewall_windows_id" {
  description = "ID of the Windows firewall posture rule."
  type        = string
}

variable "disk_encryption_mac_id" {
  description = "ID of the macOS disk encryption posture rule."
  type        = string
}

variable "disk_encryption_linux_id" {
  description = "ID of the Linux disk encryption posture rule."
  type        = string
}

variable "disk_encryption_windows_id" {
  description = "ID of the Windows disk encryption posture rule."
  type        = string
}

# Geo

variable "local_country_codes" {
  description = "ISO country codes for local geo-fence."
  type        = list(string)
}

variable "overseas_country_codes" {
  description = "ISO country codes for overseas offices."
  type        = list(string)
}
