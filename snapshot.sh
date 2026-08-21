#!/bin/sh
set -eu
H="${NODE_HOME:-/var/lib/node}"; OUT="${SNAP_DIR:-/srv/snapshots}"; KEEP="${RETENTION:-7}"
mkdir -p "$OUT"; f="$OUT/node-$(date -u +%Y%m%dT%H%M%SZ).tar.zst"
systemctl stop node; trap 'systemctl start node' EXIT
tar -C "$H" -cf - data config | zstd -19 -T0 -o "$f"
sha256sum "$f" >> "$OUT/SHA256SUMS"
ls -1t "$OUT"/node-*.tar.zst | tail -n +$((KEEP+1)) | xargs -r rm -f
echo "wrote $f"
