#!/usr/bin/env bash
# Xem cac GuardDuty finding THAT lien quan den bucket cua workshop (Section 6 - Signs of Attacks).
# Luu y: finding co the mat vai phut moi xuat hien sau hanh dong.
source "$(dirname "$0")/common.sh"

BUCKET="$(stack_output BucketName)"
DETECTOR="$("${AWS[@]}" guardduty list-detectors --query 'DetectorIds[0]' --output text | tr -d '\r')"

title "GuardDuty findings cho bucket $BUCKET (detector $DETECTOR)"
IDS="$("${AWS[@]}" guardduty list-findings --detector-id "$DETECTOR" \
  --finding-criteria "{\"Criterion\":{\"resource.s3BucketDetails.name\":{\"Eq\":[\"$BUCKET\"]}}}" \
  --sort-criteria '{"AttributeName":"updatedAt","OrderBy":"DESC"}' \
  --query 'FindingIds' --output text | tr -d '\r')"

if [[ -z "$IDS" || "$IDS" == "None" ]]; then
  echo "Chua co finding nao. Doi vai phut roi chay lai."
  exit 0
fi

# shellcheck disable=SC2086
"${AWS[@]}" guardduty get-findings --detector-id "$DETECTOR" --finding-ids $IDS \
  --query 'Findings[].{Type:Type,Severity:Severity,Updated:UpdatedAt,Title:Title}' \
  --output table
