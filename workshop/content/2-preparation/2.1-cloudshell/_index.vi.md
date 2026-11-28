---
title : "Mở CloudShell và tải mã nguồn"
weight : 1
chapter : false
pre : " <b> 2.1 </b> "
---

1. Đăng nhập AWS console, chuyển sang Region **Asia Pacific (Tokyo)** và mở **CloudShell** từ biểu tượng trên thanh điều hướng.

2. Tải repository và đặt các biến mà script sử dụng:

   ```bash
   git clone https://github.com/Kevinau38/aws-securityplus-s3-workshop.git
   cd aws-securityplus-s3-workshop
   export PROFILE=          # để trống: CloudShell đã dùng sẵn quyền của console
   export OWNER=yourname    # chữ thường, 3-20 ký tự; dùng để đặt tên stack và bucket
   ls -R
   ```

   - (1) `git clone` tải repository về.
   - (2) Thư mục `scripts` chứa sáu script dùng trong workshop.

   ![Tải repository](/images/2-preparation/2.1-clone.png)

| Script | Chức năng |
|---|---|
| `deploy.sh Secure` / `deploy.sh Vulnerable` | Tạo hoặc cập nhật stack, sau đó upload lại file bảng lương giả |
| `attack.sh` | Đóng vai kẻ tấn công: tải file bằng request HTTPS ẩn danh |
| `findings.sh` | Liệt kê GuardDuty finding và CloudTrail event của bucket |
| `verify.sh` | Kiểm tra năm lớp bảo vệ của chế độ `Secure` |
| `cleanup.sh` | Xóa object trong bucket và xóa stack |

{{% notice tip %}}
Trên máy của bạn (Linux, macOS, Git Bash hoặc WSL) có thể chạy các script này với một AWS CLI profile, ví dụ `PROFILE=my-profile ./scripts/deploy.sh Secure`. Nếu CloudShell khởi động lại, chạy `cd ~/aws-securityplus-s3-workshop` và hai lệnh `export` ở trên một lần nữa.
{{% /notice %}}
