allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val sharedBuildDir = rootProject.rootDir.resolve("../../build")
rootProject.buildDir = sharedBuildDir

subprojects {
    buildDir = sharedBuildDir.resolve(project.name)
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.buildDir)
}

/** Note: Replace `C:\\Users\\YourUsername\\AppData\\Local\\Android\\sdk` with your actual Android SDK path. If you have `ANDROID_HOME` environment variable set, you can use that path instead. Alternatively, you can manually create `local.properties` in the `android` folder with the content `sdk.dir=/path/to/android/sdk`. */