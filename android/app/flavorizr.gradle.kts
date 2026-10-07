import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("env")

    productFlavors {
        create("dev") {
            dimension = "env"
            applicationId = "io.github.mustafa.flexi.dev"
            resValue(type = "string", name = "app_name", value = "Flexi Dev")
        }
        create("staging") {
            dimension = "env"
            applicationId = "io.github.mustafa.flexi.staging"
            resValue(type = "string", name = "app_name", value = "Flexi Staging")
        }
        create("prod") {
            dimension = "env"
            applicationId = "io.github.mustafa.flexi"
            resValue(type = "string", name = "app_name", value = "Flexi")
        }
    }

    buildFeatures.resValues = true
}