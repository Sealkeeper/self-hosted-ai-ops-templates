#!/usr/bin/env bash
# ==============================================================================
# AI-Coded Web App Pre-Flight & Post-Deploy Health Audit
# Usage: ./deploy_check.sh yourdomain.com 3000
# ==============================================================================
set -euo pipefail

DOMAIN="${1:-}"
LOCAL_PORT="${2:-3000}"

if [[ -z "$DOMAIN" ]]; then
  echo "Usage: $0 <domain> [local_port]"
  exit 1
fi

echo "=== [1/5] Server Public IP & DNS A-Record Check ==="
SERVER_IP=$(curl -4 -fsS --max-time 8 https://api.ipify.org || echo "UNKNOWN")
DNS_IP=$(getent ahostsv4 "$DOMAIN" | awk '{print $1; exit}' || echo "UNRESOLVED")
echo "Server IPv4 : $SERVER_IP"
echo "DNS A-Record: $DNS_IP"
if [[ "$SERVER_IP" != "UNKNOWN" && "$SERVER_IP" != "$DNS_IP" ]]; then
  echo "[WARN] DNS A-record ($DNS_IP) does not match Server IP ($SERVER_IP). Check Cloudflare/Aliyun/DNSPod!"
else
  echo "[PASS] DNS points directly to this server."
fi

echo ""
echo "=== [2/5] Local Backend Port ($LOCAL_PORT) Check ==="
if curl -fsS -o /dev/null --max-time 5 "http://127.0.0.1:${LOCAL_PORT}/"; then
  echo "[PASS] Local service on 127.0.0.1:${LOCAL_PORT} responds HTTP 2xx/3xx."
else
  echo "[FAIL] Local service on 127.0.0.1:${LOCAL_PORT} did not return 2xx. Check pm2/systemd/docker logs!"
fi

echo ""
echo "=== [3/5] HTTP -> HTTPS Auto Redirect Check ==="
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 8 "http://${DOMAIN}/" || echo "000")
echo "HTTP Status : $HTTP_CODE (expected 301/308)"

echo ""
echo "=== [4/5] Live HTTPS Endpoint & TTFB Check ==="
HTTPS_INFO=$(curl -s -o /dev/null -w "HTTP=%{http_code} TTFB=%{time_starttransfer}s Total=%{time_total}s" --max-time 10 "https://${DOMAIN}/" || echo "HTTPS_FAILED")
echo "HTTPS Probe : $HTTPS_INFO"

echo ""
echo "=== [5/5] TLS Certificate Expiry Check ==="
if command -v openssl >/dev/null 2>&1; then
  echo | openssl s_client -servername "$DOMAIN" -connect "${DOMAIN}:443" 2>/dev/null \
    | openssl x509 -noout -issuer -dates || echo "[WARN] Could not inspect TLS certificate."
else
  echo "[SKIP] openssl not installed."
fi

echo ""
echo "=== Audit Complete ==="
