<<<<<<< HEAD
# Cloudflare-ZT-Template



## Getting started

To make it easy for you to get started with GitLab, here's a list of recommended next steps.

Already a pro? Just edit this README.md and make it your own. Want to make it easy? [Use the template at the bottom](#editing-this-readme)!

## Add your files

- [ ] [Create](https://docs.gitlab.com/ee/user/project/repository/web_editor.html#create-a-file) or [upload](https://docs.gitlab.com/ee/user/project/repository/web_editor.html#upload-a-file) files
- [ ] [Add files using the command line](https://docs.gitlab.com/topics/git/add_files/#add-files-to-a-git-repository) or push an existing Git repository with the following command:

```
cd existing_repo
git remote add origin https://gitlab.cfdata.org/jj/cloudflare-zt-template.git
git branch -M main
git push -uf origin main
```

## Integrate with your tools

- [ ] [Set up project integrations](https://gitlab.cfdata.org/jj/cloudflare-zt-template/-/settings/integrations)

## Collaborate with your team

- [ ] [Invite team members and collaborators](https://docs.gitlab.com/ee/user/project/members/)
- [ ] [Create a new merge request](https://docs.gitlab.com/ee/user/project/merge_requests/creating_merge_requests.html)
- [ ] [Automatically close issues from merge requests](https://docs.gitlab.com/ee/user/project/issues/managing_issues.html#closing-issues-automatically)
- [ ] [Enable merge request approvals](https://docs.gitlab.com/ee/user/project/merge_requests/approvals/)
- [ ] [Set auto-merge](https://docs.gitlab.com/user/project/merge_requests/auto_merge/)

## Test and Deploy

Use the built-in continuous integration in GitLab.

- [ ] [Get started with GitLab CI/CD](https://docs.gitlab.com/ee/ci/quick_start/)
- [ ] [Analyze your code for known vulnerabilities with Static Application Security Testing (SAST)](https://docs.gitlab.com/ee/user/application_security/sast/)
- [ ] [Deploy to Kubernetes, Amazon EC2, or Amazon ECS using Auto Deploy](https://docs.gitlab.com/ee/topics/autodevops/requirements.html)
- [ ] [Use pull-based deployments for improved Kubernetes management](https://docs.gitlab.com/ee/user/clusters/agent/)
- [ ] [Set up protected environments](https://docs.gitlab.com/ee/ci/environments/protected_environments.html)

***

# Editing this README

When you're ready to make this README your own, just edit this file and use the handy template below (or feel free to structure it however you want - this is just a starting point!). Thanks to [makeareadme.com](https://www.makeareadme.com/) for this template.

## Suggestions for a good README

Every project is different, so consider which of these sections apply to yours. The sections used in the template are suggestions for most open source projects. Also keep in mind that while a README can be too long and detailed, too long is better than too short. If you think your README is too long, consider utilizing another form of documentation rather than cutting out information.

## Name
Choose a self-explaining name for your project.

## Description
Let people know what your project can do specifically. Provide context and add a link to any reference visitors might be unfamiliar with. A list of Features or a Background subsection can also be added here. If there are alternatives to your project, this is a good place to list differentiating factors.

## Badges
On some READMEs, you may see small images that convey metadata, such as whether or not all the tests are passing for the project. You can use Shields to add some to your README. Many services also have instructions for adding a badge.

## Visuals
Depending on what you are making, it can be a good idea to include screenshots or even a video (you'll frequently see GIFs rather than actual videos). Tools like ttygif can help, but check out Asciinema for a more sophisticated method.

## Installation
Within a particular ecosystem, there may be a common way of installing things, such as using Yarn, NuGet, or Homebrew. However, consider the possibility that whoever is reading your README is a novice and would like more guidance. Listing specific steps helps remove ambiguity and gets people to using your project as quickly as possible. If it only runs in a specific context like a particular programming language version or operating system or has dependencies that have to be installed manually, also add a Requirements subsection.

## Usage
Use examples liberally, and show the expected output if you can. It's helpful to have inline the smallest example of usage that you can demonstrate, while providing links to more sophisticated examples if they are too long to reasonably include in the README.

## Support
Tell people where they can go to for help. It can be any combination of an issue tracker, a chat room, an email address, etc.

## Roadmap
If you have ideas for releases in the future, it is a good idea to list them in the README.

## Contributing
State if you are open to contributions and what your requirements are for accepting them.

For people who want to make changes to your project, it's helpful to have some documentation on how to get started. Perhaps there is a script that they should run or some environment variables that they need to set. Make these steps explicit. These instructions could also be useful to your future self.

You can also document commands to lint the code or run tests. These steps help to ensure high code quality and reduce the likelihood that the changes inadvertently break something. Having instructions for running tests is especially helpful if it requires external setup, such as starting a Selenium server for testing in a browser.

## Authors and acknowledgment
Show your appreciation to those who have contributed to the project.

## License
For open source projects, say how it is licensed.

## Project status
If you have run out of energy or time for your project, put a note at the top of the README saying that development has slowed down or stopped completely. Someone may choose to fork your project or volunteer to step in as a maintainer or owner, allowing your project to keep going. You can also make an explicit request for maintainers.
=======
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