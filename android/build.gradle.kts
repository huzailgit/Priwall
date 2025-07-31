plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.pri_wall_clean"
    compileSdk = 34  // Changed to match targetSdk (34)
    ndkVersion = "27.0.12077973"

    compileOptions {
        coreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_1_8  // Changed from 11 to 8
        targetCompatibility = JavaVersion.VERSION_1_8  // Changed from 11 to 8
    }

    kotlinOptions {
        jvmTarget = "1.8"  // Changed from 11 to 8
    }

    defaultConfig {
        applicationId = "com.example.pri_wall_clean"
        minSdk = 21
        targetSdk = 34
        versionCode = 1
        versionName = "1.0.0"
        multiDexEnabled = true  // Added for desugaring support
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")
    implementation("androidx.multidex:multidex:2.0.1")  // Required for desugaring
}

flutter {
    source = "../.."
}
