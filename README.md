# Ancient Realms — Fabric 26.2

A clean starter workspace for **Minecraft Java 26.2**, **Fabric Loader**, **Fabric API**, and **Java 25**.

## Toolchain

| Component | Version |
|---|---:|
| Minecraft | 26.2 |
| Java toolchain / bytecode | 25 |
| Fabric Loader | 0.19.5 |
| Fabric API | 0.161.0+26.2 |
| Fabric Loom | 1.18.2 (`net.fabricmc.fabric-loom`) |
| Gradle | 9.7.1 |

## Mojang names / mappings note

Minecraft 26.2 ships unobfuscated official Mojang names. The source therefore uses Mojang's names directly; **there is intentionally no `mappings` dependency** and no Yarn dependency. This is the correct 26.2 setup, rather than calling `loom.officialMojangMappings()` (which expects mapping files that this game version does not publish).

## Build

Use JDK 25 and Gradle 9.7.1. From the repository root:

```bash
gradle build
```

The GitHub Actions workflow installs the pinned Gradle and JDK versions and runs the same build on pushes and pull requests. The built mod jar is in `build/libs/`.

## Project layout

```text
src/main/java/com/ancientrealms/AncientRealms.java
src/main/resources/fabric.mod.json
build.gradle
settings.gradle
gradle.properties
```

Open the repository as a Gradle project in an IDE configured to use **JDK 25** for Gradle. Run the `build` task.

Made by Kshitij Pandey.
