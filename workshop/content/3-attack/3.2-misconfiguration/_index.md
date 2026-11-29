---
title : "Find the misconfiguration"
weight : 2
chapter : false
pre : " <b> 3.2 </b> "
---

1. Open the **Amazon S3** console, choose the bucket `<OWNER>-securityplus-payroll-<suffix>` and open the **Permissions** tab.
   - (1) **Block all public access** is **Off**. This is the first mistake: the safety net that normally blocks public policies is removed.
   - (2) The bucket policy statement `VULNERABLE-PublicReadGetObject` allows `s3:GetObject` for `"Principal": "*"`, which means anyone on the internet. This is the second mistake.

   ![Public bucket](/images/3-attack/3.2-s3-permissions-vuln.png)

The policy written by the "new employee" in `template.yaml`:

```json
{
  "Sid": "VULNERABLE-PublicReadGetObject",
  "Effect": "Allow",
  "Principal": "*",
  "Action": "s3:GetObject",
  "Resource": "arn:aws:s3:::<bucket>/*"
}
```

{{% notice warning %}}
If **Block Public Access** is turned on at the **account** level, the bucket cannot become public and the attack in the next step returns 403. That is the safe behavior. Do not turn the account setting off just for this lab, especially in a shared account.

Some managed accounts also run an automated control that turns Block Public Access back on. In the lab account used for this guide, it did so about **13 minutes** after the bucket became public, so run the attack of step 3.3 within the first 10 minutes.
{{% /notice %}}
