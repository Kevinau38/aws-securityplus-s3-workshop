---
title : "Attack again"
weight : 3
chapter : false
pre : " <b> 5.3 </b> "
---

1. Run the same attack as in step 3.3:

   ```bash
   ./scripts/attack.sh
   ```

   - (1) S3 answers **HTTP 403**.
   - (2) The body is `AccessDenied`: the attacker gets nothing, although the URL did not change.

   ![Attack blocked](/images/5-remediate/5.3-attack-403.png)

The request is now refused by several independent layers: Block Public Access ignores any public policy, there is no `Allow` for anonymous users, and the object is encrypted with a KMS key that anonymous callers cannot use.
