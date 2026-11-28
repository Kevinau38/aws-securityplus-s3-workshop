---
title : "Clean Up"
weight : 7
chapter : false
pre : " <b> 7. </b> "
---

1. Delete all workshop resources with one command:

   ```bash
   ./scripts/cleanup.sh
   ```

   - (1) The script empties the bucket, deletes the stack and waits until the deletion is complete.

   ![Clean up](/images/7-cleanup/7-cleanup.png)

2. Check that nothing is left (replace the bucket name and key ID with the values from your stack outputs):

   ```bash
   aws cloudformation describe-stacks --stack-name $OWNER-securityplus-s3-workshop 2>&1 | tail -1
   aws s3api head-bucket --bucket <bucket-name> 2>&1 | tail -1
   aws kms describe-key --key-id <key-id> --query KeyMetadata.[KeyState,DeletionDate] --output text
   aws kms list-aliases --query "Aliases[?AliasName=='alias/${OWNER}-securityplus-payroll'] | length(@)"
   ```

   - (1) The stack **does not exist**, the bucket returns **404 Not Found**, the key is in **PendingDeletion** with a deletion date 7 days later, and the alias is gone (`0`).

   ![Clean-up verification](/images/7-cleanup/7-verify-clean.png)

3. Remove the local copy of the repository from CloudShell:

   ```bash
   cd ~ && rm -rf aws-securityplus-s3-workshop
   ```

{{% notice info %}}
The GuardDuty finding stays in the **Findings** list until it is archived or expires. It no longer points to an existing resource and does not create any cost.
{{% /notice %}}
