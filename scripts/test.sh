#!/usr/bin/env bash
# Offline negative cases. No network access or credentials.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
mkdir -p "$tmp/scripts" "$tmp/Formula" "$tmp/package"
cp scripts/update.sh "$tmp/scripts/"
cp Formula/murilinho.rb "$tmp/Formula/"
cp release-public.pem "$tmp/"
cd "$tmp"
export PATH="$tmp:$PATH"
cat > gh <<'FAKE'
#!/usr/bin/env bash
set -eu
if [[ $1 == api ]]; then echo "$TAG"; exit; fi
touch downloaded
while [[ $1 != --dir ]]; do shift; done
cp package/* "$2/"
FAKE
chmod +x gh
cp Formula/murilinho.rb initial
for tag in v2.0.0-rc.1 v1.0.0 v1.00.1 v1.0.4+other '../x'; do
  if TAG="$tag" ./scripts/update.sh >/dev/null 2>&1; then exit 1; fi
  test ! -e downloaded
done
(
  cd package
  touch LICENSE NOTICE murilinho
  zip -q murilinho-darwin-arm64.zip LICENSE NOTICE murilinho
  sha256sum *.zip > SHA256SUMS
  printf 'invalid' > murilinho-darwin-arm64.zip.sig
)
if TAG=v999999999.1.0 ./scripts/update.sh >/dev/null 2>&1; then exit 1; fi
test -f downloaded
cmp initial Formula/murilinho.rb
echo 'Prévia, downgrade, tags malformadas e assinatura falsa rejeitados.'
