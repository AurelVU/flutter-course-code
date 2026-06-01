# Signing a release APK (Android)

Reference for **lesson 6.8** of the course. Adapt paths and aliases to
your project.

## 1. Generate a keystore (once per app)

```bash
keytool -genkey -v \
  -keystore ~/upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias upload
```

Pick strong passwords; remember them. Lose this file = you can never
update the same APK / app bundle on Play.

## 2. `android/key.properties` (gitignored)

```
storePassword=<your-keystore-password>
keyPassword=<your-key-password>
keyAlias=upload
storeFile=/Users/yourname/upload-keystore.jks
```

Make sure `key.properties` is in `.gitignore`.

## 3. `android/app/build.gradle.kts` (or `.gradle`)

```kotlin
import java.util.Properties
import java.io.FileInputStream

val keystoreProperties = Properties().apply {
    val keystorePropertiesFile = rootProject.file("key.properties")
    if (keystorePropertiesFile.exists()) {
        load(FileInputStream(keystorePropertiesFile))
    }
}

android {
    // ...
    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = file(keystoreProperties["storeFile"] as String)
            storePassword = keystoreProperties["storePassword"] as String
        }
    }
    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true
            isShrinkResources = true
        }
    }
}
```

## 4. Build

```bash
flutter build apk --release
# or
flutter build appbundle --release
```

Output is in `build/app/outputs/flutter-apk/` and
`build/app/outputs/bundle/release/`.

## 5. Verify the signature

```bash
keytool -printcert -jarfile build/app/outputs/flutter-apk/app-release.apk
```

The fingerprint must match the one Play Console expects for further
updates.

## 6. Common gotchas

- Forgetting `--release` — the APK will be debug-signed and Play will
  refuse it.
- Putting `key.properties` under git — leaks your keystore secrets.
- Removing R8 (`isMinifyEnabled = false`) for "easier debugging" —
  ship a build with R8 enabled, profile if you need to keep classes,
  add ProGuard rules instead.
