---
title : "Check GuardDuty S3 Protection"
weight : 2
chapter : false
pre : " <b> 2.2 </b> "
---

GuardDuty only raises S3 findings when the detector is enabled and the **S3 Protection** feature (`S3_DATA_EVENTS`) is on. Check both values:

```bash
D=$(aws guardduty list-detectors --query 'DetectorIds[0]' --output text)
aws guardduty get-detector --detector-id $D \
  --query "{Status:Status, S3Protection:Features[?Name=='S3_DATA_EVENTS'].Status | [0]}" --output table
```

- (1) Both `Status` and `S3Protection` are `ENABLED`.

![GuardDuty status](/images/2-preparation/2.2-guardduty.png)

{{% notice note %}}
If the first command returns `None`, GuardDuty is not enabled in this Region. You can still do the whole workshop: only the GuardDuty part of section 4 will be empty, and CloudTrail still shows who changed the bucket. In a shared account, do not enable or change GuardDuty yourself; ask the account owner.
{{% /notice %}}
