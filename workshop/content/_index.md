---
title : "From Vulnerability to Defense: CompTIA Security+ on Amazon S3"
weight : 1
chapter : false
---

# From Vulnerability to Defense: CompTIA Security+ on Amazon S3

#### Overview

A new employee uploads the company payroll file to Amazon S3 and makes one configuration mistake: the bucket becomes readable by anyone on the internet. In this workshop you reproduce that incident in your own AWS account and walk through the full life cycle:

- **Attack**: download the payroll file with a plain URL, without any AWS credentials.
- **Detect**: find the traces in **Amazon GuardDuty** and **AWS CloudTrail**.
- **Remediate**: turn on **S3 Block Public Access** and remove the public bucket policy.
- **Harden**: encrypt the data with **AWS KMS (SSE-KMS)** and reject every request that does not use TLS.

Every step is mapped to a topic of the **CompTIA Security+ (SY0-701)** exam.

#### Video demo

The whole lab recorded in one take (Vietnamese, about 10 minutes):

{{< youtube GMAGoei5pEE >}}

#### Content

1. [Introduction](1-introduction/)
2. [Preparation](2-preparation/)
3. [Attack: the misconfigured bucket](3-attack/)
4. [Detect: GuardDuty and CloudTrail](4-detect/)
5. [Remediate and harden](5-remediate/)
6. [Verify the five layers of protection](6-verify/)
7. [Clean up](7-cleanup/)

{{% notice warning %}}
The `Vulnerable` mode makes a real bucket **public on the internet**. The workshop only uses **fake data**. Keep the bucket in this mode for a few minutes only and run the clean-up part right after the lab.
{{% /notice %}}

{{% notice info %}}
All infrastructure is defined in one AWS CloudFormation template. The source code is on GitHub: [Kevinau38/aws-securityplus-s3-workshop](https://github.com/Kevinau38/aws-securityplus-s3-workshop). Every step in this guide was run in **Asia Pacific (Tokyo) ap-northeast-1** on 28/11/2026.
{{% /notice %}}
