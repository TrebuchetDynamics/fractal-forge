import com.android.build.gradle.internal.api.ApkVariantOutputImpl
import java.util.Properties
import org.gradle.api.artifacts.component.ModuleComponentIdentifier
import org.gradle.api.artifacts.result.ResolvedDependencyResult
import org.gradle.api.artifacts.result.UnresolvedDependencyResult

plugins {
    id("com.android.application")
    // Flutter applies Kotlin support for projects that use Kotlin sources.
    id("dev.flutter.flutter-gradle-plugin")
}

val localProperties = Properties()
val localPropertiesFile = rootProject.file("local.properties")
if (localPropertiesFile.exists()) {
    localPropertiesFile.reader(Charsets.UTF_8).use { reader ->
        localProperties.load(reader)
    }
}

val flutterVersionCode = (localProperties.getProperty("flutter.versionCode") ?: "2").toInt()
val flutterVersionName = localProperties.getProperty("flutter.versionName") ?: "1.0.1"
val releaseAbi = providers.gradleProperty("release-abi").orNull
val isFdroidBuild = System.getenv("FDROID_BUILD") == "1"
if (releaseAbi != null) {
    require(releaseAbi in setOf("armeabi-v7a", "arm64-v8a", "x86_64")) {
        "Unsupported release-abi: $releaseAbi"
    }
}

val keystoreProperties = Properties()
// A single-ABI device gate can run in a clean checkout. Never read signing
// properties when building F-Droid's unsigned split APKs.
val deviceProperties = if (!isFdroidBuild && releaseAbi != null) {
    System.getenv("ANDROID_KEY_PROPERTIES_FILE")?.takeIf { it.isNotBlank() }
} else null
val keystorePropertiesFile = rootProject.file(deviceProperties ?: "key.properties")
if (!isFdroidBuild && keystorePropertiesFile.isFile) {
    keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
}
val releaseStoreFile = keystoreProperties.getProperty("storeFile")?.let {
    if (deviceProperties == null) file(it) else keystorePropertiesFile.parentFile.resolve("app").resolve(it)
}
val hasReleaseSigning = releaseStoreFile?.isFile == true &&
    keystoreProperties["keyAlias"] != null &&
    keystoreProperties["keyPassword"] != null &&
    keystoreProperties["storePassword"] != null

android {
    namespace = "com.trebuchetdynamics.fractal.forge"
    compileSdk = 36
    ndkVersion = "28.2.13676358"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.trebuchetdynamics.fractal.forge"
        minSdk = flutter.minSdkVersion
        targetSdk = 36
        versionCode = flutterVersionCode
        versionName = flutterVersionName
        if (releaseAbi != null) {
            ndk {
                abiFilters.add(releaseAbi)
            }
        }
    }

    if (releaseAbi != null) {
        packaging {
            jniLibs {
                excludes += setOf("armeabi-v7a", "arm64-v8a", "x86_64")
                    .filterNot { it == releaseAbi }
                    .map { "**/$it/**" }
            }
        }
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String?
            keyPassword = keystoreProperties["keyPassword"] as String?
            storeFile = releaseStoreFile
            storePassword = keystoreProperties["storePassword"] as String?
        }
    }

    buildTypes {
        getByName("release") {
            if (!isFdroidBuild) {
                signingConfig = signingConfigs.getByName("release")
            }
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
        }
    }

    dependenciesInfo {
        includeInApk = false
        includeInBundle = false
    }
}

val abiCodes = mapOf("armeabi-v7a" to 1, "arm64-v8a" to 2, "x86_64" to 3)
android.applicationVariants.configureEach {
    val variant = this
    variant.outputs.forEach { output ->
        val abiVersionCode = abiCodes[output.filters.find { it.filterType == "ABI" }?.identifier]
        if (abiVersionCode != null) {
            (output as ApkVariantOutputImpl).versionCodeOverride = variant.versionCode * 10 + abiVersionCode
        }
    }
}

gradle.taskGraph.whenReady {
    val releaseTaskRequested = allTasks.any { task ->
        task.name.contains("Release", ignoreCase = false)
    }
    if (releaseTaskRequested && !hasReleaseSigning && !isFdroidBuild) {
        throw GradleException(
            "Release builds require signing properties and a valid keystore; debug signing is not allowed for release.",
        )
    }
}

fun stripReleaseIntegrationTestRegistrant() {
    val registrant = file("src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java")
    if (!registrant.exists()) return

    val original = registrant.readText()
    val patched = Regex(
        """(?s)\n    try \{\s+flutterEngine\.getPlugins\(\)\.add\(new dev\.flutter\.plugins\.integration_test\.IntegrationTestPlugin\(\)\);\s+\} catch \(Exception e\) \{\s+Log\.e\(TAG, "Error registering plugin integration_test, dev\.flutter\.plugins\.integration_test\.IntegrationTestPlugin", e\);\s+\}""",
    ).replace(original, "")
    if (patched != original) {
        registrant.writeText(patched)
        logger.lifecycle("release-patch: stripped integration_test registrant")
    }
}

tasks.withType<org.gradle.api.tasks.compile.JavaCompile>().configureEach {
    if (name == "compileReleaseJavaWithJavac") {
        doFirst { stripReleaseIntegrationTestRegistrant() }
    }
}

tasks.register("checkIndependentRuntime") {
    group = "verification"
    description = "Check the release runtime graph for Google service dependencies."
    val runtime = configurations.getByName("releaseRuntimeClasspath")
    val root = runtime.incoming.resolutionResult.rootComponent
    doLast {
        val forbidden = setOf("com.google.android.gms", "com.google.firebase", "com.google.android.play")
        val problems = mutableListOf<String>()
        // Breadth first gives one shortest path per component, even in cycles.
        val start = root.get()
        val seen = mutableSetOf(start.id)
        val queue = ArrayDeque(listOf(start to runtime.name))
        while (queue.isNotEmpty()) {
            val (component, path) = queue.removeFirst()
            for (edge in component.dependencies) {
                when (edge) {
                    is UnresolvedDependencyResult -> problems.add(
                        "Unresolved dependency: $path -> ${edge.attempted.displayName}: ${edge.failure.message}",
                    )
                    is ResolvedDependencyResult -> {
                        val id = edge.selected.id
                        if (edge.isConstraint || !seen.add(id)) continue
                        val next = "$path -> ${id.displayName}"
                        if (id is ModuleComponentIdentifier && id.group in forbidden) {
                            problems.add("Forbidden runtime module: $next")
                        }
                        queue.addLast(edge.selected to next)
                    }
                }
            }
        }
        if (problems.isNotEmpty()) throw GradleException(problems.joinToString("\n"))
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Android 15 edge-to-edge compatibility helpers used by MainActivity.
    implementation("androidx.core:core:1.16.0")

    testImplementation("junit:junit:4.13.2")
}
