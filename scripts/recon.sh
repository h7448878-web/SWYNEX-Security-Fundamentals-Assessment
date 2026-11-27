#!/bin/bash

set -u

TARGET="http://127.0.0.1:3000"
OUT="$HOME/SWYNEX-Assessment/evidence"

mkdir -p "$OUT"

echo "=================================="
echo " SWYNEX SECURITY RECONNAISSANCE"
echo "=================================="

echo "[1] Target information"
echo "Target: $TARGET"
date -Is | tee "$OUT/assessment-date.txt"

echo
echo "[2] HTTP response headers"
curl -sS -I --max-time 10 "$TARGET/" \
  -o "$OUT/http-headers.txt"
cat "$OUT/http-headers.txt"

echo
echo "[3] Endpoint availability"
for path in "/" "/robots.txt" "/.well-known/security.txt"; do
    code=$(curl -sS -o /dev/null -w "%{http_code}" \
      --max-time 10 "$TARGET$path" || true)
    echo "$path : HTTP $code"
done | tee "$OUT/endpoint-checks.txt"

echo
echo "[4] Docker container"
docker ps --filter "name=juice-shop" \
  | tee "$OUT/docker-status.txt"

echo
echo "[5] Application response"
curl -sS -o /dev/null \
  -w "HTTP status: %{http_code}\nResponse time: %{time_total}s\n" \
  --max-time 10 "$TARGET/" \
  | tee "$OUT/application-response.txt"

echo
echo "=================================="
echo " RECONNAISSANCE COMPLETED"
echo " Evidence saved in: $OUT"
echo "=================================="
