# IT Admin Automation Toolkit

![PowerShell Validation](https://github.com/ayanbasu2020-dev/IT-Admin-Automation-Toolkit/actions/workflows/powershell-validation.yml/badge.svg)

An open-source PowerShell automation toolkit for IT administrators, system engineers, and infrastructure professionals.

## Overview

The toolkit aims to simplify repetitive IT administration tasks, improve operational efficiency, and provide accessible automation resources for infrastructure teams.

## Available Scripts

| Script | Description |
|---|---|
| System-Health.ps1 | Windows system health reporting |
| Network-Diagnostics.ps1 | Network connectivity troubleshooting |
| AD-User-Report.ps1 | Active Directory user reporting |
| Password-Expiry.ps1 | Upcoming password expiration reporting |
| Account-Lockout.ps1 | Locked account diagnostics |
| Disk-Space.ps1 | Disk space monitoring |
| Inactive-Users.ps1 | Potentially inactive AD account reporting |
| DNS-Check.ps1 | DNS resolution and configuration diagnostics |

## Requirements

- Windows PowerShell 5.1 or compatible PowerShell 7
- Windows operating system
- Active Directory PowerShell module for AD scripts
- Appropriate authorised access for directory queries

## Getting Started

Clone the repository:

    git clone https://github.com/ayanbasu2020-dev/IT-Admin-Automation-Toolkit.git

Navigate to the scripts directory:

    cd IT-Admin-Automation-Toolkit/scripts

Run a system health check:

    .\System-Health.ps1

Run network diagnostics:

    .\Network-Diagnostics.ps1 -Target example.com

Generate a password expiry report:

    .\Password-Expiry.ps1 -Days 14

## Automated Validation

GitHub Actions automatically validates PowerShell syntax
when changes are pushed to the main branch or submitted
through pull requests.

Syntax validation does not replace functional testing.

## Security and Privacy

- Use scripts only in authorised environments.
- Review scripts before production use.
- Never publish generated reports containing sensitive data.
- Test scripts in a non-production environment.

## Roadmap

- Functional testing with Pester
- Microsoft Entra ID integration
- Microsoft Graph API integration
- Microsoft 365 reporting
- Improved error handling and logging
- Additional documentation and examples

## Project Status

Early-stage open-source development.

Eight initial scripts are available, and automated
syntax validation has passed. Functional testing
and community adoption are pending.

## Contributions

Bug reports, feature requests, documentation improvements,
and pull requests are welcome.

## License

MIT License.
