###############################################################################
# Access Policies
#
# Creates compliance access policies per team/role.
# The first entry (VENDORS) uses the baseline_vendors group.
# The second entry (OVERSEAS-STAFF) uses the baseline_overseas group.
# All remaining entries use the baseline_allstaff group.
###############################################################################

terraform {
  required_providers {
    cloudflare = {
      source = "cloudflare/cloudflare"
    }
  }
}

locals {
  # Map each team name to its required baseline group.
  # Convention:
  #   - "VENDORS"        -> baseline_vendors
  #   - "OVERSEAS-STAFF"  -> baseline_overseas
  #   - everything else   -> baseline_allstaff (standard staff teams)
  team_group_map = { for name in var.team_names : name => (
    name == "VENDORS" ? var.baseline_vendors_group_id :
    name == "OVERSEAS-STAFF" ? var.baseline_overseas_group_id :
    var.baseline_allstaff_group_id
  ) }
}

resource "cloudflare_zero_trust_access_policy" "compliance" {
  for_each = local.team_group_map

  account_id       = var.account_id
  decision         = "allow"
  name             = "Compliance Policy - ${each.key}"
  session_duration = "24h"
  exclude          = []
  include = [{
    okta = {
      identity_provider_id = var.okta_idp_id
      name                 = each.key
    }
  }]
  require = [{
    group = {
      id = each.value
    }
  }]
}
