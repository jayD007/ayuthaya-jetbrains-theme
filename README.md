# Ayuthaya Theme for JetBrains IDEs

**Ayuthaya Theme** is a distinctive, developer-first UI & editor color theme suite with three unmistakably different palettes designed for all-day comfort and night focus.

## Included Variants

1. **Ayuthaya Dark** *(Default)* — Warm twilight charcoal (`#232733` editor, `#1C1F28` chrome) with burnished gold (`#F2B84B`) accents, warm silk ivory text (`#F0EAE0`), coral keywords, and gold/jade syntax.
2. **Ayuthaya Midnight** — Ultra-deep OLED obsidian (`#0A0D14` editor, `#06080D` chrome) with moonlit jade-cyan (`#4FD6BE`) accents, cool ice-white text (`#DCE6F5`), violet keywords, cyan functions, and lotus-pink constants.
3. **Ayuthaya Light** — Warm limestone-ivory light theme (`#FBF8F1` editor, `#EDE8DC` chrome) with antique gold (`#9E6300`) and deep river jade (`#0F766E`) accents and zero harsh white glare.

## Plugin Identity

- **Plugin ID:** `nl.jayantadeb.ayuthaya.theme`
- **Vendor:** Jayanta Deb (Jed Dynamics)
- **Website:** https://jayantadeb.nl

## Compatibility

Compatible with all JetBrains IDEs (build `231` / 2023.1 and newer), including IntelliJ IDEA, WebStorm, PyCharm, GoLand, Rider, CLion, PhpStorm, DataGrip, RubyMine, RustRover, and Android Studio.

---

## Test Locally in Your JetBrains IDE

1. Open WebStorm, IntelliJ IDEA, or any JetBrains IDE.
2. Go to **Settings / Preferences → Plugins → ⚙️ → Install Plugin from Disk...**
3. Select **`dist/ayuthaya-theme-1.0.1-signed.jar`**.
4. Go to **Settings / Preferences → Appearance & Behavior → Appearance → Theme** and choose **Ayuthaya Dark**, **Ayuthaya Midnight**, or **Ayuthaya Light**.

---

## Build, Sign & Upload to JetBrains Marketplace

1. **Build unsigned JAR:** `./scripts/build-jar.sh`
2. **Sign JAR (requires JDK 11+):** `./scripts/sign-jar.sh` → outputs `dist/ayuthaya-theme-1.0.1-signed.jar`
3. **Upload at [https://plugins.jetbrains.com/](https://plugins.jetbrains.com/):**
   Sign in → **Upload plugin** → upload `dist/ayuthaya-theme-1.0.1-signed.jar`, add screenshots, pick **Theme** / **UI** tags, set license (**MIT**), and submit.
