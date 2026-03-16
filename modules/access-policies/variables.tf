variable "account_id" {
  description = "Cloudflare Account ID."
  type        = string
}

variable "okta_idp_id" {
  description = "UUID of the Okta Identity Provider."
  type        = string
}

variable "baseline_allstaff_group_id" {
  description = "ID of the [Baseline] - ALLSTAFF access group."
  type        = string
}

variable "baseline_overseas_group_id" {
  description = "ID of the [Baseline] - OVERSEAS-STAFF access group."
  type        = string
}

variable "baseline_vendors_group_id" {
  description = "ID of the [Baseline] - VENDORS access group."
  type        = string
}

variable "team_names" {
  description = "List of IdP group names that get compliance access policies."
  type        = list(string)
}
