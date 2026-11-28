---
title : "Open CloudShell and get the code"
weight : 1
chapter : false
pre : " <b> 2.1 </b> "
---

1. Sign in to the AWS console, switch to the Region **Asia Pacific (Tokyo)** and open **CloudShell** from the icon on the navigation bar.

2. Download the repository and set the variables used by the scripts:

   ```bash
   git clone https://github.com/Kevinau38/aws-securityplus-s3-workshop.git
   cd aws-securityplus-s3-workshop
   export PROFILE=          # empty: CloudShell already uses your console credentials
   export OWNER=yourname    # lowercase, 3-20 characters; used in the stack and bucket names
   ls -R
   ```

   - (1) `git clone` downloads the repository.
   - (2) The `scripts` folder holds the six scripts used in this workshop.

   ![Clone the repository](/images/2-preparation/2.1-clone.png)

| Script | Purpose |
|---|---|
| `deploy.sh Secure` / `deploy.sh Vulnerable` | Creates or updates the stack, then uploads the fake payroll file again |
| `attack.sh` | Plays the attacker: downloads the file with an anonymous HTTPS request |
| `findings.sh` | Lists the GuardDuty findings and the CloudTrail events of the bucket |
| `verify.sh` | Checks the five layers of protection of `Secure` mode |
| `cleanup.sh` | Empties the bucket and deletes the stack |

{{% notice tip %}}
On your own computer (Linux, macOS, Git Bash or WSL) you can run the same scripts with an AWS CLI profile, for example `PROFILE=my-profile ./scripts/deploy.sh Secure`. If CloudShell restarts, run `cd ~/aws-securityplus-s3-workshop` and the two `export` commands again.
{{% /notice %}}
