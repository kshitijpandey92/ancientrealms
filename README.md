# Ancient Realms

Fabric mod project for Minecraft Java 26.2.

## Required development tools

- JDK 25 (64-bit)
- Gradle 9.8.2 (the included Gradle Wrapper downloads this automatically)
- Internet access on the first build to download Gradle and Minecraft/Fabric dependencies

## Build

Windows PowerShell:

```powershell
java -version
.\gradlew.bat --version
.\gradlew.bat clean build
```

Linux/macOS:

```bash
java -version
chmod +x ./gradlew
./gradlew --version
./gradlew clean build
```

The mod JAR is written to `build/libs/`.

## Notes

- The project targets Minecraft 26.2, Fabric Loader 0.20.1, Fabric API 0.161.0+26.2, and Java 25.
- GitHub Actions builds the project with JDK 25 and Gradle 9.8.2.
- The dedicated-server helper scripts in the repository are separate from the mod build.
