---
title : "Tấn công lại"
weight : 3
chapter : false
pre : " <b> 5.3 </b> "
---

1. Chạy lại đúng bước tấn công ở mục 3.3:

   ```bash
   ./scripts/attack.sh
   ```

   - (1) S3 trả về **HTTP 403**.
   - (2) Nội dung phản hồi là `AccessDenied`: kẻ tấn công không lấy được gì, dù đường dẫn vẫn như cũ.

   ![Tấn công bị chặn](/images/5-remediate/5.3-attack-403.png)

Giờ request bị nhiều lớp độc lập từ chối: Block Public Access bỏ qua mọi policy công khai, không còn `Allow` cho người dùng ẩn danh, và object được mã hóa bằng KMS key mà người gọi ẩn danh không dùng được.
