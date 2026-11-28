---
title : "GuardDuty finding"
weight : 1
chapter : false
pre : " <b> 4.1 </b> "
---

GuardDuty cần vài phút để sinh finding. Trong lần chạy thử của bài hướng dẫn này, finding xuất hiện khoảng **5 phút** sau khi triển khai ở bước 3.1.

1. Chạy script findings. Script lọc GuardDuty finding theo tên bucket và liệt kê luôn CloudTrail event của bucket:

   ```bash
   ./scripts/findings.sh
   ```

   - (1) GuardDuty báo `Policy:S3/BucketBlockPublicAccessDisabled` với mức độ **2.0 (Low)**.
   - (2) CloudTrail ghi lại các API call trên bucket: `CreateBucket`, `PutBucketEncryption`, `PutBucketPublicAccessBlock` và `PutBucketPolicy`.

   ![Script findings](/images/4-detect/4.1-findings-cli.png)

   Nếu thấy `Chua co GuardDuty finding nao` (chưa có finding), chờ 5 phút rồi chạy lại.

2. Mở console **GuardDuty**, chọn **Findings** và mở finding về bucket của bạn.
   - (1) Tiêu đề nêu tên bucket vừa bị tắt Block Public Access.
   - (2) **Type**: `Policy:S3/BucketBlockPublicAccessDisabled`.
   - (3) **Created at**: khoảng năm phút sau thao tác. Mục **Resource affected** còn cho biết role nào đã gọi API.

   ![GuardDuty finding](/images/4-detect/4.1-guardduty-finding.png)

{{% notice note %}}
GuardDuty cảnh báo **thay đổi cấu hình**, không cảnh báo các lần tải file ẩn danh. Trong khoảng một giờ theo dõi, không có finding riêng cho bucket policy công khai hay cho việc tải file. Một công cụ phát hiện không thấy được mọi thứ, vì vậy tài khoản production nên kết hợp GuardDuty với CloudTrail, AWS Config rule (ví dụ `s3-bucket-public-read-prohibited`) và IAM Access Analyzer: **defense in depth**.
{{% /notice %}}
