---
title : "CloudTrail Event history"
weight : 2
chapter : false
pre : " <b> 4.2 </b> "
---

CloudTrail **Event history** lưu miễn phí 90 ngày management event, kể cả khi chưa tạo trail.

1. Mở console **CloudTrail** và chọn **Event history**. Đặt **Lookup attributes** là **Resource name** và nhập tên bucket của bạn.
   - (1) Bốn sự kiện mô tả toàn bộ lỗi cấu hình: `CreateBucket`, `PutBucketEncryption`, `PutBucketPublicAccessBlock` (tắt Block Public Access) và `PutBucketPolicy` (gắn policy công khai), cùng một user, trong vòng 15 giây.

   ![Event history](/images/4-detect/4.2-cloudtrail-list.png)

2. Chọn `PutBucketPolicy` để mở chi tiết sự kiện.
   - (1) **Event name**: `PutBucketPolicy`.
   - (2) **Source IP address**: `cloudformation.amazonaws.com`. Thay đổi được thực hiện qua CloudFormation, nên template trong Git cho biết chính xác đã đổi gì và ở commit nào.

   ![Chi tiết sự kiện](/images/4-detect/4.2-cloudtrail-detail.png)

{{% notice tip %}}
Khi điều tra, các bản ghi này trả lời được **ai** (user identity), **làm gì** (event name và request parameters), **khi nào** (event time) và **từ đâu** (source IP). Event history có thể chậm vài phút so với thao tác thực tế.
{{% /notice %}}
