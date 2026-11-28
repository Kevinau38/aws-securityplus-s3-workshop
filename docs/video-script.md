# Kịch bản video demo (6–7 phút)

**Tên video:** Từ Lỗ hổng đến Phòng thủ: Áp dụng CompTIA Security+ (SY0-701) để bảo vệ dữ liệu trên Amazon S3
**Ngôn ngữ:** Tiếng Việt
**Người xem:** Sếp (anh Huy), sau đó đăng YouTube

---

## Chuẩn bị trước khi quay

| Việc | Ghi chú |
|---|---|
| Đăng nhập SSO | `aws sso login --profile fcj-lab --use-device-code` |
| Deploy Vulnerable **trước khi quay khoảng 10–15 phút** | `./scripts/deploy.sh Vulnerable` → GuardDuty cần ~5–9 phút mới có finding |
| Mở sẵn các cửa sổ | Git Bash (font to, ≥ 18pt) · VS Code mở `template.yaml` · Chrome (tab GuardDuty Findings, tab CloudTrail Event history) · 1 cửa sổ ẩn danh · `docs/architecture.png` |
| Dọn màn hình | Tắt thông báo, đóng tab không liên quan, không để lộ token / email cá nhân |
| Quay theo từng cảnh | Quay riêng từng cảnh rồi ghép lại, quay hỏng cảnh nào chỉ quay lại cảnh đó |

---

## Cảnh 0 — Mở đầu (0:00 – 0:40)

**Màn hình:** `docs/architecture.png` (toàn bộ sơ đồ)

**Lời thoại:**
> Em chào anh. Thay vì trình bày lý thuyết CompTIA Security+ bằng slide, em dựng một bài lab thực tế trên AWS. Bài lab mô phỏng việc một lỗi cấu hình nhỏ làm lộ dữ liệu lương của công ty, và cách em áp dụng kiến thức Security+ để phát hiện, vá lỗi và bảo vệ dữ liệu đó. Toàn bộ hạ tầng được viết bằng CloudFormation, ai cũng có thể dựng lại từ GitHub.

---

## Cảnh 1 — Bối cảnh (0:40 – 1:20)

**Màn hình:** VS Code mở `template.yaml`, cuộn đến tham số `Mode` và statement `VULNERABLE-PublicReadGetObject`

**Lời thoại:**
> Tình huống giả định: một nhân viên mới đưa file bảng lương lên Amazon S3 để dùng cho ứng dụng nội bộ, nhưng cấu hình sai: tắt Block Public Access và viết bucket policy cho phép bất kỳ ai — Principal là dấu sao — đọc file.
> Trong Security+, đây là lỗ hổng **Misconfiguration** ở Section 5. Hậu quả là **Data Exfiltration** ở Section 4, và theo **DAD Triad** ở Section 2 thì đây là **Disclosure**, tức mất **Confidentiality**.
> Trong thực tế, kẻ tấn công có thể dò ra tên bucket, hoặc lừa nhân viên qua email phishing — **Social Engineering** ở Section 8 — để lấy đường link nội bộ.
> Toàn bộ dữ liệu trong bài đều là dữ liệu giả.

---

## Cảnh 2 — Tấn công (1:20 – 2:20)

**Thao tác:**
1. Git Bash: `./scripts/attack.sh` → HTTP **200**, in ra nội dung file lương
2. Copy URL trong kết quả, dán vào **cửa sổ ẩn danh** → file tự tải về

**Lời thoại:**
> Bây giờ em đóng vai hacker. Hacker không có tài khoản AWS, chỉ cần biết đường dẫn của file. Chạy script tấn công... HTTP 200, toàn bộ bảng lương hiện ra.
> Mở trình duyệt ẩn danh, dán đường link... file tải về ngay, không cần đăng nhập.
> Chỉ một dòng cấu hình sai là dữ liệu đã nằm ngoài internet.

---

## Cảnh 3 — Phát hiện (2:20 – 3:20)

**Thao tác:**
1. Git Bash: `./scripts/findings.sh`
2. Chuyển sang tab **GuardDuty → Findings**, mở finding `Policy:S3/BucketBlockPublicAccessDisabled`
3. Chuyển sang tab **CloudTrail → Event history**, lọc theo tên bucket → thấy `PutBucketPublicAccessBlock`, `PutBucketPolicy`

**Lời thoại:**
> Câu hỏi tiếp theo: công ty có phát hiện được không? Đây là **Section 6 – Signs of Attacks** và **Detective control** ở Section 3.
> Amazon GuardDuty đã sinh một cảnh báo thật: Block Public Access của bucket đã bị tắt. Cảnh báo này xuất hiện khoảng 5 đến 9 phút sau khi cấu hình sai.
> CloudTrail ghi lại chính xác ai đã sửa bucket policy và tắt Block Public Access, vào lúc nào.
> Một điểm em rút ra khi làm thực tế: trong khoảng một giờ theo dõi, GuardDuty **không** sinh cảnh báo riêng cho việc tải file ẩn danh. Nghĩa là không thể chỉ dựa vào một công cụ phát hiện, mà phải có nhiều lớp.

---

## Cảnh 4 — Vá lỗ hổng (3:20 – 4:30)

**Thao tác:**
1. VS Code: chỉ vào khối `PublicAccessBlockConfiguration` và `BucketEncryption` có `!If IsSecure`
2. Git Bash: `./scripts/deploy.sh Secure` (có thể tua nhanh đoạn chờ)
3. Git Bash: `./scripts/attack.sh` → HTTP **403**
4. Cửa sổ ẩn danh: tải lại link cũ → **Access Denied**

**Lời thoại:**
> Giờ em chuyển sang vai Security Engineer. Cùng một template, cùng một bucket, em chỉ đổi tham số Mode sang Secure.
> Lớp đầu tiên là **Block Public Access**, một **Preventive, Technical control** ở Section 3.
> Hacker chạy lại script tấn công... 403. Mở lại link trên trình duyệt ẩn danh... Access Denied. Lỗ hổng đã được chặn.

---

## Cảnh 5 — Mã hóa & TLS (4:30 – 5:40)

**Thao tác:**
1. Git Bash: `./scripts/verify.sh` → **5 đạt / 0 không đạt**
2. Dừng ở từng dòng 3, 4, 5 để giải thích

**Lời thoại:**
> Chặn public vẫn chưa đủ, nên em thêm 2 lớp theo **Section 7 – Cryptography**.
> Dòng 3: dữ liệu lưu trữ được mã hóa bằng **SSE-KMS**, thuật toán đối xứng AES-256. Khóa nằm trong **HSM đạt chuẩn FIPS 140-3 Level 3** của AWS KMS — trong khóa học là phần HSM và FIPS. KMS không chấp nhận request ẩn danh, nên kể cả khi ai đó lỡ mở public lần nữa, người lạ vẫn không đọc được file.
> Dòng 4 và 5: người dùng hợp lệ đọc file qua HTTPS thì được, nhưng cùng đường link đó mà đổi sang HTTP thì bị từ chối, vì bucket policy bắt buộc dữ liệu truyền đi phải dùng **TLS**.
> Ba lớp chồng lên nhau chính là **Defense in Depth**.

---

## Cảnh 6 — Kết luận & đề xuất (5:40 – 6:30)

**Màn hình:** `docs/architecture.png` (dòng chữ xanh "Secure mode" ở cuối sơ đồ) → trang hướng dẫn workshop trên GitHub Pages → trang GitHub của repo → chạy `./scripts/cleanup.sh`

**Lời thoại:**
> Tóm lại, từ một lỗi cấu hình, bài lab đi qua 7 section của Security+: nền tảng CIA và DAD, các biện pháp kiểm soát, mối đe dọa, lỗ hổng, dấu hiệu tấn công, mã hóa, và social engineering.
> Em đề xuất một checklist cho mọi bucket chứa dữ liệu nhạy cảm: bật Block Public Access, mã hóa SSE-KMS, bắt buộc HTTPS. Môi trường production thì thêm AWS Config để giám sát liên tục.
> Toàn bộ code nằm trên GitHub, mặc định chạy ở chế độ an toàn, anh có thể tự dựng lại chỉ với một lệnh. Cuối cùng em chạy script dọn dẹp để xóa sạch tài nguyên. Em cảm ơn anh đã xem.

---

## Sau khi quay

- [ ] Chạy `./scripts/cleanup.sh` (kể cả khi đã chạy trong video)
- [ ] Kiểm tra stack đã xóa: `aws cloudformation describe-stacks --stack-name kevin-securityplus-s3-workshop --profile fcj-lab` → báo lỗi "does not exist" là đúng
- [ ] Ghép video, thêm tiêu đề cho từng cảnh (Tấn công / Phát hiện / Vá / Mã hóa)
- [ ] Cập nhật link video vào `README.md`
