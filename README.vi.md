> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud Data Center

[![CI](https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Quản lý máy chủ vật lý (dedicated, bare metal) và colocation qua User API: lọc dịch vụ theo sản phẩm, thông tin máy chủ, nguồn, IPMI/console, băng thông, bản dựng.

Bộ SDK chính thức cho **HiTechCloud Data Center** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 36 endpoint trong 6 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | `Authorization: Bearer hbuat_... personal access token or JWT` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/bare-metal-gpu](https://hitechcloud.vn/bare-metal-gpu), [/colocation](https://hitechcloud.vn/colocation), [/dedicated-server-singapore](https://hitechcloud.vn/dedicated-server-singapore), [/dedicated-server-tai-viet-nam](https://hitechcloud.vn/dedicated-server-tai-viet-nam), [/dedicated-server-vx1](https://hitechcloud.vn/dedicated-server-vx1), [/may-chu-thanh-ly](https://hitechcloud.vn/may-chu-thanh-ly), [/mua-may-chu](https://hitechcloud.vn/mua-may-chu), [/thue-may-chu-vat-ly-hitechcloud](https://hitechcloud.vn/thue-may-chu-vat-ly-hitechcloud) |
| Package Laravel | [hitechcloudvn/hitechcloud-datacenter-laravel](https://github.com/hitechcloudvn/hitechcloud-datacenter-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Khoá API (hbuat_... personal access token or JWT) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

## Sandbox OTE

`ote` (https://ote.hitechcloud.vn/api) là môi trường thử nghiệm (Operational Test Environment) của User API. Đăng nhập bằng tài khoản hoặc token my.hitechcloud.vn của chính bạn: các endpoint đọc trả dữ liệu thật, chỉ đọc; mọi thao tác ghi (đặt hàng, thanh toán, gia hạn, huỷ, DNS, hạ tầng) được mô phỏng trong sandbox riêng với id 700000000–799999999 và không bao giờ chạm vào tài khoản thật. Đặt lại sandbox bằng `POST /ote/reset`, xem trạng thái bằng `GET /ote/state` (tức `https://ote.hitechcloud.vn/api/ote/reset` và `/ote/state`); phản hồi có header `X-HiTechCloud-Environment: ote`. Tài liệu: <https://ote.hitechcloud.vn/docs>.

Chọn bằng `HITECHCLOUD_ENV=ote` (hoặc `HITECHCLOUD_API_URL=ote`), hoặc trong code:

| Ngôn ngữ | Tuỳ chọn |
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

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk/releases/download/v0.3.0/hitechcloud-datacenter-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-datacenter @ git+https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-datacenter-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/datacenter-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/datacenter-sdk)) |
| Java 17+ | tải `hitechcloud-datacenter-0.3.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-datacenter:0.3.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Datacenter.0.3.0.nupkg` trong release (`dotnet add package HiTechCloud.Datacenter` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-datacenter", git: "https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-datacenter` ([crates.io](https://crates.io/crates/hitechcloud-datacenter)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-datacenter-kotlin:0.3.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk.git", from: "0.3.0")`, product `HiTechCloudDatacenter` |
| Dart 3.3+ / Flutter | `hitechcloud_datacenter: {git: {url: https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_datacenter` khi đã lên pub.dev) |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

## Sản phẩm

Lọc dịch vụ theo sản phẩm bằng `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) hoặc `servicesByProduct(key)` (Kotlin, Swift, Dart); hàm gọi `GET /service` và giữ các dịch vụ có `category_url` thuộc sản phẩm.

| Khoá | Sản phẩm | Danh mục trên cổng |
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

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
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

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
