pluginManagement {
    def flutterSdkPath = {
        // 1. First try environment variable
        if (System.getenv('FLUTTER_SDK') != null) {
            return System.getenv('FLUTTER_SDK')
        }
        // 2. Then try local.properties
        def properties = new Properties()
        file("local.properties").withInputStream { properties.load(it) }
        def sdkPath = properties.getProperty("flutter.sdk")
        if (sdkPath != null) {
            return sdkPath
        }
        // 3. Fallback to default Flutter location
        return System.getProperty("user.home") + "/flutter"
    }()

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.PREFER_SETTINGS)
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.name = "pri_wall_clean"
include(":app")
