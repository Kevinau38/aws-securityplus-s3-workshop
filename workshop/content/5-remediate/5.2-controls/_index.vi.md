---
title : "Xem các biện pháp bảo vệ mới"
weight : 2
chapter : false
pre : " <b> 5.2 </b> "
---

1. Trong console **S3**, mở lại bucket và tab **Permissions**.
   - (1) **Block all public access** giờ là **On**.
   - (2) Bucket policy chỉ còn một statement `DenyInsecureTransport`: từ chối mọi action `s3:*` trên bucket và object khi `aws:SecureTransport` là `false`, tức là request HTTP thường.

   ![Quyền ở chế độ Secure](/images/5-remediate/5.2-s3-permissions-secure.png)

2. Mở tab **Properties** và cuộn đến **Default encryption**.
   - (1) **Encryption type**: **SSE-KMS** với key của workshop. **Bucket Key** được bật để giảm số lần gọi KMS.

   ![Default encryption](/images/5-remediate/5.2-s3-encryption.png)

3. Mở console **AWS KMS**, chọn **Customer managed keys** và mở key có alias `<OWNER>-securityplus-payroll`.
   - (1) Alias của key.
   - (2) **Status**: Enabled. Đây là key đối xứng AES-256 có tự động xoay vòng; vật liệu khóa không bao giờ rời khỏi HSM của KMS (FIPS 140-3 Level 3).

   ![KMS key](/images/5-remediate/5.2-kms-key.png)

{{% notice note %}}
Key policy ủy quyền cho IAM trong cùng tài khoản. Người dùng có `s3:GetObject` **và** `kms:Decrypt` vẫn đọc được file ở dạng rõ, nên mã hóa không thay thế được least privilege (**S2**).
{{% /notice %}}
