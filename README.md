# Từ Lỗ hổng đến Phòng thủ: CompTIA Security+ (SY0-701) trên AWS S3

Workshop nhỏ mô phỏng một tình huống thực tế: một nhân viên mới cấu hình sai Amazon S3 khiến **file bảng lương bị công khai trên internet**. Workshop đi qua toàn bộ vòng đời: **Tấn công → Phát hiện → Vá lỗ hổng → Gia cố bằng mã hóa**, mỗi bước gắn với kiến thức trong khóa CompTIA Security+ SY0-701.

> 📘 Hướng dẫn từng bước (EN/VI, có ảnh console thật): **https://kevinau38.github.io/aws-securityplus-s3-workshop/**
>
> 🎥 Video demo (10 phút, tiếng Việt): **https://youtu.be/GMAGoei5pEE** · Kênh YouTube: [@KevinCloudSecurity](https://www.youtube.com/@KevinCloudSecurity)

---

## Đối chiếu AWS ↔ CompTIA Security+

| Bước | Trên AWS | Kiến thức Security+ |
|---|---|---|
| Bối cảnh | Dữ liệu lương bị lộ ra ngoài | **S2** – CIA Triad (Confidentiality), DAD Triad (Disclosure) · **S4** – Threat motivation: Data Exfiltration |
| 1. Tấn công | Bucket mở public, tải file bằng URL không cần đăng nhập | **S5** – Misconfiguration · **S8** – Social Engineering (kịch bản dẫn chuyện) |
| 2. Phát hiện | Amazon GuardDuty sinh finding thật `Policy:S3/BucketAnonymousAccessGranted` (High) và `Policy:S3/BucketBlockPublicAccessDisabled` (Low) · CloudTrail Event history ghi lại ai đã sửa policy / Block Public Access | **S6** – Indicators of malicious activity · **S3** – Detective control |
| 3. Vá lỗ hổng | Bật S3 Block Public Access, gỡ bucket policy public | **S3** – Preventive / Technical control · **S2** – Least Privilege |
| 4. Gia cố | SSE-KMS (AES-256, khóa nằm trong HSM đạt FIPS 140-3 Level 3) + từ chối request không dùng TLS | **S7** – Symmetric encryption, HSM / FIPS, TLS (data at rest & in transit) |
| Tổng thể | Nhiều lớp bảo vệ chồng lên nhau | **S3** – Defense in Depth |

---

## Kiến trúc

![Kiến trúc](docs/architecture.png)

Sơ đồ gốc (mở bằng draw.io để chỉnh sửa): [`docs/architecture.drawio`](docs/architecture.drawio).


| Mode | Block Public Access | Bucket policy | Mã hóa object |
|---|---|---|---|
| `Vulnerable` | Tắt | Cho phép **bất kỳ ai** `s3:GetObject` | SSE-S3 (mặc định) |
| `Secure` (mặc định) | Bật cả 4 mục | **Từ chối** mọi request khi `aws:SecureTransport = false` | **SSE-KMS** với KMS key riêng |

Toàn bộ hạ tầng nằm trong `template.yaml` (AWS CloudFormation). Chỉ dùng S3 và KMS, **không tạo IAM role**, nên chạy được với quyền PowerUser.

```
.
├── template.yaml                 # Hạ tầng (CloudFormation), tham số Mode = Secure | Vulnerable
├── workshop/                     # Trang hướng dẫn Hugo (EN/VI), tự deploy lên GitHub Pages
├── docs/                         # Sơ đồ kiến trúc (.png, .drawio) và kịch bản video
├── .github/workflows/hugo.yml    # Build và deploy trang workshop
├── data/danh-sach-luong-2026.csv # Dữ liệu GIẢ
└── scripts/
    ├── deploy.sh    # Dựng / cập nhật stack + upload dữ liệu giả
    ├── attack.sh    # Đóng vai hacker: tải file bằng URL, không đăng nhập
    ├── findings.sh  # Xem GuardDuty finding + CloudTrail Event history của bucket
    ├── verify.sh    # Kiểm tra 5 lớp bảo vệ sau khi chuyển sang Secure
    └── cleanup.sh   # Xóa sạch tài nguyên
```

---

## Chuẩn bị

- Tài khoản AWS và quyền tạo S3 bucket, KMS key, CloudFormation stack
- **Cách 1 – AWS CloudShell (khuyên dùng):** không cần cài gì, chạy `export PROFILE=` để script dùng quyền của console
- **Cách 2 – máy cá nhân:** AWS CLI v2 đã đăng nhập (ví dụ `aws sso login --profile <profile>`), `bash` + `curl` (Linux / macOS, hoặc Git Bash / WSL trên Windows)
- (Tùy chọn) Amazon GuardDuty đã bật trong region để thấy bước "Phát hiện"

Cấu hình mặc định của script (ghi đè bằng biến môi trường):

```bash
PROFILE=fcj-lab        # AWS CLI profile
REGION=ap-northeast-1  # Region
OWNER=kevin            # Dùng để đặt tên bucket / stack
```

---

## Chạy nhanh (an toàn, Mode = Secure)

```bash
git clone https://github.com/Kevinau38/aws-securityplus-s3-workshop.git
cd aws-securityplus-s3-workshop
export PROFILE=          # chỉ khi chạy trong CloudShell
export OWNER=yourname    # tên của bạn, dùng để đặt tên stack / bucket

./scripts/deploy.sh Secure
./scripts/verify.sh      # kỳ vọng: 5 đạt / 0 không đạt
./scripts/cleanup.sh
```

Không dùng CLI? Mở **CloudFormation Console → Create stack → Upload `template.yaml`**, giữ `Mode = Secure`, rồi upload file CSV vào bucket vừa tạo.

---

## Kịch bản demo đầy đủ

> ⚠️ **Mode `Vulnerable` mở bucket PUBLIC thật trên internet.** Chỉ dùng dữ liệu giả, chỉ bật trong thời gian ngắn để demo, và chạy `cleanup.sh` ngay sau đó. Nếu account đang bật Block Public Access cấp account thì bucket sẽ không public được (đó là điều tốt).

```bash
# 1. Tạo lỗ hổng & tấn công (S4, S5, S8)
./scripts/deploy.sh Vulnerable
./scripts/attack.sh          # hacker tải được file lương

# 2. Phát hiện (S6) - chờ vài phút để GuardDuty sinh finding
./scripts/findings.sh

# 3 + 4. Vá lỗ hổng & mã hóa (S3, S7)
./scripts/deploy.sh Secure   # cùng bucket, chuyển sang cấu hình an toàn, upload lại file để mã hóa bằng KMS
./scripts/attack.sh          # hacker bị chặn: 403 Access Denied
./scripts/verify.sh          # 5 lớp bảo vệ đều đạt

# 5. Dọn dẹp
./scripts/cleanup.sh
```

### `verify.sh` kiểm tra những gì?

1. Cả 4 thiết lập Block Public Access đều bật
2. Truy cập ẩn danh qua HTTPS trả về **403**
3. Object được mã hóa bằng `aws:kms`
4. Người dùng hợp lệ (presigned URL, **HTTPS**) vẫn đọc được: **200**
5. Cùng presigned URL đó nhưng đổi sang **HTTP**: bị từ chối **403**

---

## Kết quả đã kiểm chứng (ap-northeast-1, 28/11/2026)

Đã chạy 2 lần: Git Bash trên Windows và AWS CloudShell. Kết quả giống nhau.

| Bước | Kết quả thực tế |
|---|---|
| `deploy.sh Secure` + `verify.sh` | 5 đạt / 0 không đạt |
| `deploy.sh Vulnerable` + `attack.sh` | HTTP **200**, tải được file lương giả (object mã hóa `AES256`) |
| `deploy.sh Secure` + `attack.sh` | HTTP **403** (object mã hóa `aws:kms`) |
| GuardDuty (28/11) | `Policy:S3/BucketBlockPublicAccessDisabled` (Low 2.0), xuất hiện khoảng **5–9 phút** sau khi deploy Vulnerable (lần chạy trong CloudShell: tắt Block Public Access lúc 13:21:00, finding tạo lúc 13:26:09). Trong ~1 giờ theo dõi không có finding cho bucket policy công khai |
| GuardDuty (29/11) | Có thêm `Policy:S3/BucketAnonymousAccessGranted` (**High**) từ thao tác `PutBucketPolicy`, tạo khoảng **7 phút** sau thao tác, cùng lúc với finding Low. Ở cả hai lần, GuardDuty đều không có finding riêng cho từng lần tải file ẩn danh |
| Cơ chế tự khóa | Trong tài khoản lab dùng cho bài này, một cơ chế tự động của tài khoản bật lại Block Public Access khoảng **13 phút** sau khi bucket bị mở public (CloudTrail ghi `PutBucketPublicAccessBlock` từ user tự động). Sau đó `attack.sh` trả 403 dù stack vẫn ở Mode Vulnerable |
| `cleanup.sh` | Stack đã xóa, bucket trả 404, KMS key ở trạng thái `PendingDeletion` |

> **Bài học:** GuardDuty cảnh báo thay đổi cấu hình, có độ trễ vài phút, và không phải lần nào cũng sinh đủ các loại finding; nó cũng không cảnh báo từng lần tải file ẩn danh. Vì vậy cần **nhiều lớp phát hiện** (GuardDuty + CloudTrail + AWS Config / IAM Access Analyzer trong production) — đúng tinh thần Defense in Depth.

---

## Lưu ý quan trọng

- **KMS không hỗ trợ anonymous request.** Ở Mode Secure, hacker có URL cũng chỉ nhận Access Denied, không tải được file. Ngược lại, người **có credential và quyền `kms:Decrypt`** vẫn đọc được bản rõ, nên vẫn cần quản lý quyền chặt chẽ (Least Privilege).
- **Tên bucket không chứa Account ID.** Template lấy hậu tố ngẫu nhiên từ Stack ID, ví dụ `kevin-securityplus-payroll-da8b49b0`.
- **Đổi default encryption không mã hóa lại object cũ.** `deploy.sh` luôn upload lại file sau mỗi lần deploy để object được mã hóa đúng theo cấu hình hiện tại.
- **Chi phí:** S3 và KMS gần như không đáng kể với workshop ngắn. Sau khi xóa stack, KMS key ở trạng thái *Pending deletion* 7 ngày rồi tự xóa. GuardDuty tính phí theo cấu hình riêng của từng account.
- **Windows (Git Bash):** `aws.exe` in kết quả kèm CRLF, các script đã dùng `tr -d '\r'` khi đọc kết quả để tránh sai lệch.
- **Production:** nên bổ sung AWS Config rule (ví dụ `s3-bucket-public-read-prohibited`) và bật Block Public Access ở cấp account. Workshop không tạo các thiết lập cấp account này để không ảnh hưởng account dùng chung.

---

## Tác giả

Trần Đức Anh (Kevin), tự học CompTIA Security+ SY0-701 và áp dụng trên AWS.
