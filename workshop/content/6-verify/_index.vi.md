---
title : "Kiểm chứng năm lớp bảo vệ"
weight : 6
chapter : false
pre : " <b> 6. </b> "
---

`verify.sh` tự động kiểm tra từng biện pháp, kể cả đường truy cập hợp lệ, để chắc chắn bucket vừa được bảo vệ **vừa** vẫn dùng được.

```bash
./scripts/verify.sh
```

| # | Kiểm tra | Kỳ vọng |
|---|---|---|
| 1 | Bốn thiết lập Block Public Access | `True True True True` |
| 2 | Tải file ẩn danh qua HTTPS | **403** |
| 3 | Kiểu mã hóa của object | `aws:kms` |
| 4 | Người dùng hợp lệ với **presigned URL qua HTTPS** | **200** |
| 5 | Cùng presigned URL đó nhưng qua **HTTP** | **403** (`aws:SecureTransport = false`) |

- (1) Kết quả: **5 đạt / 0 không đạt**.

![Kiểm chứng](/images/6-verify/6-verify.png)

Kiểm tra số 4 quan trọng không kém các mục khác: biện pháp bảo vệ mà chặn luôn người dùng hợp lệ là biện pháp hỏng. Kiểm tra số 5 cho thấy chữ ký hợp lệ vẫn chưa đủ nếu kết nối không được mã hóa.
