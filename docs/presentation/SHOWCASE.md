<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Data Center SDK"></p>

# HiTechCloud Data Center SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Power, reinstall, rescue and IPs of dedicated servers and colocation from 11 languages.

Download: [PowerPoint](hitechcloud-datacenter-sdk-en.pptx) · [PDF](hitechcloud-datacenter-sdk-en.pdf)

## Physical machines, scripted

| Before | With this project |
| --- | --- |
| A hung server at night means a phone call or a ticket | poweroff, poweron and reboot are one method call |
| IP and VLAN lists are copied into a spreadsheet | Your inventory reads them from the API |
| Each language in the company needs its own client code | One manifest generates 11 clients with the same groups and behaviour |
| Timeouts and rate limits are handled differently in every script | 30 s timeout, up to 3 retries and typed errors in every language |

## What the API exposes for hardware

<img src="images/features-en.png" alt="Remote power; Reinstall; Rescue and diagnostics; Addresses and VLANs; One API in 11 languages; OTE sandbox">

## Bringing back a server that does not boot

<img src="images/flow-en.png" alt="Find the service → Start rescue → Repair → Boot normally">

## What the repository contains

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 36 endpoints |
| Endpoint groups: 6 | services, inventoryManagerProvisioning, bareMetalColocation, collocationServices, easyDcim, easyDcimcolocation |
| hitechcloud-datacenter-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## First call in a few minutes

1. Create a personal access token at my.hitechcloud.vn (API & MCP)
2. Install the package for your language, see the Install table
3. Set HITECHCLOUD_TOKEN and HITECHCLOUD_ENV=ote
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/datacenter-sdk
cargo add hitechcloud-datacenter

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-datacenter-sdk
pip install "git+https://$REPO@v0.3.0#subdirectory=python"
go get $REPO/go@v0.3.0

export HITECHCLOUD_TOKEN=hbuat_...
export HITECHCLOUD_ENV=ote   # sandbox, remove for production
```

## Before you go live

- **A reinstall erases the disks.** Take a backup first and test the call on OTE
- **Depends on the hardware.** Rescue, diagnostics and PDU control exist only on services that support them
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-datacenter-sdk-en.pdf)
