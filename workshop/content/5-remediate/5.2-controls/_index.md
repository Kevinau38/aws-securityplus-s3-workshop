---
title : "Inspect the new controls"
weight : 2
chapter : false
pre : " <b> 5.2 </b> "
---

1. In the **S3** console, open the bucket and the **Permissions** tab again.
   - (1) **Block all public access** is now **On**.
   - (2) The bucket policy has a single statement, `DenyInsecureTransport`: it denies every `s3:*` action on the bucket and its objects when `aws:SecureTransport` is `false`, that is, for plain HTTP requests.

   ![Secure permissions](/images/5-remediate/5.2-s3-permissions-secure.png)

2. Open the **Properties** tab and scroll to **Default encryption**.
   - (1) **Encryption type**: **SSE-KMS**, with the workshop key. **Bucket Key** is enabled to reduce the number of calls to KMS.

   ![Default encryption](/images/5-remediate/5.2-s3-encryption.png)

3. Open the **AWS KMS** console, choose **Customer managed keys** and open the key with the alias `<OWNER>-securityplus-payroll`.
   - (1) The alias of the key.
   - (2) **Status**: Enabled. The key is a symmetric AES-256 key with automatic rotation; its material never leaves the KMS hardware security modules (FIPS 140-3 Level 3).

   ![KMS key](/images/5-remediate/5.2-kms-key.png)

{{% notice note %}}
The key policy delegates access to IAM in the same account. A user who has `s3:GetObject` **and** `kms:Decrypt` can still read the file in clear text, so encryption does not replace least privilege (**S2**).
{{% /notice %}}
