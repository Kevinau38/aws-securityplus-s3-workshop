#!/usr/bin/env bash
# Dung / cap nhat stack va upload file du lieu gia.
#   ./scripts/deploy.sh Secure       (mac dinh)
#   ./scripts/deploy.sh Vulnerable   (chi de demo, xoa ngay sau khi quay)
source "$(dirname "$0")/common.sh"

MODE="${1:-Secure}"
if [[ "$MODE" != "Secure" && "$MODE" != "Vulnerable" ]]; then
  bad "Mode phai la Secure hoac Vulnerable"; exit 1
fi

if [[ "$MODE" == "Vulnerable" ]]; then
  bad "CANH BAO: Mode=Vulnerable se mo PUBLIC bucket tren internet."
  bad "Chi dung du lieu GIA va chay ./scripts/cleanup.sh ngay sau khi quay xong."
  read -r -p "Go 'yes' de tiep tuc: " confirm
  [[ "$confirm" == "yes" ]] || { echo "Da huy."; exit 1; }
fi

title "Deploy stack $STACK_NAME (Mode=$MODE, region=$REGION)"
"${AWS[@]}" cloudformation deploy \
  --template-file "$ROOT_DIR/template.yaml" \
  --stack-name "$STACK_NAME" \
  --parameter-overrides "Mode=$MODE" "Owner=$OWNER" \
  --tags "Owner=$OWNER" "Purpose=SecurityPlus-Workshop" \
  --no-fail-on-empty-changeset

BUCKET="$(stack_output BucketName)"

# Upload lai file moi lan deploy: doi default encryption KHONG ma hoa lai object cu,
# nen phai ghi lai object de no duoc ma hoa theo cau hinh hien tai (SSE-S3 hoac SSE-KMS).
title "Upload du lieu gia len s3://$BUCKET/$OBJECT_KEY"
"${AWS[@]}" s3 cp "$ROOT_DIR/data/$OBJECT_KEY" "s3://$BUCKET/$OBJECT_KEY"

title "Kieu ma hoa hien tai cua object"
"${AWS[@]}" s3api head-object --bucket "$BUCKET" --key "$OBJECT_KEY" \
  --query "{ServerSideEncryption:ServerSideEncryption,KMSKey:SSEKMSKeyId,BucketKey:BucketKeyEnabled}" \
  --output table | mask_account

title "Outputs"
"${AWS[@]}" cloudformation describe-stacks --stack-name "$STACK_NAME" \
  --query "Stacks[0].Outputs" --output table | mask_account
ok "Xong. Mode hien tai: $MODE"
