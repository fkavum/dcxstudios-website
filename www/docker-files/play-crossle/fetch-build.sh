#!/bin/sh
# Runs inside `docker build`. Any failure fails the image build, so the running site is not replaced.
set -eu

N="$WEBGL_BUILD"
if [ "$N" = "latest" ]; then N="$(tr -d ' \r\n' < /tmp/latest.txt)"; fi
case "$N" in
  ''|*[!0-9]*) echo "fetch-build: bad build number '$N'"; exit 1 ;;
esac

ZIP="Crossle-webgl-$WEBGL_ENV-$N-site.zip"
URL="$WEBGL_SOURCE_URL/$N/$ZIP"
HTML=/usr/share/nginx/html

echo "fetch-build: $URL"
curl -fsSL --retry 3 -o /tmp/site.zip "$URL"
SUM="$(curl -fsSL --retry 3 "$URL.sha256" | tr -d ' \r\n')"
echo "$SUM  /tmp/site.zip" | sha256sum -c -

rm -rf "${HTML:?}"/*
unzip -q /tmp/site.zip -d "$HTML"
rm /tmp/site.zip

for required in index.html game.html Build manifest.json; do
  [ -e "$HTML/$required" ] || { echo "fetch-build: $required missing in $ZIP"; exit 1; }
done
echo "fetch-build: build $N ($WEBGL_ENV) installed"
