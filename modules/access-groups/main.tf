###############################################################################
# Access Groups
#
# Builder groups:  reusable posture/geo building blocks
# Baseline groups: combined groups used in Access Policies
###############################################################################

terraform {
  required_providers {
    cloudflare = {
      source = "cloudflare/cloudflare"
    }
  }
}

# ── Builder Groups ───────────────────────────────────────────────────────────

# OS minimum version: macOS + Windows
resource "cloudflare_zero_trust_access_group" "builder_os_min_version" {
  account_id = var.account_id
  name       = "[Builder] OS Min Version: MacOS + Windows"
  exclude    = []
  include = [{
    device_posture = {
      integration_uid = var.os_version_windows_id
    }
    }, {
    device_posture = {
      integration_uid = var.os_version_mac_id
    }
  }]
  require = []
}

# Firewall posture: macOS + Windows
resource "cloudflare_zero_trust_access_group" "builder_firewall" {
  account_id = var.account_id
  name       = "[Builder] Firewall Posture: MacOS + Windows"
  exclude    = []
  include = [{
    device_posture = {
      integration_uid = var.firewall_mac_id
    }
    }, {
    device_posture = {
      integration_uid = var.firewall_windows_id
    }
  }]
  require = []
}

# Disk encryption: macOS + Windows + Linux
resource "cloudflare_zero_trust_access_group" "builder_disk_encryption" {
  account_id = var.account_id
  name       = "[Builder] Disk Encryption: MacOS + Windows + Linux"
  exclude    = []
  include = [{
    device_posture = {
      integration_uid = var.disk_encryption_mac_id
    }
    }, {
    device_posture = {
      integration_uid = var.disk_encryption_linux_id
    }
    }, {
    device_posture = {
      integration_uid = var.disk_encryption_windows_id
    }
  }]
  require = []
}

# Geo: local countries
resource "cloudflare_zero_trust_access_group" "builder_local_geo" {
  account_id = var.account_id
  name       = "[Builder] ${length(var.local_country_codes)} Country: ${join(" + ", var.local_country_codes)}"
  exclude    = []
  include = [for code in var.local_country_codes : {
    geo = {
      country_code = code
    }
  }]
  require = []
}

# Geo: overseas countries
resource "cloudflare_zero_trust_access_group" "builder_overseas_geo" {
  account_id = var.account_id
  name       = "[Builder] ${length(var.overseas_country_codes)} Country: ${join(" + ", var.overseas_country_codes)}"
  exclude    = []
  include = [for code in var.overseas_country_codes : {
    geo = {
      country_code = code
    }
  }]
  require = []
}

# Tanium posture check
resource "cloudflare_zero_trust_access_group" "builder_tanium" {
  count = var.tanium_posture_id != "" ? 1 : 0

  account_id = var.account_id
  name       = "[Builder] Tanium posture check"
  exclude    = []
  include = [{
    device_posture = {
      integration_uid = var.tanium_posture_id
    }
  }]
  require = []
}

# ── Baseline Groups ──────────────────────────────────────────────────────────

# Baseline: ALLSTAFF — requires WARP, local geo, firewall, OS version
resource "cloudflare_zero_trust_access_group" "baseline_allstaff" {
  account_id = var.account_id
  name       = "[Baseline] - ALLSTAFF"
  exclude    = []
  include = [{
    okta = {
      identity_provider_id = var.okta_idp_id
      name                 = "ALLSTAFF"
    }
  }]
  require = [{
    device_posture = {
      integration_uid = var.warp_posture_id
    }
    }, {
    group = {
      id = cloudflare_zero_trust_access_group.builder_local_geo.id
    }
    }, {
    group = {
      id = cloudflare_zero_trust_access_group.builder_firewall.id
    }
    }, {
    group = {
      id = cloudflare_zero_trust_access_group.builder_os_min_version.id
    }
  }]
}

# Baseline: OVERSEAS-STAFF — requires WARP, OS version, firewall, overseas geo
resource "cloudflare_zero_trust_access_group" "baseline_overseas" {
  account_id = var.account_id
  name       = "[Baseline] - OVERSEAS-STAFF"
  exclude    = []
  include = [{
    okta = {
      identity_provider_id = var.okta_idp_id
      name                 = "OVERSEAS-STAFF"
    }
  }]
  require = [{
    device_posture = {
      integration_uid = var.warp_posture_id
    }
    }, {
    group = {
      id = cloudflare_zero_trust_access_group.builder_os_min_version.id
    }
    }, {
    group = {
      id = cloudflare_zero_trust_access_group.builder_firewall.id
    }
    }, {
    group = {
      id = cloudflare_zero_trust_access_group.builder_overseas_geo.id
    }
  }]
}

# Baseline: VENDORS — requires local geo, firewall, OS version (no IdP)
resource "cloudflare_zero_trust_access_group" "baseline_vendors" {
  account_id = var.account_id
  name       = "[Baseline] - VENDORS"
  exclude    = []
  include = [{
    group = {
      id = cloudflare_zero_trust_access_group.builder_local_geo.id
    }
    }, {
    group = {
      id = cloudflare_zero_trust_access_group.builder_firewall.id
    }
    }, {
    group = {
      id = cloudflare_zero_trust_access_group.builder_os_min_version.id
    }
  }]
  require = []
}

# Baseline: Special Group — requires allowed IP + allowed device serial
resource "cloudflare_zero_trust_access_group" "baseline_special" {
  account_id = var.account_id
  name       = "[Baseline] - Special Group"
  exclude    = []
  include = [{
    okta = {
      identity_provider_id = var.okta_idp_id
      name                 = "ALLSTAFF"
    }
  }]
  require = [{
    ip_list = {
      id = var.allowed_ip_list_id
    }
    }, {
    device_posture = {
      integration_uid = var.allowed_serial_list_id
    }
  }]
}
