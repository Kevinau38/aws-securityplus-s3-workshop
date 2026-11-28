#!/usr/bin/env bash
# Kiem tra cac bien phap bao ve sau khi chuyen sang Mode=Secure.
source "$(dirname "$0")/common.sh"

BUCKET="$(stack_output BucketName)"
URL_HTTPS="$(stack_output ObjectUrlHttps)"
PASS=0; FAIL=0
check() { if [[ "$2" == "$3" ]]; then ok "$1 (ky vong $3, thuc te $2)"; PASS=$((PASS+1)); else bad "$1 (ky vong $3, thuc te $2)"; FAIL=$((FAIL+1)); fi; }

title "1. Preventive control - Block Public Access"
BPA="$("${AWS[@]}" s3api get-public-access-block --bucket "$BUCKET" \
  --query "PublicAccessBlockConfiguration.[BlockPublicAcls,IgnorePublicAcls,BlockPublicPolicy,RestrictPublicBuckets]" \
  --output text | tr -d '\r' | tr '\t' ' ')"
check "Ca 4 thiet lap Block Public Access deu bat" "$BPA" "True True True True"

title "2. Hacker (anonymous, HTTPS) thu tai file"
CODE="$(curl -s -o /dev/null -w '%{http_code}' "$URL_HTTPS" || true)"
check "Truy cap an danh bi tu choi" "$CODE" "403"

title "3. Data at rest - SSE-KMS (Section 7)"
SSE="$("${AWS[@]}" s3api head-object --bucket "$BUCKET" --key "$OBJECT_KEY" --query ServerSideEncryption --output text | tr -d '\r')"
check "Object duoc ma hoa bang KMS" "$SSE" "aws:kms"

title "4. Nguoi dung hop le (presigned URL, HTTPS)"
PRESIGNED="$("${AWS[@]}" s3 presign "s3://$BUCKET/$OBJECT_KEY" --expires-in 300 | tr -d '\r')"
CODE="$(curl -s -o /dev/null -w '%{http_code}' "$PRESIGNED" || true)"
check "Nguoi co quyen van doc duoc qua HTTPS" "$CODE" "200"

title "5. Data in transit - cung presigned URL nhung doi sang HTTP"
PRESIGNED_HTTP="${PRESIGNED/https:/http:}"
CODE="$(curl -s -o /dev/null -w '%{http_code}' "$PRESIGNED_HTTP" || true)"
check "Request khong dung TLS bi tu choi (aws:SecureTransport=false)" "$CODE" "403"

title "Ket qua: $PASS dat / $FAIL khong dat"
if [[ "$FAIL" -eq 0 ]]; then
  ok "Tat ca bien phap bao ve hoat dong dung."
else
  bad "Co bien phap chua dat, kiem tra lai Mode cua stack."; exit 1
fi
