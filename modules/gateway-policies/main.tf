###############################################################################
# Gateway Egress Policies
#
# Provisions baseline egress routing policies:
#   - Remove DoH from dedicated egress IPs (now in Tunnel)
#   - Remove DEX test from egress (show correct DEX colo)
#   - Default egress via Cloudflare for all TCP/UDP
###############################################################################

terraform {
  required_providers {
    cloudflare = {
      source = "cloudflare/cloudflare"
    }
  }
}

resource "cloudflare_zero_trust_gateway_policy" "remove_doh_from_egress" {
  account_id    = var.account_id
  action        = "egress"
  description   = "Remove DoH from dedicated egress IPs due to it now being in Tunnel."
  enabled       = true
  filters       = ["egress"]
  name          = "ALL - Remove DoH from Egress- Default"
  precedence    = 49
  traffic       = "net.dst.ip in {162.159.36.1 162.159.46.1 2606:4700:4700::1111 2606:4700:4700::1001}"
  rule_settings = {}
}

resource "cloudflare_zero_trust_gateway_policy" "remove_dex_from_egress" {
  account_id  = var.account_id
  action      = "egress"
  description = "Remove DEX test for colo reported from dedicated egress due to: to show correct DEX colo."
  enabled     = true
  filters     = ["egress"]
  name        = "ALL - Remove DEX from egress - Default"
  precedence  = 75
  traffic     = "net.dst.ip in {162.159.138.65 162.159.137.65 2606:4700:7::a29f:8a41 2606:4700:7::a29f:8941 162.159.197.4 2606:4700:102::4}"
  rule_settings = {
    notification_settings = {
      enabled = false
    }
  }
}

resource "cloudflare_zero_trust_gateway_policy" "default_egress" {
  account_id = var.account_id
  action     = "egress"
  enabled    = true
  filters    = ["egress"]
  name       = "Default Egress via CF"
  precedence = 24000
  traffic    = "net.protocol in {\"tcp\" \"udp\"}"
  rule_settings = {
    notification_settings = {
      enabled = false
    }
  }
}
