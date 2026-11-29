---
title : "Amazon GuardDuty finding"
weight : 1
chapter : false
pre : " <b> 4.1 </b> "
---

GuardDuty needs a few minutes to produce a finding. In the test runs for this guide, findings were created about **5 to 7 minutes** after the deployment of step 3.1.

1. Run the findings script. It filters GuardDuty findings on the bucket name and also lists the CloudTrail events of the bucket:

   ```bash
   ./scripts/findings.sh
   ```

   - (1) GuardDuty reports `Policy:S3/BucketBlockPublicAccessDisabled` with severity **2.0 (Low)**. Depending on the run, a second finding `Policy:S3/BucketAnonymousAccessGranted` with severity **High** also appears: it comes from the `PutBucketPolicy` call that granted access to `"Principal": "*"`.
   - (2) CloudTrail shows the API calls made on the bucket: `CreateBucket`, `PutBucketEncryption`, `PutBucketPublicAccessBlock` and `PutBucketPolicy`.

   ![Findings script](/images/4-detect/4.1-findings-cli.png)

   If you see `Chua co GuardDuty finding nao` (no finding yet), wait 5 minutes and run the script again.

2. Open the **GuardDuty** console, choose **Findings** and open the finding about your bucket.
   - (1) The title names the bucket whose Block Public Access was disabled.
   - (2) **Type**: `Policy:S3/BucketBlockPublicAccessDisabled`.
   - (3) **Created at**: about five minutes after the change. The **Resource affected** section also shows which role made the call.

   ![GuardDuty finding](/images/4-detect/4.1-guardduty-finding.png)

{{% notice note %}}
GuardDuty reports **configuration changes**, a few minutes late, and not always the same set of findings: in the run of 28/11 only the Low finding appeared during about one hour, while in the run of 29/11 the High finding `BucketAnonymousAccessGranted` appeared about 7 minutes after the change. In no run did GuardDuty raise a separate finding for each anonymous download. A single detection tool does not see everything, which is why production accounts combine GuardDuty with CloudTrail, AWS Config rules (for example `s3-bucket-public-read-prohibited`) and IAM Access Analyzer: **defense in depth**.
{{% /notice %}}
