#!/usr/bin/env sh
set -eu
SERVER_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)/server"
URL="https://meta.fabricmc.net/v2/versions/loader/26.2/0.20.1/1.1.2/server/jar"
FILE="fabric-server-mc.26.2-loader.0.20.1-launcher.1.1.2.jar"
mkdir -p "$SERVER_DIR"
echo "Downloading official Fabric server launcher..."
curl --fail --location --output "$SERVER_DIR/$FILE" "$URL"
test -s "$SERVER_DIR/$FILE"
echo "Downloaded: $SERVER_DIR/$FILE"
echo "Next: review the Minecraft EULA, then follow README.md before starting the server."
