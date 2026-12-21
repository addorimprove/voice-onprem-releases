#!/usr/bin/env bash
set -euo pipefail
umask 077
[[ $EUID == 0 && $(uname -sm) == "Linux x86_64" ]] || { echo 'Run with sudo on Linux x86_64.' >&2; exit 1; }
[[ $# == 1 && -f "$1" ]] || { echo 'Usage: sudo bash install.sh activation.tar' >&2; exit 1; }
[[ ! -e /opt/dbee ]] || { echo 'Existing installation detected. Consult the recovery instructions.' >&2; exit 1; }
for c in age tar sha256sum docker openssl ss awk sed gzip; do command -v "$c" >/dev/null; done
docker compose version
bundle=voice-linux-amd64.tar.age
sha256sum -c "$bundle.sha256"
tmp=$(mktemp -d /run/voice-activation.XXXXXXXX)
trap 'rm -rf "$tmp"' EXIT
tar -xOf "$1" download.key > "$tmp/key"
tar -xOf "$1" customer.age > "$tmp/customer.age"
mkdir -p /opt
release=$(mktemp -d /opt/voice-release.XXXXXXXX)
echo "Release directory: $release"
age -d -i "$tmp/key" "$bundle" > "$release/voice.tar"
tar -xf "$release/voice.tar" -C "$release" mas-install images.tar.gz mas-install.sha256
rm "$release/voice.tar"
cd "$release"
sha256sum -c mas-install.sha256
chmod 700 mas-install
# Containers need to traverse the bind-mounted configuration directories.
# The installer explicitly creates the site root as 0700 and .env as 0600.
umask 022
./mas-install /opt/dbee "$tmp/customer.age"
