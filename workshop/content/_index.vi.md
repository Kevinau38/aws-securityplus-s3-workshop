---
title : "Từ Lỗ hổng đến Phòng thủ: CompTIA Security+ trên Amazon S3"
weight : 1
chapter : false
---

# Từ Lỗ hổng đến Phòng thủ: CompTIA Security+ trên Amazon S3

#### Tổng quan

Một nhân viên mới đưa file bảng lương của công ty lên Amazon S3 và mắc một lỗi cấu hình: bucket trở thành nơi ai trên internet cũng đọc được. Trong workshop này bạn tái hiện sự cố đó trên tài khoản AWS của mình và đi qua toàn bộ vòng đời:

- **Tấn công**: tải file bảng lương chỉ bằng một đường dẫn, không cần thông tin đăng nhập AWS.
- **Phát hiện**: tìm dấu vết trong **Amazon GuardDuty** và **AWS CloudTrail**.
- **Vá lỗ hổng**: bật **S3 Block Public Access** và gỡ bucket policy công khai.
- **Gia cố**: mã hóa dữ liệu bằng **AWS KMS (SSE-KMS)** và từ chối mọi request không dùng TLS.

Mỗi bước được gắn với một chủ đề trong kỳ thi **CompTIA Security+ (SY0-701)**.

#### Video demo

Toàn bộ bài lab được quay liền một lần (tiếng Việt, khoảng 10 phút):

{{< youtube GMAGoei5pEE >}}

#### Nội dung

1. [Giới thiệu](1-introduction/)
2. [Chuẩn bị](2-preparation/)
3. [Tấn công: bucket bị cấu hình sai](3-attack/)
4. [Phát hiện: GuardDuty và CloudTrail](4-detect/)
5. [Vá lỗ hổng và gia cố](5-remediate/)
6. [Kiểm chứng năm lớp bảo vệ](6-verify/)
7. [Dọn dẹp tài nguyên](7-cleanup/)

{{% notice warning %}}
Chế độ `Vulnerable` mở một bucket **công khai thật trên internet**. Workshop chỉ dùng **dữ liệu giả**. Chỉ để bucket ở chế độ này trong vài phút và chạy phần dọn dẹp ngay sau khi làm xong.
{{% /notice %}}

{{% notice info %}}
Toàn bộ hạ tầng nằm trong một template AWS CloudFormation. Mã nguồn trên GitHub: [Kevinau38/aws-securityplus-s3-workshop](https://github.com/Kevinau38/aws-securityplus-s3-workshop). Mọi bước trong hướng dẫn đã được chạy thật tại **Asia Pacific (Tokyo) ap-northeast-1** ngày 28/11/2026.
{{% /notice %}}
