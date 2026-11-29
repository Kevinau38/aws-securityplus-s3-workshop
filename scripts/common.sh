#!/usr/bin/env bash
# Cau hinh chung cho cac script. Co the ghi de bang bien moi truong.
#   PROFILE=fcj-lab REGION=ap-northeast-1 OWNER=kevin ./scripts/deploy.sh Secure
set -euo pipefail
# shellcheck disable=SC2034  # cac bien duoc dung boi script source file nay
# Luu y: aws.exe tren Windows (Git Bash) in ra CRLF, nen moi gia tri doc vao bien deu phai bo \r.

PROFILE="${PROFILE-fcj-lab}"   # dat PROFILE= (rong) khi chay trong AWS CloudShell
REGION="${REGION:-ap-northeast-1}"
OWNER="${OWNER:-kevin}"
STACK_NAME="${STACK_NAME:-${OWNER}-securityplus-s3-workshop}"
OBJECT_KEY="danh-sach-luong-2026.csv"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AWS=(aws --region "$REGION")
if [[ -n "$PROFILE" ]]; then AWS+=(--profile "$PROFILE"); fi

stack_output() {
  "${AWS[@]}" cloudformation describe-stacks --stack-name "$STACK_NAME" \
    --query "Stacks[0].Outputs[?OutputKey=='$1'].OutputValue" --output text | tr -d '\r'
}

# Che Account ID (12 chu so) khi in ra man hinh, an toan de quay video / chup anh
mask_account() { sed -E 's/[0-9]{12}/************/g'; }

title() { printf '\n\033[1;36m==== %s ====\033[0m\n' "$1"; }
ok()    { printf '\033[1;32m[OK]\033[0m %s\n' "$1"; }
bad()   { printf '\033[1;31m[!!]\033[0m %s\n' "$1"; }
