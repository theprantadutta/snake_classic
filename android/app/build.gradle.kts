import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.pranta.snakeclassic"

    // Android's default asset ignore list contains ".*", and since Flutter
    // 3.50 the build no longer overrides it, so the `.env` asset is silently
    // dropped from release APKs/AABs. main.dart awaits dotenv.load('.env')
    // before runApp, so a build without it hangs on the native splash with
    // no crash report. This is the default list minus ".*".
    androidResources {
        ignoreAssetsPattern = "!.svn:!.git:!.ds_store:!*.scc:!CVS:!thumbs.db:!picasa.ini:!*~"
    }
    // compileSdk = flutter.compileSdkVersion
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        // Flag to enable support for the new language APIs
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.pranta.snakeclassic"
        // flutter local notifications
        multiDexEnabled = true
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // flutter_inapp_purchase (OpenIAP) ships one Android module per
        // store; the app has no product flavours of its own, so name the
        // Google Play one explicitly.
        missingDimensionStrategy("platform", "play")
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = keystoreProperties["storeFile"]?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

dependencies {
    // ComponentActivity.enableEdgeToEdge() (MainActivity, Play's edge-to-edge
    // check) lives in androidx.activity. core is pinned so WindowInsets*Compat
    // never drifts below what MainActivity calls.
    implementation("androidx.activity:activity-ktx:1.13.0")
    implementation("androidx.core:core:1.18.0")
    // Native launch splash (installSplashScreen in MainActivity): one code
    // path from API 21, animated icon on Android 12+.
    implementation("androidx.core:core-splashscreen:1.0.1")
    implementation("androidx.window:window:1.0.0")
    implementation("androidx.window:window-java:1.0.0")
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")

    // NOTE: AdMob mediation adapters are intentionally NOT added yet. At low
    // traffic they earn nothing (the cross-network auction needs volume to
    // matter) while adding app size + extra ad-network SDKs that init at
    // startup. Revisit around ~1k DAU. See admob_ad_list.md → "Mediation" for
    // the exact adapter lines + console steps when it's time.
}

flutter {
    source = "../.."
}
