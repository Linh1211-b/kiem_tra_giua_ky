plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")   // Dòng này cần có để dùng Firebase
}

android {
    namespace = "com.example.kiemtragiaky"   // Có thể thay nếu bạn đã đổi package
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_1_8
        targetCompatibility = JavaVersion.VERSION_1_8
    }

    kotlinOptions {
        jvmTarget = "1.8"
    }

    defaultConfig {
        applicationId = "com.example.kiemtragiaky"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

dependencies {
    implementation(platform("com.google.firebase:firebase-bom:33.10.0"))
    // Thêm Firebase services bạn cần (hiện tại để chạy được thì thêm Analytics trước)
    implementation("com.google.firebase:firebase-analytics")
}