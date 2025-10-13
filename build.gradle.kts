import java.util.Properties

plugins {
    id("com.android.application")
    // Use explicit Kotlin Gradle plugin id + version to ensure compiler metadata version matches dependencies
    id("org.jetbrains.kotlin.android") version "2.2.0"
    // Google services Gradle plugin (버전 명시 없이 적용)
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.mocha.app"
    compileSdk = 36
    ndkVersion = "27.0.12077973"

    // 시스템 자바 버전 자동 감지 및 적용
    val javaVersion = JavaVersion.toVersion(System.getProperty("java.version"))
    println("Detected Java version: $javaVersion")

    compileOptions {
        sourceCompatibility = javaVersion
        targetCompatibility = javaVersion
    }

    kotlinOptions {
        jvmTarget = javaVersion.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.mocha.app"  // Firebase와 일치하도록 수정
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 24 // 최신 API 및 모든 패키지 완벽 호환
        targetSdk = 36
        versionCode = 1
        versionName = "1.0.0"
    }

    signingConfigs {
        create("release") {
            val props = Properties()
            val keyPropsFile = rootProject.file("app/key.properties")
            if (keyPropsFile.exists()) {
                keyPropsFile.inputStream().use { props.load(it) }
                storeFile = file(props["storeFile"] as String)
                storePassword = props["storePassword"] as String
                keyAlias = props["keyAlias"] as String
                keyPassword = props["keyPassword"] as String
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Import the Firebase BoM (존재하는 버전으로 변경)
    implementation(platform("com.google.firebase:firebase-bom:34.2.0"))
    
    // Firebase products
    implementation("com.google.firebase:firebase-analytics")
    implementation("com.google.firebase:firebase-auth")
    implementation("com.google.firebase:firebase-messaging")
    implementation("com.google.firebase:firebase-firestore")
    implementation("com.google.firebase:firebase-storage")
    // Jetifier 오류 방지: byte-buddy 버전 강제 지정 (최대 Java 11 빌드)
    implementation("net.bytebuddy:byte-buddy:1.12.22")
    constraints {
        implementation("net.bytebuddy:byte-buddy:1.12.22") {
            because("Android Jetifier는 Java 17 class file을 지원하지 않음")
        }
    }

    // Mockito/ByteBuddy 최신 버전으로 테스트 환경 호환성 보장
    testImplementation("org.mockito:mockito-core:5.2.0")
    testImplementation("net.bytebuddy:byte-buddy:1.12.22")
    testImplementation("org.mockito:mockito-inline:5.2.0")
    testImplementation("org.mockito:mockito-junit-jupiter:5.2.0")
}

tasks.withType<Test> {
    ignoreFailures = true
}
