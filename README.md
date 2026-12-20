# Ancient Realms — Fabric Dedicated Server

This repository is now a **Fabric server setup**, not a Minecraft mod-development project.

## Pinned versions

| Component | Version |
|---|---|
| Minecraft | 26.2 |
| Fabric Loader | 0.20.1 |
| Fabric Installer / launcher build | 1.1.2 |
| Java runtime | 25 |

Official Fabric server launcher URL:

`https://meta.fabricmc.net/v2/versions/loader/26.2/0.20.1/1.1.2/server/jar`

The executable server launcher is downloaded into `server/` by the scripts below. The binary JAR and generated server data are intentionally not committed to Git; run the download script to obtain the exact file from Fabric.

## Windows

1. Install a Java 25 runtime and make sure `java -version` works in PowerShell.
2. Open PowerShell in this repository.
3. Run:

   ```powershell
   .\download-server.ps1
   ```

4. Read the [Minecraft EULA](https://aka.ms/MinecraftEULA). If you agree to it, create `server\eula.txt` with this one line:

   ```text
   eula=true
   ```

5. Start the server:

   ```powershell
   .\start-server.ps1
   ```

## Linux / macOS

1. Install a Java 25 runtime and `curl`.
2. Run `chmod +x download-server.sh start-server.sh`.
3. Run `./download-server.sh`.
4. Read the [Minecraft EULA](https://aka.ms/MinecraftEULA). If you agree, create `server/eula.txt` containing `eula=true`.
5. Run `./start-server.sh`.

## Memory

The launch scripts use a 1 GB initial heap and a 2 GB maximum heap. Change the Java memory flags only if the host has enough RAM for the operating system and other applications too.

## Repository contents

- `fabric-server.json` — exact version and download URL.
- `download-server.ps1` / `download-server.sh` — fetch the official server launcher.
- `start-server.ps1` / `start-server.sh` — start it after the EULA has been reviewed and accepted.
- `.gitignore` — keeps downloaded binaries, worlds, logs, and server data out of Git.

No Gradle, Fabric Loom, Java mod source, or mod-build workflow is included.
