plugins {
    id("java")
    id("org.jetbrains.intellij.platform") version "2.2.1"
}

group = providers.gradleProperty("pluginGroup").get()
version = providers.gradleProperty("pluginVersion").get()

repositories {
    mavenCentral()
    intellijPlatform {
        defaultRepositories()
    }
}

dependencies {
    intellijPlatform {
        intellijIdeaCommunity(providers.gradleProperty("platformVersion").get())
    }
}

intellijPlatform {
    pluginConfiguration {
        id = "nl.jayantadeb.ayuthaya.theme"
        name = providers.gradleProperty("pluginName")
        version = providers.gradleProperty("pluginVersion")

        description = """
            <p><strong>Ayuthaya Theme</strong> is a distinctive, developer-friendly UI and editor theme suite with three unmistakably different palettes designed for all-day comfort and night focus.</p>
            <p>Includes three explicitly tuned variants:</p>
            <ul>
                <li><strong>Ayuthaya Dark</strong> (Default) — Warm twilight charcoal surfaces with burnished gold accents, silk ivory text, coral keywords, and gold/jade syntax.</li>
                <li><strong>Ayuthaya Midnight</strong> — Ultra-deep OLED obsidian with moonlit jade-cyan accents, cool ice-white text, violet keywords, cyan functions, and lotus-pink constants.</li>
                <li><strong>Ayuthaya Light</strong> — Warm limestone-ivory light theme with crisp antique gold and jade accents and zero harsh white glare.</li>
            </ul>
            <p>Designed for all JetBrains IDEs with unified New UI &amp; Classic UI styling, high-visibility bracket matching, VCS/Diff colors, subtle inlay hints, and a custom 16-color ANSI terminal palette.</p>
        """.trimIndent()

        changeNotes = """
            <ul>
                <li><strong>1.0.1</strong> — Made <em>Ayuthaya Dark</em> (warm charcoal + burnished gold) and <em>Ayuthaya Midnight</em> (deep OLED obsidian + moonlit jade-cyan/violet) unmistakably distinct.</li>
                <li><strong>1.0.0</strong> — Initial release featuring <em>Ayuthaya Dark</em> (default), <em>Ayuthaya Midnight</em>, and <em>Ayuthaya Light</em>.</li>
            </ul>
        """.trimIndent()

        vendor {
            name = "Jayanta Deb (Jed Dynamics)"
            url = "https://jayantadeb.nl"
        }

        ideaVersion {
            sinceBuild = providers.gradleProperty("pluginSinceBuild")
        }
    }

    signing {
        certificateChain = providers.environmentVariable("CERTIFICATE_CHAIN")
        privateKey = providers.environmentVariable("PRIVATE_KEY")
        password = providers.environmentVariable("PRIVATE_KEY_PASSWORD")
    }

    publishing {
        token = providers.environmentVariable("PUBLISH_TOKEN")
    }

    buildSearchableOptions = false
}

tasks {
    wrapper {
        gradleVersion = "8.11.1"
    }
}
