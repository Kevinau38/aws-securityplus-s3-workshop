---
title : "Preparation"
weight : 2
chapter : false
pre : " <b> 2. </b> "
---

In this part you open AWS CloudShell, download the workshop code and check that GuardDuty can see S3 events.

Requirements:

- An AWS account and permissions to create CloudFormation stacks, S3 buckets and KMS keys. The template creates **no IAM role**, so the AWS managed policy `PowerUserAccess` is enough.
- The Region **Asia Pacific (Tokyo) ap-northeast-1**. You can use another Region by setting the `REGION` variable.
- Optional but recommended: **Amazon GuardDuty** enabled in that Region, to see the detection step.
