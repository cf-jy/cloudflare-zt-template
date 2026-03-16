
# Cloudflare Zero Trust - Terraform Template

Terraform template for deploying a baseline Cloudflare Zero Trust configuration.

## What's Included

### Zero Trust Lists (2)
| List | Type | Purpose |
|---|---|---|
| Allowed IP address | IP | IP allowlist for special access group |
| Allowed Device Serial | SERIAL | Device serial allowlist for special access group |

### Device Posture Rules (9)
| Rule | Type | Platform |
|---|---|---|
| Gateway | gateway | All |
| Warp | warp | All |
| Firewall (Mac) | firewall | macOS |
| Firewall (Windows) | firewall | Windows |
| MacOS Encryption | disk_encryption | macOS |
| Linux Encryption | disk_encryption | Linux |
| Windows Encryption | disk_encryption | Windows |
| MacOS Version | os_version | macOS |
| Windows Version | os_version | Windows |

### Gateway Egress Policies (3)
| Policy | Action | Purpose |
|---|---|---|
| Remove DoH from Egress | egress | Exclude DoH IPs from dedicated egress (now in Tunnel) |
| Remove DEX from Egress | egress | Exclude DEX test IPs to show correct colo |
| Default Egress via CF | egress | Default egress for all TCP/UDP traffic |

### Access Groups (10)
| Group | Type | Purpose |
|---|---|---|
| [Builder] OS Min Version | Builder | macOS + Windows OS version posture |
| [Builder] Firewall Posture | Builder | macOS + Windows firewall posture |
| [Builder] Disk Encryption | Builder | macOS + Windows + Linux encryption |
| [Builder] Local Country | Builder | Geo-fence for local offices |
| [Builder] Overseas Country | Builder | Geo-fence for overseas offices |
| [Builder] Tanium | Builder | Tanium endpoint posture check |
| [Baseline] ALLSTAFF | Baseline | WARP + local geo + firewall + OS version |
| [Baseline] OVERSEAS-STAFF | Baseline | WARP + overseas geo + firewall + OS version |
| [Baseline] VENDORS | Baseline | Local geo + firewall + OS version (no IdP) |
| [Baseline] Special Group | Baseline | Allowed IP + allowed device serial |

### Access Policies (6 by default)
| Policy | Decision | IdP Group |
|---|---|---|
| Compliance Policy - VENDORS | allow | VENDORS |
| Compliance Policy - OVERSEAS-STAFF | allow | OVERSEAS-STAFF |
| Compliance Policy - CLOUD TEAM | allow | CLOUD TEAM |
| Compliance Policy - FINANCE TEAM | allow | FINANCE TEAM |
| Compliance Policy - NETWORK TEAM | allow | NETWORK TEAM |
| Compliance Policy - HR TEAM | allow | HR TEAM |

## Architecture

```
cloudflare-zt-template/
├── main.tf                              # Provider + module calls
├── variables.tf                         # Root variables
├── outputs.tf                           # Exported resource IDs
├── terraform.tfvars.example             # Placeholder config
├── .gitignore
│
└── modules/
    ├── zt-lists/                        # IP + serial allowlists
    ├── device-posture/                  # 9 posture rules
    ├── gateway-policies/                # 3 egress policies
    ├── access-groups/                   # 10 builder + baseline groups
    └── access-policies/                 # Compliance policies per team
```

## Quick Start

```bash
cp terraform.tfvars.example terraform.tfvars
# Fill in: cloudflare_api_token, account_id, okta_idp_id, warp_posture_id
terraform init
terraform plan
terraform apply
```

## Variables

### Required

| Variable | Description |
|---|---|
| `cloudflare_api_token` | API Token (Bearer). Create at https://dash.cloudflare.com/profile/api-tokens |
| `account_id` | Cloudflare Account ID (32-char hex) |
| `okta_idp_id` | UUID of Okta IdP. Find at: Zero Trust > Settings > Authentication |
| `warp_posture_id` | UUID of WARP posture check. Find at: Zero Trust > Devices > Device Posture |

### Optional

| Variable | Default | Description |
|---|---|---|
| `tanium_posture_id` | `""` | Tanium posture integration UUID (skipped if empty) |
| `macos_min_version` | `15.7.0` | Minimum macOS version |
| `windows_min_version` | `10.0.0` | Minimum Windows version |
| `posture_check_schedule` | `5m` | Posture re-check interval |
| `local_country_codes` | `["SG", "MY"]` | Local office country codes |
| `overseas_country_codes` | `["IN", "ID", "VN"]` | Overseas office country codes |
| `team_names` | `["VENDORS", "OVERSEAS-STAFF", ...]` | IdP groups that get compliance policies |

## Customisation

### Change team names
Edit `team_names` in your `.tfvars` to match your IdP group names:
```hcl
team_names = ["VENDORS", "OVERSEAS-STAFF", "ENGINEERING", "SALES"]
```

### Change geo restrictions
```hcl
local_country_codes    = ["US", "CA"]
overseas_country_codes = ["GB", "DE", "FR"]
```