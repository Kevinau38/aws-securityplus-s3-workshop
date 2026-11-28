---
title : "Verify the Five Layers"
weight : 6
chapter : false
pre : " <b> 6. </b> "
---

`verify.sh` tests every control automatically, including the legitimate access path, so you know the bucket is protected **and** still usable.

```bash
./scripts/verify.sh
```

| # | Check | Expected |
|---|---|---|
| 1 | The four Block Public Access settings | `True True True True` |
| 2 | Anonymous HTTPS download | **403** |
| 3 | Server-side encryption of the object | `aws:kms` |
| 4 | Legitimate user with a **presigned URL over HTTPS** | **200** |
| 5 | The same presigned URL over **HTTP** | **403** (`aws:SecureTransport = false`) |

- (1) Result: **5 passed / 0 failed**.

![Verify](/images/6-verify/6-verify.png)

Check 4 matters as much as the others: a security control that also blocks legitimate users is a broken control. Check 5 shows that a valid signature is not enough when the connection is not encrypted.
