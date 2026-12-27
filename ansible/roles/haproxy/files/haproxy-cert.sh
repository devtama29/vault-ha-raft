#!/bin/sh
# Managed by Ansible. Gives HAProxy the newest Let's Encrypt certificate.
# certbot runs this after every renewal and sets RENEWED_LINEAGE.
set -e
umask 077
pem=/etc/haproxy/certs/vault.pem
cat "$RENEWED_LINEAGE/fullchain.pem" "$RENEWED_LINEAGE/privkey.pem" > "$pem.new"
if cmp -s "$pem.new" "$pem"; then
  rm "$pem.new"
  exit 0
fi
mv "$pem.new" "$pem"
systemctl reload haproxy
echo "certificate updated"
