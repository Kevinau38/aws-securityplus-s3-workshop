---
title : "Tìm lỗi cấu hình"
weight : 2
chapter : false
pre : " <b> 3.2 </b> "
---

1. Mở console **Amazon S3**, chọn bucket `<OWNER>-securityplus-payroll-<suffix>` và mở tab **Permissions**.
   - (1) **Block all public access** đang **Off**. Đây là lỗi thứ nhất: lớp bảo vệ vốn chặn các policy công khai đã bị gỡ bỏ.
   - (2) Statement `VULNERABLE-PublicReadGetObject` trong bucket policy cho phép `s3:GetObject` với `"Principal": "*"`, nghĩa là bất kỳ ai trên internet. Đây là lỗi thứ hai.

   ![Bucket công khai](/images/3-attack/3.2-s3-permissions-vuln.png)

Policy mà "nhân viên mới" viết trong `template.yaml`:

```json
{
  "Sid": "VULNERABLE-PublicReadGetObject",
  "Effect": "Allow",
  "Principal": "*",
  "Action": "s3:GetObject",
  "Resource": "arn:aws:s3:::<bucket>/*"
}
```

{{% notice warning %}}
Nếu **Block Public Access** đang bật ở cấp **account**, bucket không thể public và bước tấn công tiếp theo sẽ trả về 403. Đó là hành vi an toàn. Đừng tắt thiết lập cấp account chỉ để làm lab, nhất là trong tài khoản dùng chung.

Một số tài khoản được quản lý còn có cơ chế tự động bật lại Block Public Access. Trong tài khoản lab dùng cho bài này, cơ chế đó bật lại khoảng **13 phút** sau khi bucket bị mở public, nên hãy làm bước tấn công 3.3 trong 10 phút đầu.
{{% /notice %}}
