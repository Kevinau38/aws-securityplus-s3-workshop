---
title : "Remediate and Harden"
weight : 5
chapter : false
pre : " <b> 5. </b> "
---

In this part you redeploy the same bucket in `Secure` mode. One stack update applies three controls at once:

- **Block Public Access** with all four settings on: a preventive control that blocks public ACLs and public policies.
- A bucket policy that **denies every request without TLS** (`aws:SecureTransport = false`): protection of data in transit.
- **SSE-KMS** with a customer managed key: protection of data at rest. KMS does not accept anonymous requests, so even a public URL cannot decrypt the object.

Security+ topics: **S3** preventive and technical controls, **S2** least privilege, **S7** symmetric encryption, HSM and TLS.
