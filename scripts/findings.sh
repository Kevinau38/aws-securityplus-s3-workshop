#!/usr/bin/env bash
# Xem dau vet THAT lien quan den bucket cua workshop (Section 6 - Signs of Attacks):
#  - GuardDuty finding
#  - CloudTrail Event history (ai da sua policy / Block Public Access)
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
  echo "Chua co GuardDuty finding nao. Doi vai phut roi chay lai."
else
  # shellcheck disable=SC2086
  "${AWS[@]}" guardduty get-findings --detector-id "$DETECTOR" --finding-ids $IDS \
    --query 'Findings[].{Type:Type,Severity:Severity,Updated:UpdatedAt,Title:Title}' \
    --output table
fi

title "CloudTrail Event history - ai da thay doi cau hinh bucket (management events)"
echo "(Event history co the tre vai phut so voi thoi diem thao tac)"
"${AWS[@]}" cloudtrail lookup-events \
  --lookup-attributes "AttributeKey=ResourceName,AttributeValue=$BUCKET" \
  --max-results 20 \
  --query 'Events[].{Time:EventTime,Event:EventName,User:Username}' \
  --output table
