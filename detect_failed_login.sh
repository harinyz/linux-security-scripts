#!/bin/bash
LOG_FILE="sample_auth.log"

echo "=== [보안 점검] SSH 로그인 실패 기록 탐지 ==="
grep "Failed password" "$LOG_FILE"

COUNT=$(grep -c "Failed password" "$LOG_FILE")
echo "---------------------------------------------"
echo "총 탐지된 로그인 실패 횟수: ${COUNT}건"
