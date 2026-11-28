---
title : "Dọn dẹp tài nguyên"
weight : 7
chapter : false
pre : " <b> 7. </b> "
---

1. Xóa toàn bộ tài nguyên của workshop bằng một lệnh:

   ```bash
   ./scripts/cleanup.sh
   ```

   - (1) Script xóa object trong bucket, xóa stack và chờ đến khi xóa xong.

   ![Dọn dẹp](/images/7-cleanup/7-cleanup.png)

2. Kiểm tra không còn gì (thay tên bucket và key ID bằng giá trị trong output của stack):

   ```bash
   aws cloudformation describe-stacks --stack-name $OWNER-securityplus-s3-workshop 2>&1 | tail -1
   aws s3api head-bucket --bucket <bucket-name> 2>&1 | tail -1
   aws kms describe-key --key-id <key-id> --query KeyMetadata.[KeyState,DeletionDate] --output text
   aws kms list-aliases --query "Aliases[?AliasName=='alias/${OWNER}-securityplus-payroll'] | length(@)"
   ```

   - (1) Stack **không còn tồn tại**, bucket trả về **404 Not Found**, key ở trạng thái **PendingDeletion** với ngày xóa sau 7 ngày, và alias đã mất (`0`).

   ![Kiểm tra sau dọn dẹp](/images/7-cleanup/7-verify-clean.png)

3. Xóa bản sao repository trong CloudShell:

   ```bash
   cd ~ && rm -rf aws-securityplus-s3-workshop
   ```

{{% notice info %}}
GuardDuty finding vẫn nằm trong danh sách **Findings** cho đến khi được archive hoặc hết hạn. Finding không còn trỏ đến tài nguyên nào và không phát sinh chi phí.
{{% /notice %}}
