#!/usr/bin/env bash
# Dong vai HACKER: khong co tai khoan AWS, chi biet URL cua file.
# Moi request o day deu la ANONYMOUS (khong ky bang credential).
source "$(dirname "$0")/common.sh"

URL_HTTPS="$(stack_output ObjectUrlHttps)"

title "Hacker tai file bang URL cong khai (anonymous, HTTPS)"
echo "URL: $URL_HTTPS"
CODE="$(curl -s -o /tmp/stolen.csv -w '%{http_code}' "$URL_HTTPS" || true)"
echo "HTTP status: $CODE"

if [[ "$CODE" == "200" ]]; then
  bad "Hacker DA TAI DUOC du lieu luong (Data Exfiltration):"
  echo "------------------------------------------------------------"
  cat /tmp/stolen.csv
  echo "------------------------------------------------------------"
else
  ok "Hacker bi chan (HTTP $CODE). Noi dung phan hoi:"
  cat /tmp/stolen.csv; echo
fi
rm -f /tmp/stolen.csv
