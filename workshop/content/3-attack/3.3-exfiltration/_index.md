---
title : "Steal the payroll file"
weight : 3
chapter : false
pre : " <b> 3.3 </b> "
---

The attacker has no AWS account. They only know the object URL, for example because it was pasted in a chat, found in source code or obtained through a phishing email (**S8**, social engineering).

1. Run the attack script. It sends an **anonymous** HTTPS request with `curl`, without any signature:

   ```bash
   ./scripts/attack.sh
   ```

   - (1) S3 answers **HTTP 200**.
   - (2) The whole payroll file is printed: names, departments, salaries and bank account numbers.

   ![Anonymous download](/images/3-attack/3.3-attack-200.png)

This is **data exfiltration** (**S4**). In terms of the **CIA triad**, confidentiality is lost; in the **DAD triad**, this is **disclosure** (**S2**). One wrong policy line was enough.
