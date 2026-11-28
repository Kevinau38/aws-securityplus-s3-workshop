---
title : "AWS CloudTrail event history"
weight : 2
chapter : false
pre : " <b> 4.2 </b> "
---

CloudTrail **Event history** keeps 90 days of management events for free, even without a trail.

1. Open the **CloudTrail** console and choose **Event history**. Set **Lookup attributes** to **Resource name** and enter your bucket name.
   - (1) Four events describe the whole misconfiguration: `CreateBucket`, `PutBucketEncryption`, `PutBucketPublicAccessBlock` (Block Public Access turned off) and `PutBucketPolicy` (public policy attached), all by the same user within 15 seconds.

   ![Event history](/images/4-detect/4.2-cloudtrail-list.png)

2. Choose `PutBucketPolicy` to open the event record.
   - (1) **Event name**: `PutBucketPolicy`.
   - (2) **Source IP address**: `cloudformation.amazonaws.com`. The change was made through CloudFormation, so the template in Git tells you exactly what was changed and by which commit.

   ![Event details](/images/4-detect/4.2-cloudtrail-detail.png)

{{% notice tip %}}
In an investigation, these records answer the questions **who** (user identity), **what** (event name and request parameters), **when** (event time) and **from where** (source IP). Event history can lag a few minutes behind the action.
{{% /notice %}}
