---
title : "Chuẩn bị"
weight : 2
chapter : false
pre : " <b> 2. </b> "
---

Trong phần này bạn mở AWS CloudShell, tải mã nguồn workshop và kiểm tra GuardDuty có theo dõi được sự kiện S3 hay không.

Yêu cầu:

- Một tài khoản AWS và quyền tạo CloudFormation stack, S3 bucket và KMS key. Template **không tạo IAM role**, nên AWS managed policy `PowerUserAccess` là đủ.
- Region **Asia Pacific (Tokyo) ap-northeast-1**. Bạn có thể dùng Region khác bằng biến `REGION`.
- Không bắt buộc nhưng nên có: **Amazon GuardDuty** đã bật trong Region đó, để thấy được bước phát hiện.
