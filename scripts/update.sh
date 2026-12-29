#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
repo=omurilo/murilinho
asset=murilinho-darwin-arm64.zip
formula=Formula/murilinho.rb
tag=$(gh api "repos/$repo/releases/latest" --jq 'select(.draft == false and .prerelease == false) | .tag_name')
number='(0|[1-9][0-9]{0,8})'
[[ "$tag" =~ ^v$number\.$number\.$number$ ]] || { echo 'Tag estável inválida.' >&2; exit 1; }
version=${tag#v}
current=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$formula")
[[ "$current" =~ ^$number\.$number\.$number(-rc\.[0-9]+)?$ ]] || exit 1
if [[ "$version" == "$current" ]]; then
  echo "Fórmula atual ($tag)."
  exit 0
fi
ruby -e 'abort "Downgrade bloqueado" if (ARGV[0].split(".").map(&:to_i) <=> ARGV[1].split(".").map(&:to_i)) < 0' "$version" "$current"
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
gh release download "$tag" -R "$repo" --dir "$tmp" -p "$asset" -p "$asset.sig" -p SHA256SUMS
(
  cd "$tmp"
  awk -v asset="$asset" '$2 == asset {print $1 "  " asset; count++} END {if (count != 1) exit 1}' SHA256SUMS | sha256sum -c -
  unzip -tq "$asset"
  unzip -Z1 "$asset" | LC_ALL=C sort | diff - <(printf '%s\n' LICENSE NOTICE murilinho)
)
digest=$(sha256sum "$tmp/$asset" | cut -d' ' -f1)
printf '%s\n%s\n%s\n' "$tag" "$asset" "$digest" > "$tmp/message"
openssl pkeyutl -verify -rawin -pubin -inkey release-public.pem -in "$tmp/message" -sigfile "$tmp/$asset.sig"
url="https://github.com/$repo/releases/download/$tag/$asset"
ruby - "$formula" "$url" "$version" "$digest" <<'RUBY'
file, url, version, digest = ARGV
text = File.read(file)
{"url" => url, "version" => version, "sha256" => digest}.each do |key, value|
  pattern = /^  #{key} "[^"]+"$/
  abort "Campo inesperado na fórmula" unless text.scan(pattern).length == 1
  text.sub!(pattern, %(  #{key} "#{value}"))
end
File.write(file, text)
RUBY
ruby -c "$formula"
echo "Fórmula preparada para $tag."
