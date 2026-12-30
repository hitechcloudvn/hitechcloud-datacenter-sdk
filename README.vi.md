<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Data Center: Nguồn, cài lại, chế độ cứu hộ và IP của máy chủ vật lý, colocation từ 11 ngôn ngữ"></p>

# SDK HiTechCloud Data Center

[English](README.md) · **Tiếng Việt**

Bộ thư viện cho máy chủ vật lý, bare metal và colocation trong User API của HiTechCloud. Dành cho người vận hành máy thật muốn đưa các thao tác đó vào script. Bạn cần tài khoản my.hitechcloud.vn và token cá nhân; OTE mô phỏng thao tác ghi để thử.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-datacenter-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-datacenter-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="API cho phép làm gì với phần cứng: Nguồn từ xa; Cài lại hệ điều hành; Cứu hộ và chẩn đoán; Địa chỉ và VLAN; Một API, 11 ngôn ngữ; Sandbox OTE"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Tìm dịch vụ → Bật cứu hộ → Sửa chữa → Khởi động lại"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-datacenter-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | Bearer token: token cá nhân `hbuat_…`, hoặc JWT |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/bare-metal-gpu](https://hitechcloud.vn/bare-metal-gpu), [/colocation](https://hitechcloud.vn/colocation), [/dedicated-server-singapore](https://hitechcloud.vn/dedicated-server-singapore), [/dedicated-server-tai-viet-nam](https://hitechcloud.vn/dedicated-server-tai-viet-nam), [/dedicated-server-vx1](https://hitechcloud.vn/dedicated-server-vx1), [/may-chu-thanh-ly](https://hitechcloud.vn/may-chu-thanh-ly), [/mua-may-chu](https://hitechcloud.vn/mua-may-chu), [/thue-may-chu-vat-ly-hitechcloud](https://hitechcloud.vn/thue-may-chu-vat-ly-hitechcloud) |
| Package Laravel | [hitechcloudvn/hitechcloud-datacenter-laravel](https://github.com/hitechcloudvn/hitechcloud-datacenter-laravel) |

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

## Bắt đầu nhanh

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

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: token cá nhân `hbuat_…`, hoặc JWT |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Tạo token cá nhân tại my.hitechcloud.vn (API & MCP). Nếu cần đăng nhập bằng email, mật khẩu và 2FA, có tự làm mới token, hãy dùng [SDK User API](https://github.com/hitechcloudvn/hitechcloud-sdk).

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
| `services` | GET | `/service` | Liệt kê dịch vụ |
| `services` | GET | `/service/{id}` | Chi tiết dịch vụ |
| `services` | GET | `/service/{id}/methods` | Liệt kê thao tác mà dịch vụ hỗ trợ |
| `services` | POST | `/service/{id}/cancel` | Huỷ dịch vụ **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Nhãn dịch vụ |
| `services` | POST | `/service/{id}/label` | Đổi nhãn dịch vụ |
| `services` | POST | `/service/{id}/renew` | Gia hạn dịch vụ thủ công **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/cycle` | Liệt kê chu kỳ thanh toán |
| `services` | POST | `/service/{id}/cycle` | Đổi chu kỳ thanh toán |
| `inventoryManagerProvisioning` | GET | `/service/{id}/invmgr/builds` | Các bản dựng của dịch vụ |
| `bareMetalColocation` | GET | `/service/{id}/reinstall/templates` | Liệt kê template hệ điều hành và recipe |
| `bareMetalColocation` | POST | `/service/{id}/diag/cancel` | Huỷ chẩn đoán |
| `bareMetalColocation` | GET | `/service/{id}/diag/templates` | Liệt kê template chẩn đoán |
| `bareMetalColocation` | GET | `/service/{id}/diag` | Trạng thái chẩn đoán |
| `bareMetalColocation` | POST | `/service/{id}/diag` | Chạy chẩn đoán |
| `bareMetalColocation` | GET | `/service/{id}/rescue/templates` | Liệt kê template cứu hộ |
| `bareMetalColocation` | GET | `/service/{id}/rescue` | Trạng thái cứu hộ |
| `bareMetalColocation` | POST | `/service/{id}/rescue` | Bật cứu hộ |
| `bareMetalColocation` | POST | `/service/{id}/rescue/cancel` | Huỷ cứu hộ |
| `bareMetalColocation` | GET | `/service/{id}/info` | Thông tin máy chủ |
| `bareMetalColocation` | POST | `/service/{id}/hostname` | Đổi hostname |
| `bareMetalColocation` | GET | `/service/{id}/ips` | Liệt kê IP |
| `bareMetalColocation` | POST | `/service/{id}/ips` | Thêm IP |
| `bareMetalColocation` | GET | `/service/{id}/vlans` | Liệt kê VLAN |
| `bareMetalColocation` | GET | `/service/{id}/ips/{ip}` | Chi tiết IP |
| `bareMetalColocation` | POST | `/service/{id}/ips/{ip}` | Sửa IP |
| `bareMetalColocation` | DELETE | `/service/{id}/ips/{ip}` | Xoá IP |
| `bareMetalColocation` | POST | `/service/{id}/reboot` | Khởi động lại |
| `bareMetalColocation` | POST | `/service/{id}/poweroff` | Tắt nguồn |
| `bareMetalColocation` | POST | `/service/{id}/poweron` | Bật nguồn |
| `bareMetalColocation` | GET | `/serverstock` | Liệt kê máy chủ còn hàng |
| `collocationServices` | GET | `/service/{id}/pdu` | Cổng PDU |
| `collocationServices` | GET | `/service/{id}/pdu/{port}` | Trạng thái cổng PDU |
| `collocationServices` | POST | `/service/{id}/pdu/{port}` | Bật/tắt cổng PDU |
| `easyDcim` | GET | `/service/{id}/easydcim/info` | Thông tin dịch vụ |
| `easyDcimcolocation` | GET | `/service/{id}/easydcimcolo/info` | Thông tin dịch vụ |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error": ["<code>"]}`.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
