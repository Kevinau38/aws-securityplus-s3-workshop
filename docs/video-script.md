# Kịch bản video demo (quay một lần, khoảng 10 phút)

**Tên video:** Từ Lỗ hổng đến Phòng thủ: Áp dụng CompTIA Security+ (SY0-701) để bảo vệ dữ liệu trên Amazon S3
**Ngôn ngữ:** Tiếng Việt · **Cách quay:** OBS Studio, quay liền một lần, không cắt ghép

Mỗi bước: **làm trước, nói sau**. Chữ in đậm là thuật ngữ Security+.

---

## Chuẩn bị (không quay)

| Việc | Ghi chú |
|---|---|
| Git Bash | Font 18. `cd` vào thư mục repo, `aws sso login --profile fcj-lab --use-device-code` |
| Deploy Vulnerable | `./scripts/deploy.sh Vulnerable`, gõ `yes`. Ghi lại giờ, copy tên bucket ở dòng `BucketName` |
| Chrome thường (zoom 125%) | Tab 1 GuardDuty → Findings, lọc theo hậu tố bucket · Tab 2 CloudTrail → Event history, Resource name = tên bucket · Tab 3 repo GitHub · Tab 4 trang hướng dẫn GitHub Pages |
| Chrome ẩn danh | Một tab trống (Ctrl+Shift+N) |
| VS Code | `template.yaml` ở đầu file, chữ to, Ctrl+B đóng thanh bên |
| Trình xem ảnh | `docs/architecture.png` toàn màn hình |
| OBS | Display Capture · Color Source màu đen che góc phải trên của console (tên tài khoản) · tắt Desktop Audio · tắt monitor Mic |
| Dọn màn hình | Focus assist, tắt Zalo / Teams / Outlook, `clear` Git Bash |

**Canh giờ (tính từ lúc deploy xong):**

- GuardDuty cần khoảng **5–7 phút** mới sinh finding.
- Tài khoản lab tự bật lại Block Public Access sau khoảng **13 phút** → bước tấn công (11–13) phải xong trước phút thứ 10.
- Vì vậy: chờ khoảng **3 phút** sau khi deploy rồi mới bấm Start Recording.
- Quay hỏng: dừng, chạy `./scripts/cleanup.sh`, deploy Vulnerable lại từ đầu (deploy đè lên stack cũ không mở public lại).

---

## Mở đầu

**1. Làm:** Start Recording, đếm thầm 2 giây. Màn hình là sơ đồ kiến trúc.
**Nói:** Dạ em chào anh, em là Đức Anh. Hôm nay em muốn demo cho anh một bài lab nhỏ em tự làm, về bảo mật dữ liệu trên Amazon S3. Thay vì ngồi trình bày lý thuyết Security+ bằng slide, em dựng hẳn một tình huống thật trên AWS để anh dễ hình dung.

**2. Làm:** Rê chuột theo Administrator → CloudShell → CloudFormation → S3.
**Nói:** Đây là sơ đồ tổng quan. Em chạy mấy script này, chạy trên CloudShell hay ngay trên máy em đều được. Script gọi CloudFormation để dựng một bucket S3, trong đó có file bảng lương.

**3. Làm:** Rê theo mũi tên đỏ nét đứt từ Hacker vào S3.
**Nói:** Đường màu đỏ này là hacker: một người ngoài internet, không có tài khoản gì hết, mà vẫn tải được file đó.

**4. Làm:** Rê qua CloudTrail → GuardDuty, rồi mũi tên xanh S3 → KMS.
**Nói:** Còn bên này là phần em phát hiện bằng CloudTrail với GuardDuty, rồi vá lại và mã hóa dữ liệu bằng KMS.

**5. Làm:** Chỉ vào biểu tượng CloudFormation.
**Nói:** Toàn bộ hạ tầng em viết bằng CloudFormation, nên ai cũng dựng lại được y như vầy.

## Bối cảnh

**6. Làm:** Mở VS Code (`template.yaml` ở đầu file).
**Nói:** Tình huống thế này anh: một bạn nhân viên mới cần đưa file bảng lương lên S3 cho một ứng dụng nội bộ.

**7. Làm:** Bôi đen `Mode:` và `AllowedValues: [Secure, Vulnerable]`.
**Nói:** Trong template em làm một công tắc tên là Mode. Để Vulnerable là cấu hình sai, để Secure là cấu hình đúng.

**8. Làm:** Ctrl+F `VULNERABLE-PublicReadGetObject`, Enter, Esc. Bôi đen `Principal: "*"`.
**Nói:** Lỗi nằm ngay đây: bucket policy để Principal là dấu sao, nghĩa là ai trên internet cũng đọc được file. Kèm theo đó là Block Public Access bị tắt luôn.

**9. Làm:** Giữ nguyên.
**Nói:** Theo Security+ thì đây là **Misconfiguration**, Section 5. Hậu quả là **Data Exfiltration**, tức dữ liệu bị lấy ra ngoài, Section 4. Nhìn theo **DAD Triad** ở Section 2 thì đây là **Disclosure**, mình mất **Confidentiality**. Còn hacker lấy link ở đâu? Có thể dò ra tên bucket, hoặc lừa nhân viên qua email phishing, cái đó là **Social Engineering**, Section 8.

**10. Làm:** Giữ nguyên.
**Nói:** Em nói trước là dữ liệu trong bài toàn là dữ liệu giả. Với lại cái chế độ lỗi này em đã deploy sẵn trước khi quay vài phút, vì GuardDuty cần chút thời gian mới báo, lát nữa anh sẽ thấy.

## Tấn công

**11. Làm:** Git Bash: `./scripts/attack.sh`, Enter.
**Nói:** Giờ em đóng vai hacker. Hacker không có tài khoản AWS, chỉ biết mỗi đường link tới file thôi.

**12. Làm:** Chỉ vào `HTTP status: 200`, rê qua bảng lương.
**Nói:** Đây, HTTP 200, tức là tải thành công. Cả bảng lương hiện ra luôn: tên, phòng ban, lương, số tài khoản.

**13. Làm:** Bôi đen đường link `https://…csv`. Chrome ẩn danh: Ctrl+L, Ctrl+V, Enter. Chỉ vào biểu tượng tải xuống.
**Nói:** Cho chắc ăn, em mở thử bằng trình duyệt ẩn danh, không đăng nhập gì hết… dán link vào… file tải về luôn. Chỉ một dòng cấu hình sai thôi là dữ liệu đã nằm ngoài internet rồi.

## Phát hiện

**14. Làm:** Git Bash: `clear`, rồi `./scripts/findings.sh`.
**Nói:** Câu hỏi tiếp theo là: công ty có biết chuyện này không? Phần này ứng với Section 6, **dấu hiệu tấn công**, và **detective control** ở Section 3.

> Nếu chưa có GuardDuty finding: nói "Cảnh báo GuardDuty chưa lên, em xem CloudTrail trước", làm bước 18, rồi chạy lại `findings.sh` và quay lại bước 15–17.

**15. Làm:** Chỉ vào 2 dòng GuardDuty, rồi bảng CloudTrail.
**Nói:** Script này lấy cảnh báo của GuardDuty với lịch sử của CloudTrail, lọc đúng cái bucket này.

**16. Làm:** Chrome tab 1 GuardDuty, bấm ↻, mở finding **High** "Public Anonymous Access". Chỉ vào tiêu đề, Type, Severity. Không cuộn xuống (tránh lộ Account ID).
**Nói:** Đây là cảnh báo thật của Amazon GuardDuty. Quan trọng nhất là cảnh báo mức High này: bucket đã bị cấp quyền truy cập ẩn danh qua bucket policy, đúng cái dòng Principal dấu sao lúc nãy.

**17. Làm:** Bấm finding **Low** "Block Public Access was disabled". Chỉ vào tiêu đề và Type.
**Nói:** Bên dưới còn một cảnh báo mức Low nữa là Block Public Access bị tắt. Mấy cảnh báo này hiện ra sau khoảng năm đến mười phút.

**18. Làm:** Tab 2 CloudTrail, bấm ↻. Chỉ vào `PutBucketPublicAccessBlock`, rồi `PutBucketPolicy`.
**Nói:** Còn CloudTrail thì ghi lại ai làm gì, lúc nào. Đây là lúc tắt Block Public Access, còn đây là lúc gắn policy public. Cùng một người, cách nhau có mấy giây.

**19. Làm:** Giữ nguyên.
**Nói:** Có một điều em thấy khi làm thật: GuardDuty báo về cấu hình, tức là chuyện bucket bị mở public. Còn từng lần hacker tải file thì nó không báo riêng. Với lại cảnh báo đến sau vài phút, có lần em chạy thử còn không thấy cảnh báo mức High này. Nên mình không thể chỉ trông vào một công cụ, phải có nhiều lớp.

## Vá lỗ hổng

**20. Làm:** VS Code: Ctrl+F `PublicAccessBlockConfiguration`, Enter, Esc.
**Nói:** Giờ em đổi vai, làm Security Engineer. Vẫn template đó, vẫn bucket đó, em chỉ chuyển Mode sang Secure.

**21. Làm:** Bôi đen 4 dòng `BlockPublicAcls: true` … `RestrictPublicBuckets: true`.
**Nói:** Lớp đầu tiên là Block Public Access, bật đủ cả bốn mục. Trong Security+ đây là **preventive control**, đồng thời là **technical control**, Section 3.

**22. Làm:** Git Bash: `clear`, rồi `./scripts/deploy.sh Secure`.
**Nói:** Em chạy deploy chế độ Secure. Cái này mất khoảng một phút, trong lúc chờ em nói qua chế độ Secure làm thêm gì.

**23. Làm:** Chờ.
**Nói:** Ngoài chặn public, Secure còn thêm hai lớp nữa. Một là bucket policy giờ từ chối mọi request không đi qua HTTPS. Hai là file được mã hóa bằng một khóa riêng trong AWS KMS, chứ không xài khóa mặc định nữa. Có một cái hay là KMS không nhận request ẩn danh, nên kể cả sau này có ai lỡ tay mở public lại, người ngoài vẫn không đọc được file. *(Nếu còn chờ:)* Script cũng tự upload lại file, vì đổi kiểu mã hóa của bucket thì file cũ không tự mã hóa lại đâu anh.

**24. Làm:** Khi hiện `[OK] Xong. Mode hien tai: Secure`, chỉ vào `aws:kms`.
**Nói:** Xong rồi. Anh thấy dòng này, file giờ được mã hóa bằng aws:kms.

**25. Làm:** `./scripts/attack.sh`, chỉ vào `HTTP status: 403`.
**Nói:** Giờ hacker thử lại đúng cái lệnh lúc nãy… 403, bị từ chối.

**26. Làm:** Chrome ẩn danh: Ctrl+L, Ctrl+V, Enter → `AccessDenied`.
**Nói:** Mở lại link trên trình duyệt ẩn danh… Access Denied. Lỗ hổng đã được chặn.

## Kiểm chứng

**27. Làm:** Git Bash: `clear`, rồi `./scripts/verify.sh`.
**Nói:** Em viết thêm một script kiểm tra cả năm lớp bảo vệ, để chắc là vừa chặn được người lạ, mà người có quyền vẫn dùng bình thường.

**28. Làm:** Chỉ vào `Ket qua: 5 dat / 0 khong dat`.
**Nói:** Năm đạt, không có mục nào trượt.

**29. Làm:** Chỉ vào mục 3.
**Nói:** Mục ba là dữ liệu lúc lưu trữ: mã hóa **SSE-KMS**, thuật toán đối xứng **AES-256**. Khóa nằm trong **HSM** đạt chuẩn **FIPS 140-3 Level 3**. Phần này là **Cryptography**, Section 7.

**30. Làm:** Chỉ vào mục 4.
**Nói:** Mục bốn: người dùng hợp lệ tải file qua HTTPS thì vẫn được.

**31. Làm:** Chỉ vào mục 5.
**Nói:** Mục năm: cũng đường link đó mà đổi sang HTTP là bị từ chối liền, vì dữ liệu truyền đi bắt buộc phải qua **TLS**.

**32. Làm:** Giữ nguyên.
**Nói:** Nhiều lớp chồng lên nhau như vầy, Security+ gọi là **Defense in Depth**.

## Kết luận

**33. Làm:** Mở lại sơ đồ, rê qua dòng chữ xanh "Secure mode" ở cuối.
**Nói:** Tóm lại, chỉ từ một lỗi cấu hình mà bài lab đi qua bảy section của Security+: **CIA** với **DAD**, các loại biện pháp kiểm soát, mối đe dọa, lỗ hổng, dấu hiệu tấn công, mã hóa, và social engineering.

**34. Làm:** Chrome tab 3 GitHub, cuộn qua README.
**Nói:** Code em để hết trên GitHub, mặc định là chạy chế độ an toàn.

**35. Làm:** Tab 4 trang hướng dẫn, bấm 1–2 chương.
**Nói:** Em cũng làm thêm trang hướng dẫn từng bước, có cả tiếng Việt lẫn tiếng Anh, ảnh chụp từ lần chạy thật, nên anh hay ai trong team cũng tự làm lại được.

**36. Làm:** Git Bash: `clear`, rồi `./scripts/cleanup.sh`.
**Nói:** Cuối cùng em dọn tài nguyên. Trong lúc chờ, em đề xuất một checklist nhỏ cho mọi bucket chứa dữ liệu nhạy cảm: một là bật Block Public Access, hai là mã hóa bằng SSE-KMS, ba là bắt buộc HTTPS. Còn môi trường production thì nên bật thêm AWS Config để theo dõi liên tục, có sai sót là biết ngay.

**37. Làm:** Khi hiện `[OK] Da xoa stack`, mở lại sơ đồ.
**Nói:** Xong rồi, tài nguyên đã xóa sạch. Em cảm ơn anh đã xem ạ.

**38. Làm:** Đếm thầm 2 giây, Stop Recording.
