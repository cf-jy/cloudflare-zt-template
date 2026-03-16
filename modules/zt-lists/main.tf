###############################################################################
# Zero Trust Lists
#
# Creates reusable lists for use in Access Groups and Gateway Policies.
###############################################################################

terraform {
  required_providers {
    cloudflare = {
      source = "cloudflare/cloudflare"
    }
  }
}

resource "cloudflare_zero_trust_list" "allowed_ip" {
  account_id  = var.account_id
  name        = "Allowed IP address"
  description = "Allowed IP address"
  type        = "IP"
}

resource "cloudflare_zero_trust_list" "allowed_serial" {
  account_id  = var.account_id
  name        = "Allowed Device Serial"
  description = "Allowed Device Serial"
  type        = "SERIAL"
}
