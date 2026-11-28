---
title : "Kiểm tra GuardDuty S3 Protection"
weight : 2
chapter : false
pre : " <b> 2.2 </b> "
---

GuardDuty chỉ sinh finding cho S3 khi detector đang bật và tính năng **S3 Protection** (`S3_DATA_EVENTS`) đang bật. Kiểm tra cả hai giá trị:

```bash
D=$(aws guardduty list-detectors --query 'DetectorIds[0]' --output text)
aws guardduty get-detector --detector-id $D \
  --query "{Status:Status, S3Protection:Features[?Name=='S3_DATA_EVENTS'].Status | [0]}" --output table
```

- (1) Cả `Status` và `S3Protection` đều là `ENABLED`.

![Trạng thái GuardDuty](/images/2-preparation/2.2-guardduty.png)

{{% notice note %}}
Nếu lệnh đầu tiên trả về `None` thì GuardDuty chưa bật trong Region này. Bạn vẫn làm được toàn bộ workshop: chỉ phần GuardDuty ở mục 4 sẽ trống, còn CloudTrail vẫn cho thấy ai đã sửa bucket. Trong tài khoản dùng chung, đừng tự bật hay sửa GuardDuty; hãy hỏi người quản lý tài khoản.
{{% /notice %}}
