#!/usr/bin/env sh
set -eu
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
SERVER_DIR="$ROOT/server"
FILE="fabric-server-mc.26.2-loader.0.20.1-launcher.1.1.2.jar"
if [ ! -s "$SERVER_DIR/$FILE" ]; then
  echo "Server JAR not found. Run ./download-server.sh first."
  exit 1
fi
if [ ! -f "$SERVER_DIR/eula.txt" ] || ! grep -Eq '^eula=true[[:space:]]*$' "$SERVER_DIR/eula.txt"; then
  echo "Read the Minecraft EULA at https://aka.ms/MinecraftEULA."
  echo "If you agree, create server/eula.txt containing exactly: eula=true"
  exit 1
fi
cd "$SERVER_DIR"
exec java -Xms1G -Xmx2G -jar "$FILE" nogui
