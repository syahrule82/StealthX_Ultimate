#!/usr/bin/env bash
set -euo pipefail

echo "  [1/3] Menyemak pendedahan port berisiko (Obscura/CDP/API/Web)..."
OPEN_PORTS=$(ss -Htlpn 2>/dev/null \
    | grep -E '(0\.0\.0\.0|\[::\]|\*):(9222|9223|3000|5000|8000|8080|8545|9000)\b' \
    | awk '{print $4}' | sort -u || true)

if [ -n "$OPEN_PORTS" ]; then
    echo "        AMARAN: Port berisiko terbuka kepada rangkaian luar: $OPEN_PORTS"
    exit 1
else
    echo "        SELAMAT: Tiada port berisiko terdedah pada 0.0.0.0 / [::] / *."
fi

echo "  [2/3] Menyemak keizinan fail sensitif (.env)..."
if [ -f .env ]; then
    chmod 600 .env
    echo "        SELAMAT: Keizinan .env dikunci kepada 600."
else
    echo "        INFO: Tiada fail .env di direktori ini."
fi

echo "  [3/3] Menjana manifes integriti setempat SHA256SUMS..."
find . -type f \
    ! -path '*/.git/*' \
    ! -path '*/target/*' \
    ! -path '*/node_modules/*' \
    ! -path '*/.venv/*' \
    ! -name 'SHA256SUMS' \
    | sort | xargs -r sha256sum > SHA256SUMS
FILE_COUNT=$(wc -l < SHA256SUMS)
echo "        SELESAI: $FILE_COUNT fail disahkan dalam SHA256SUMS."
