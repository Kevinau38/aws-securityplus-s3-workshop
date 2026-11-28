---
title : "Triển khai chế độ Secure"
weight : 1
chapter : false
pre : " <b> 5.1 </b> "
---

1. Chuyển stack về chế độ `Secure`:

   ```bash
   ./scripts/deploy.sh Secure
   ```

   - (1) CloudFormation cập nhật chính bucket đó với `Mode=Secure`.
   - (2) Script upload lại file và lần này object được mã hóa bằng **`aws:kms`** với KMS key của workshop.
   - (3) Output của stack xác nhận `Mode = Secure`.

   ![Triển khai Secure](/images/5-remediate/5.1-deploy-secure.png)

{{% notice info %}}
Đổi default encryption của bucket **không** mã hóa lại các object đã có. Vì vậy `deploy.sh` luôn upload lại file sau mỗi lần triển khai. Trong production, bạn mã hóa lại object cũ bằng S3 Batch Operations hoặc copy đè lên chính nó.
{{% /notice %}}
