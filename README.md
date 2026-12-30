<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Data Center SDK: Power, reinstall, rescue and IPs of dedicated servers and colocation from 11 languages"></p>

# HiTechCloud Data Center SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for dedicated servers, bare metal and colocation in the HiTechCloud User API. For operators who look after physical machines and want the same actions in scripts. You need a my.hitechcloud.vn account with a personal access token; OTE simulates writes for practice.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-datacenter-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-datacenter-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="What the API exposes for hardware: Remote power; Reinstall; Rescue and diagnostics; Addresses and VLANs; One API in 11 languages; OTE sandbox"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Find the service → Start rescue → Repair → Boot normally"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://api.hitechcloud.vn/api` |
| Authentication | Bearer token: personal access token `hbuat_…`, or a JWT |
| Portal (keys, settings) | <https://my.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/user-api> |
| Products | [/bare-metal-gpu](https://hitechcloud.vn/bare-metal-gpu), [/colocation](https://hitechcloud.vn/colocation), [/dedicated-server-singapore](https://hitechcloud.vn/dedicated-server-singapore), [/dedicated-server-tai-viet-nam](https://hitechcloud.vn/dedicated-server-tai-viet-nam), [/dedicated-server-vx1](https://hitechcloud.vn/dedicated-server-vx1), [/may-chu-thanh-ly](https://hitechcloud.vn/may-chu-thanh-ly), [/mua-may-chu](https://hitechcloud.vn/mua-may-chu), [/thue-may-chu-vat-ly-hitechcloud](https://hitechcloud.vn/thue-may-chu-vat-ly-hitechcloud) |
| Laravel package | [hitechcloudvn/hitechcloud-datacenter-laravel](https://github.com/hitechcloudvn/hitechcloud-datacenter-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk/releases/download/v0.3.0/hitechcloud-datacenter-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-datacenter @ git+https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-datacenter-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/datacenter-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/datacenter-sdk)) |
| Java 17+ | download `hitechcloud-datacenter-0.3.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-datacenter:0.3.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Datacenter.0.3.0.nupkg` from the release (`dotnet add package HiTechCloud.Datacenter` once published) |
| Ruby 3.1+ | `gem "hitechcloud-datacenter", git: "https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-datacenter` ([crates.io](https://crates.io/crates/hitechcloud-datacenter)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-datacenter-kotlin:0.3.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk.git", from: "0.3.0")`, product `HiTechCloudDatacenter` |
| Dart 3.3+ / Flutter | `hitechcloud_datacenter: {git: {url: https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_datacenter` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Datacenter } from "hitechcloud-datacenter";

const client = new Datacenter({ apiKey: process.env.HITECHCLOUD_TOKEN });
const result = await client.services.service();
```

**Python**

```python
from hitechcloud_datacenter import Datacenter

client = Datacenter()  # reads HITECHCLOUD_* from the environment
result = client.services.service()
```

**Go**

```go
client, err := datacenter.NewClient(datacenter.Options{}) // reads HITECHCLOUD_*
result, err := client.Services.Service(ctx)
```

**Kotlin**

```kotlin
val client = Datacenter() // reads HITECHCLOUD_*
val result = client.services.service() // suspend
```

**Swift**

```swift
let client = try Datacenter() // reads HITECHCLOUD_*
let result = try await client.services.service()
```

**Dart / Flutter**

```dart
final client = Datacenter(); // reads HITECHCLOUD_*
final result = await client.services.service();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_API_URL` | Base URL or preset name (default `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset used when no base URL is set: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: personal access token `hbuat_…`, or a JWT |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Create a personal access token at my.hitechcloud.vn (API & MCP). To sign in with email, password and 2FA, with automatic refresh, use the [User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk).

## OTE sandbox

`ote` (https://ote.hitechcloud.vn/api) is the Operational Test Environment of the User API. Sign in with your own my.hitechcloud.vn credentials or token: read endpoints return your real data, read-only; every write (orders, payments, renewals, cancellations, DNS and infrastructure actions) is simulated in a private sandbox with ids 700000000–799999999 and never touches your real account. Reset the sandbox with `POST /ote/reset` and inspect it with `GET /ote/state` (that is `https://ote.hitechcloud.vn/api/ote/reset` and `/ote/state`); responses carry `X-HiTechCloud-Environment: ote`. Reference: <https://ote.hitechcloud.vn/docs>.

Select it with `HITECHCLOUD_ENV=ote` (or `HITECHCLOUD_API_URL=ote`), or in code:

| Language | Option |
|---|---|
| TypeScript | `new Datacenter({ baseUrl: "ote" })` |
| Python | `Datacenter(base_url="ote")` |
| Go | `datacenter.NewClient(datacenter.Options{BaseURL: "ote"})` |
| PHP | `new DatacenterClient(['baseUrl' => 'ote'])` |
| Java | `ClientOptions.builder().baseUrl("ote").build()` |
| C# | `new DatacenterClient(new ClientOptions { BaseUrl = "ote" })` |
| Ruby | `HiTechCloudDatacenter::Client.new(base_url: "ote")` |
| Rust | `Options { base_url: Some("ote".into()), ..Default::default() }` |
| Kotlin | `Datacenter(ClientOptions(baseUrl = "ote"))` |
| Swift | `Datacenter(options: ClientOptions(baseURL: "ote"))` |
| Dart | `Datacenter(ClientOptions(baseUrl: 'ote'))` |

## Products

Filter your services by product with `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) or `servicesByProduct(key)` (Kotlin, Swift, Dart); the helpers call `GET /service` and keep the services whose `category_url` belongs to the product.

| Key | Product | Portal categories |
|---|---|---|
| `colocation` | [Colocation](https://hitechcloud.vn/colocation) | `colocation-viet-nam`, `vcolo`, `130-colocation-hcm-01`, `vhpc-colocation`, `colocation` |
| `dedicated-server-vn` | [Dedicated Server VN](https://hitechcloud.vn/dedicated-server-tai-viet-nam) | `dedicated-server-t-i-vi-t-nam` |
| `dedicated-server-vx1` | [Dedicated Server VX1](https://hitechcloud.vn/dedicated-server-vx1) | `dedicated-server-vx1-` |
| `dedicated-server-singapore` | [Dedicated Server Singapore](https://hitechcloud.vn/dedicated-server-singapore) | `dedicated-server-t-i-singapore` |
| `dedicated-server-usa` | [Dedicated Server USA](https://hitechcloud.vn/dedicated-server-tai-viet-nam) | `dedicated-server-t---i-m----usa` |
| `bare-metal-gpu` | [Bare Metal GPU](https://hitechcloud.vn/bare-metal-gpu) | `bare-metal-gpu`, `dedicated-gpu` |
| `physical-server-rental` | [Thuê Máy Chủ Vật Lý](https://hitechcloud.vn/thue-may-chu-vat-ly-hitechcloud) | `thue-may-chu-vat-ly-vn` |
| `server-clearance` | [Máy Chủ Thanh Lý](https://hitechcloud.vn/may-chu-thanh-ly) | `may-chu-thanh-ly` |
| `server-purchase` | [Mua Máy chủ](https://hitechcloud.vn/mua-may-chu) | `mua-may-chu` |

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/cycle` | List Billing Cycle |
| `services` | POST | `/service/{id}/cycle` | Change Billing Cycle |
| `inventoryManagerProvisioning` | GET | `/service/{id}/invmgr/builds` | Service Builds |
| `bareMetalColocation` | GET | `/service/{id}/reinstall/templates` | List OS templates and recipes |
| `bareMetalColocation` | POST | `/service/{id}/diag/cancel` | Cancel Diagnostics |
| `bareMetalColocation` | GET | `/service/{id}/diag/templates` | List Diagnostics templates |
| `bareMetalColocation` | GET | `/service/{id}/diag` | Diagnostics Status |
| `bareMetalColocation` | POST | `/service/{id}/diag` | Run Diagnostics |
| `bareMetalColocation` | GET | `/service/{id}/rescue/templates` | List Rescue templates |
| `bareMetalColocation` | GET | `/service/{id}/rescue` | Rescue Status |
| `bareMetalColocation` | POST | `/service/{id}/rescue` | Rescue |
| `bareMetalColocation` | POST | `/service/{id}/rescue/cancel` | Cancel Rescue |
| `bareMetalColocation` | GET | `/service/{id}/info` | Server Info |
| `bareMetalColocation` | POST | `/service/{id}/hostname` | Update Hostname |
| `bareMetalColocation` | GET | `/service/{id}/ips` | List IPs |
| `bareMetalColocation` | POST | `/service/{id}/ips` | Add IP |
| `bareMetalColocation` | GET | `/service/{id}/vlans` | List VLANs |
| `bareMetalColocation` | GET | `/service/{id}/ips/{ip}` | IP Details |
| `bareMetalColocation` | POST | `/service/{id}/ips/{ip}` | Edit IP |
| `bareMetalColocation` | DELETE | `/service/{id}/ips/{ip}` | Delete IP |
| `bareMetalColocation` | POST | `/service/{id}/reboot` | Reboot |
| `bareMetalColocation` | POST | `/service/{id}/poweroff` | Power OFF |
| `bareMetalColocation` | POST | `/service/{id}/poweron` | Power ON |
| `bareMetalColocation` | GET | `/serverstock` | List Servers In-stock |
| `collocationServices` | GET | `/service/{id}/pdu` | PDU ports |
| `collocationServices` | GET | `/service/{id}/pdu/{port}` | PDU Port state |
| `collocationServices` | POST | `/service/{id}/pdu/{port}` | Set PDU port status |
| `easyDcim` | GET | `/service/{id}/easydcim/info` | Service Info |
| `easyDcimcolocation` | GET | `/service/{id}/easydcimcolo/info` | Service Info |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error": ["<code>"]}`.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
