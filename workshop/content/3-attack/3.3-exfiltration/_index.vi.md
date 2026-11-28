---
title : "Đánh cắp file bảng lương"
weight : 3
chapter : false
pre : " <b> 3.3 </b> "
---

Kẻ tấn công không có tài khoản AWS. Họ chỉ biết đường dẫn của object, ví dụ do link bị dán vào nhóm chat, nằm trong mã nguồn hoặc lấy được qua email phishing (**S8**, social engineering).

1. Chạy script tấn công. Script gửi một request HTTPS **ẩn danh** bằng `curl`, không có chữ ký nào:

   ```bash
   ./scripts/attack.sh
   ```

   - (1) S3 trả về **HTTP 200**.
   - (2) Toàn bộ file bảng lương hiện ra: họ tên, phòng ban, lương và số tài khoản ngân hàng.

   ![Tải file ẩn danh](/images/3-attack/3.3-attack-200.png)

Đây là **data exfiltration** (**S4**). Theo **CIA triad**, tính bí mật (Confidentiality) đã mất; theo **DAD triad**, đây là **Disclosure** (**S2**). Chỉ một dòng policy sai là đủ.
