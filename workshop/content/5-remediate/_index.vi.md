---
title : "Vá lỗ hổng và gia cố"
weight : 5
chapter : false
pre : " <b> 5. </b> "
---

Trong phần này bạn triển khai lại chính bucket đó ở chế độ `Secure`. Một lần cập nhật stack áp dụng cùng lúc ba biện pháp:

- **Block Public Access** bật cả bốn mục: preventive control chặn ACL và policy công khai.
- Bucket policy **từ chối mọi request không dùng TLS** (`aws:SecureTransport = false`): bảo vệ dữ liệu khi truyền (data in transit).
- **SSE-KMS** với customer managed key: bảo vệ dữ liệu khi lưu (data at rest). KMS không chấp nhận request ẩn danh, nên dù có URL công khai cũng không giải mã được object.

Kiến thức Security+: **S3** preventive và technical control, **S2** least privilege, **S7** mã hóa đối xứng, HSM và TLS.
