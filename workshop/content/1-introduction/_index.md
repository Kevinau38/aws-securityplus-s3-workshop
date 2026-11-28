---
title : "Introduction"
weight : 1
chapter : false
pre : " <b> 1. </b> "
---

#### Scenario

The HR team needs the 2026 payroll file `danh-sach-luong-2026.csv` for an internal application. A new employee creates an S3 bucket, turns off **Block Public Access** and writes a bucket policy with `"Principal": "*"`. Anyone who learns the URL can now download every salary and bank account number. All names and numbers in this workshop are fake.

#### Architecture

![Architecture](/images/1-introduction/architecture.png)

- **AWS CloudShell** runs the scripts of the repository. You do not need to install anything on your computer.
- **AWS CloudFormation** deploys `template.yaml`. The parameter `Mode` switches the same bucket between `Vulnerable` and `Secure`.
- **Amazon S3** stores the payroll file.
- **AWS KMS** provides a customer managed key for SSE-KMS in `Secure` mode.
- **AWS CloudTrail** records every configuration change of the bucket (management events).
- **Amazon GuardDuty** analyzes these events and raises a finding when Block Public Access is disabled.

| Mode | Block Public Access | Bucket policy | Object encryption |
|---|---|---|---|
| `Vulnerable` | Off | Allows **anyone** `s3:GetObject` | SSE-S3 (AES256) |
| `Secure` (default) | All four settings on | **Denies** every request with `aws:SecureTransport = false` | **SSE-KMS** with a dedicated KMS key |

#### Mapping to CompTIA Security+ (SY0-701)

| Step | On AWS | Security+ topic |
|---|---|---|
| Context | Payroll data leaks to the internet | **S2**: CIA triad (Confidentiality), DAD triad (Disclosure) · **S4**: threat motivation, data exfiltration |
| 3. Attack | Public bucket, file downloaded with a URL and no credentials | **S5**: misconfiguration · **S8**: social engineering (how an attacker learns the URL) |
| 4. Detect | GuardDuty finding `Policy:S3/BucketBlockPublicAccessDisabled`, CloudTrail event history | **S6**: indicators of malicious activity · **S3**: detective control |
| 5. Remediate | Block Public Access on, public policy removed | **S3**: preventive and technical controls · **S2**: least privilege |
| 5. Harden | SSE-KMS (AES-256, keys protected by FIPS 140-3 Level 3 HSMs) and TLS only | **S7**: symmetric encryption, HSM, TLS, data at rest and in transit |
| Overall | Several independent layers | **S3**: defense in depth |

#### Time and cost

- About **45 minutes**, including about 10 minutes of waiting for GuardDuty.
- S3 and KMS cost a few cents for this lab. After clean-up the KMS key stays in *Pending deletion* for 7 days and is then deleted. GuardDuty is billed according to your account's own configuration.
