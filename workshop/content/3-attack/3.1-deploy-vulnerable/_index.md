---
title : "Deploy in Vulnerable mode"
weight : 1
chapter : false
pre : " <b> 3.1 </b> "
---

1. Deploy the stack in `Vulnerable` mode. The script asks for confirmation; type `yes`:

   ```bash
   ./scripts/deploy.sh Vulnerable
   ```

   - (1) The command deploys `template.yaml` with `Mode=Vulnerable` and uploads the payroll file.
   - (2) The object is encrypted with the default **SSE-S3 (AES256)**. S3 decrypts it for anyone who is allowed to read it, including anonymous users.
   - (3) The stack output confirms `Mode = Vulnerable`.

   ![Deploy Vulnerable](/images/3-attack/3.1-deploy-vuln.png)

2. Open the **CloudFormation** console, select the stack `<OWNER>-securityplus-s3-workshop` and open the **Resources** tab.
   - (1) The stack has four resources: the bucket, the bucket policy, the KMS key and its alias. The KMS key is created in both modes, so switching mode never deletes it.

   ![Stack resources](/images/3-attack/3.1-cfn-resources.png)

3. Open the **Parameters** tab.
   - (1) `Mode` is `Vulnerable`.

   ![Stack parameters](/images/3-attack/3.1-cfn-params-vuln.png)

{{% notice info %}}
The bucket name ends with a random suffix taken from the stack ID, for example `kevin-securityplus-payroll-da8b49b0`. It is unique without exposing your account ID.
{{% /notice %}}
