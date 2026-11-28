---
title : "Triển khai chế độ Vulnerable"
weight : 1
chapter : false
pre : " <b> 3.1 </b> "
---

1. Triển khai stack ở chế độ `Vulnerable`. Script hỏi xác nhận, gõ `yes`:

   ```bash
   ./scripts/deploy.sh Vulnerable
   ```

   - (1) Lệnh triển khai `template.yaml` với `Mode=Vulnerable` rồi upload file bảng lương.
   - (2) Object được mã hóa bằng **SSE-S3 (AES256)** mặc định. S3 tự giải mã cho bất kỳ ai được phép đọc, kể cả người dùng ẩn danh.
   - (3) Output của stack xác nhận `Mode = Vulnerable`.

   ![Triển khai Vulnerable](/images/3-attack/3.1-deploy-vuln.png)

2. Mở console **CloudFormation**, chọn stack `<OWNER>-securityplus-s3-workshop` và mở tab **Resources**.
   - (1) Stack có bốn tài nguyên: bucket, bucket policy, KMS key và alias của key. KMS key được tạo ở cả hai chế độ, nên đổi chế độ không làm mất key.

   ![Tài nguyên của stack](/images/3-attack/3.1-cfn-resources.png)

3. Mở tab **Parameters**.
   - (1) `Mode` là `Vulnerable`.

   ![Tham số của stack](/images/3-attack/3.1-cfn-params-vuln.png)

{{% notice info %}}
Tên bucket kết thúc bằng một hậu tố ngẫu nhiên lấy từ Stack ID, ví dụ `kevin-securityplus-payroll-da8b49b0`. Tên vẫn duy nhất mà không lộ Account ID.
{{% /notice %}}
