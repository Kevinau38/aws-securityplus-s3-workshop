#!/usr/bin/env bash
# Xoa sach toan bo tai nguyen cua workshop.
source "$(dirname "$0")/common.sh"

BUCKET="$(stack_output BucketName 2>/dev/null || true)"

if [[ -n "$BUCKET" && "$BUCKET" != "None" ]]; then
  title "Xoa toan bo object trong s3://$BUCKET"
  "${AWS[@]}" s3 rm "s3://$BUCKET" --recursive || true
fi

title "Xoa stack $STACK_NAME"
"${AWS[@]}" cloudformation delete-stack --stack-name "$STACK_NAME"
"${AWS[@]}" cloudformation wait stack-delete-complete --stack-name "$STACK_NAME"
ok "Da xoa stack. KMS key se o trang thai 'Pending deletion' 7 ngay roi tu xoa."
