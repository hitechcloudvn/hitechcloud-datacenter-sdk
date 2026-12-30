<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Data Center"></p>

# Showcase: SDK HiTechCloud Data Center

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Nguồn, cài lại, chế độ cứu hộ và IP của máy chủ vật lý, colocation từ 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-datacenter-sdk-vi.pptx) · [PDF](hitechcloud-datacenter-sdk-vi.pdf)

## Máy vật lý, thao tác bằng script

| Trước đây | Với dự án này |
| --- | --- |
| Máy treo lúc nửa đêm phải gọi điện hoặc gửi ticket | Tắt nguồn, bật nguồn, khởi động lại chỉ là một lời gọi hàm |
| Danh sách IP và VLAN được chép tay vào bảng tính | Hệ thống kiểm kê của bạn đọc thẳng từ API |
| Mỗi ngôn ngữ trong công ty lại phải viết một client riêng | Một manifest sinh ra 11 client cùng nhóm hàm, cùng cách hoạt động |
| Mỗi script xử lý hết giờ và giới hạn tần suất một kiểu | Hết giờ sau 30 giây, thử lại tối đa 3 lần, lỗi có kiểu ở mọi ngôn ngữ |

## API cho phép làm gì với phần cứng

<img src="images/features-vi.png" alt="Nguồn từ xa; Cài lại hệ điều hành; Cứu hộ và chẩn đoán; Địa chỉ và VLAN; Một API, 11 ngôn ngữ; Sandbox OTE">

## Khôi phục một máy chủ không khởi động được

<img src="images/flow-vi.png" alt="Tìm dịch vụ → Bật cứu hộ → Sửa chữa → Khởi động lại">

## Kho mã gồm những gì

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 36 endpoint |
| Nhóm endpoint: 6 | services, inventoryManagerProvisioning, bareMetalColocation, collocationServices, easyDcim, easyDcimcolocation |
| hitechcloud-datacenter-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Gọi API lần đầu trong vài phút

1. Tạo token cá nhân tại my.hitechcloud.vn (API & MCP)
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt HITECHCLOUD_TOKEN và HITECHCLOUD_ENV=ote
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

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

## Trước khi chạy thật

- **Cài lại sẽ xoá ổ đĩa.** Hãy sao lưu trước và thử lời gọi trên OTE
- **Phụ thuộc phần cứng.** Cứu hộ, chẩn đoán và PDU chỉ có ở dịch vụ hỗ trợ
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-datacenter-sdk-vi.pdf)
