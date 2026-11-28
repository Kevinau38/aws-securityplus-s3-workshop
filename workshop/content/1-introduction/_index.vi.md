---
title : "Giới thiệu"
weight : 1
chapter : false
pre : " <b> 1. </b> "
---

#### Tình huống

Phòng Nhân sự cần file bảng lương 2026 `danh-sach-luong-2026.csv` cho một ứng dụng nội bộ. Một nhân viên mới tạo S3 bucket, tắt **Block Public Access** và viết bucket policy với `"Principal": "*"`. Ai biết đường dẫn cũng tải được toàn bộ lương và số tài khoản ngân hàng. Mọi tên và con số trong workshop đều là dữ liệu giả.

#### Kiến trúc

![Kiến trúc](/images/1-introduction/architecture.png)

- **AWS CloudShell** chạy các script trong repository. Bạn không cần cài gì trên máy.
- **AWS CloudFormation** triển khai `template.yaml`. Tham số `Mode` chuyển cùng một bucket qua lại giữa `Vulnerable` và `Secure`.
- **Amazon S3** lưu file bảng lương.
- **AWS KMS** cung cấp customer managed key để mã hóa SSE-KMS ở chế độ `Secure`.
- **AWS CloudTrail** ghi lại mọi thay đổi cấu hình của bucket (management events).
- **Amazon GuardDuty** phân tích các sự kiện đó và sinh finding khi Block Public Access bị tắt.

| Mode | Block Public Access | Bucket policy | Mã hóa object |
|---|---|---|---|
| `Vulnerable` | Tắt | Cho phép **bất kỳ ai** `s3:GetObject` | SSE-S3 (AES256) |
| `Secure` (mặc định) | Bật cả 4 mục | **Từ chối** mọi request có `aws:SecureTransport = false` | **SSE-KMS** với KMS key riêng |

#### Đối chiếu với CompTIA Security+ (SY0-701)

| Bước | Trên AWS | Kiến thức Security+ |
|---|---|---|
| Bối cảnh | Dữ liệu lương lộ ra internet | **S2**: CIA triad (Confidentiality), DAD triad (Disclosure) · **S4**: động cơ tấn công, data exfiltration |
| 3. Tấn công | Bucket public, tải file bằng URL, không cần đăng nhập | **S5**: misconfiguration · **S8**: social engineering (cách kẻ tấn công có được URL) |
| 4. Phát hiện | GuardDuty finding `Policy:S3/BucketBlockPublicAccessDisabled`, CloudTrail Event history | **S6**: dấu hiệu hoạt động độc hại · **S3**: detective control |
| 5. Vá lỗ hổng | Bật Block Public Access, gỡ policy public | **S3**: preventive và technical control · **S2**: least privilege |
| 5. Gia cố | SSE-KMS (AES-256, khóa được bảo vệ bởi HSM đạt FIPS 140-3 Level 3) và chỉ cho phép TLS | **S7**: mã hóa đối xứng, HSM, TLS, data at rest và in transit |
| Tổng thể | Nhiều lớp bảo vệ độc lập | **S3**: defense in depth |

#### Thời gian và chi phí

- Khoảng **45 phút**, trong đó khoảng 10 phút chờ GuardDuty.
- S3 và KMS chỉ tốn vài cent cho bài lab. Sau khi dọn dẹp, KMS key ở trạng thái *Pending deletion* 7 ngày rồi tự xóa. GuardDuty tính phí theo cấu hình riêng của tài khoản bạn.
