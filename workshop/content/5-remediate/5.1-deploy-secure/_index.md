---
title : "Deploy in Secure mode"
weight : 1
chapter : false
pre : " <b> 5.1 </b> "
---

1. Switch the stack back to `Secure` mode:

   ```bash
   ./scripts/deploy.sh Secure
   ```

   - (1) CloudFormation updates the same bucket with `Mode=Secure`.
   - (2) The script uploads the file again and it is now encrypted with **`aws:kms`**, using the workshop KMS key.
   - (3) The stack output confirms `Mode = Secure`.

   ![Deploy Secure](/images/5-remediate/5.1-deploy-secure.png)

{{% notice info %}}
Changing the default encryption of a bucket does **not** re-encrypt the objects that are already stored. That is why `deploy.sh` uploads the file again after every deployment. In production you would re-encrypt existing objects with S3 Batch Operations or a copy in place.
{{% /notice %}}
