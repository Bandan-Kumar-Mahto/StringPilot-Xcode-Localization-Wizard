# 🧭 StringPilot: Xcode Localization Wizard

[![License](https://img.shields.io/github/license/Bandan-Kumar-Mahto/StringPilot-Xcode-Localization-Wizard?style=flat-square&color=blue)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-macOS%2012.0+-darkgray?style=flat-square)](https://apple.com)
[![Swift](https://img.shields.io/badge/Swift-5.9+-orange?style=flat-square)](https://swift.org)

> [!WARNING]
> **macOS Gatekeeper Warning:** Because this release is ad-hoc signed, macOS Gatekeeper will block it from launching with an *"unidentified developer"* message on first run.
> 
> To launch the app:
> 1. Double-click the downloaded **`StringPilot.zip`** to extract the app, or mount the **`StringPilot.dmg`** volume.
> 2. Drag **`StringPilot.app`** to your **`/Applications`** folder.
> 3. Open macOS **System Settings** ➡️ **Privacy & Security** and scroll down to the Security section.
> 4. Click **Open Anyway** next to the warning for StringPilot.
> 5. (Alternatively, **Right-click / Control-click** the app in Finder, select **Open**, and then confirm).

> **StringPilot** is a native, premium macOS application designed to help developers audit, edit, and translate iOS/macOS localization files (`.strings` and `.xcstrings`) with ease. Combining a file explorer, a Swift source scanner, and AI translation integrations, StringPilot takes the friction out of localizing Xcode projects.

> **💡 Prefer build-time automation?** Check out **[`translator.py`](https://github.com/Bandan-Kumar-Mahto/xcstrings-autotranslate)** — a companion Python script that plugs into your Xcode build phases and auto-translates missing `.xcstrings` entries on every build, no app required. See [Auto-Translate at Build Time](#-auto-translate-at-build-time-translatorpy) below.

---

## ✨ Features

*   **🗂️ Unified Project Explorer** – Collapsible folder tree representing your Xcode project. Quickly search, browse, and view all `.strings` and `.xcstrings` files while automatically ignoring compiler build folders (`DerivedData`, `Pods`, `.git`).
*   **➕ Add New Languages Instantly** – Easily add new target languages/locales with a single click. StringPilot automatically updates the JSON schema of `.xcstrings` files or generates the appropriate `.lproj` folder structure and files for legacy `.strings` setups.
*   **🔍 Swift String Extractor** – Scan any Swift file to extract raw string literals with line numbers, code snippets, and automatic exclusion of non-localizable assets (e.g. `Color`, `Image`, hex codes).
*   **🛠️ Deep Auditing Engine** – Audit your localizations instantly to discover:
    *   **Missing translations** (empty strings).
    *   **Untranslated copies** (values matching the English base translation).
    *   **Missing target language files**.
    *   **Duplicate localization keys** across tables.
*   **🤖 Context-Aware AI Translation** – Translate localization keys instantly using advanced AI models. It feeds surrounding Swift code context to the model to produce highly accurate, idiomatic translations.
*   **🔌 Cloud & Local AI Engines** – Integrated support for both cloud APIs and offline-first local language models:
    *   **Cloud Providers:** Claude (Anthropic), OpenAI (ChatGPT), Gemini (Google).
    *   **Local Servers (Free & Offline):** Ollama, LM Studio, MLX (optimized for Apple Silicon).
*   **🆓 Free & Keyless Fallback Chain** – No API key? No problem. If no AI provider is configured, StringPilot uses a multi-tier fallback chain utilizing public, free translation endpoints (**Google Translate**, **MyMemory**, and **LibreTranslate**) so you can start translating out of the box.
*   **🔒 Strict Placeholder Protection** – Guarantees placeholder tokens (like `%@`, `%d`, `%lld`, or custom brackets) are kept intact during automated AI translation.
*   **💻 Native macOS Experience** – Beautiful SwiftUI layout with translucent materials, native sidebars, fluid animations, and support for both Light and Dark mode.

---

## 📦 Installation

To download and run **StringPilot** on your Mac:

1. Go to the [Releases](https://github.com/Bandan-Kumar-Mahto/StringPilot-Xcode-Localization-Wizard/releases) section of this repository.
2. Download the latest version of `StringPilot.dmg` or `StringPilot.zip`.
3. Open the downloaded file and drag **StringPilot** into your **Applications** folder.
4. Launch StringPilot and grant it permission to access your project directories when prompted.

> [!NOTE]
> StringPilot requires **macOS 12.0 or later** and works out of the box with projects created in **Xcode 14 through Xcode 16+**.

---

## 🛠️ Getting Started

### 1. Open a Project
Click the **Open Project** button in the toolbar and choose the root folder of your Xcode workspace or project. StringPilot will scan the folder hierarchy in the background and display your project files in the sidebar.

### 2. Run an Audit
Navigate through your folder structure. Files with issues (missing translations or untranslated keys) will be highlighted with red or orange warning badges. Select a `.strings` or `.xcstrings` file to see a complete audit list.

### 3. Translate with AI or Free Fallback
1. Go to the app **Settings** to select your preferred AI provider (Claude, OpenAI, Gemini, or a local server like Ollama).
2. Enter your API key (stored securely in your macOS Keychain) or specify your local server URL.
3. Select any localization entry and click **Translate** (or batch translate the entire file) to instantly populate translations across all target languages.
4. *If you do not configure an AI provider, the app will seamlessly translate using the built-in, free translation chain.*

---

## ⚠️ AI Translation & Placeholder Safety

*   **Model Suggestion Warning:** Always verify AI-suggested translations before pushing them to production. Low-context models or small local servers may occasionally hallucinate incorrect phrasing.
*   **Context Generation:** By utilizing the surrounding Swift source lines, StringPilot helps LLMs understand if a word like *"Open"* is a verb (e.g. open a file) or an adjective (e.g. the door is open), ensuring the correct translation is chosen.
*   **System Placeholders:** Do not worry about losing `%@` or `%d`. StringPilot temporarily masks placeholders before sending strings to the AI, restoring them accurately in the target output.

---

## 🐍 Auto-Translate at Build Time (`translator.py`)

If you'd rather have translations fill in automatically every time you build in Xcode — no app, no manual clicking — use **`translator.py`** from the companion repo **[xcstrings-autotranslate](https://github.com/Bandan-Kumar-Mahto/xcstrings-autotranslate)**.

**⬇️ Direct download:** [translator.py](https://raw.githubusercontent.com/Bandan-Kumar-Mahto/xcstrings-autotranslate/main/translator.py)

**What it does:**

*   Runs as an Xcode **Run Script** build phase and scans your `.xcstrings` catalog for missing/untranslated entries on every build.
*   Translates them automatically (Google Translate by default, no API key needed, with MyMemory/Linguee fallbacks).
*   Preserves format placeholders (`%@`, `%d`, etc.) so translated strings stay code-safe.
*   Multi-threaded with retry/backoff, and can convert legacy `.lproj/Localizable.strings` setups into a `.xcstrings` catalog automatically.

**Quick start:**

1. Download `translator.py` (link above) into your app target's `Resources` folder, next to your `Localizable.xcstrings`.
2. In Xcode: select your target → **Build Phases** → **+** → **New Run Script Phase**, drag it **above** `Compile Sources`, and paste:

    ```bash
    #!/bin/sh
    set -euo pipefail

    if [ -n "${CI:-}" ] || [ -n "${XCODE_CLOUD:-}" ]; then
        echo "⏭️ CI detected – skipping translator script."
        exit 0
    fi

    if [ "$CONFIGURATION" = "Debug" ]; then
        SCRIPT_PATH="${SRCROOT}/YourAppName/Resources/translator.py"
        RESOURCE_DIR="${SRCROOT}/YourAppName/Resources"

        if [ ! -f "$SCRIPT_PATH" ]; then
            echo "❗️ ERROR: Python script not found: $SCRIPT_PATH"
            exit 1
        fi

        /usr/bin/env python3 "$SCRIPT_PATH" \
            --resource-dir "$RESOURCE_DIR" \
            --no-interactive
    else
        echo "⏭️ Skipping translator – not a Debug build"
    fi
    ```

    Replace `YourAppName` (both occurrences) with your app's actual source folder name, and disable **User Script Sandboxing** in Build Settings so the script can install its Python dependencies. (Full detail on both in the [xcstrings-autotranslate README](https://github.com/Bandan-Kumar-Mahto/xcstrings-autotranslate#step-3--disable-user-script-sandboxing).)

3. Build — missing strings across all your project's languages get filled in automatically.

**About `L()`:** the demo repo recommends writing your strings as `L("Cancel")` instead of `Text("Cancel")` in non-SwiftUI code — Xcode 15+ auto-extracts the literal into `.xcstrings` on build, so `translator.py` picks it up with zero manual key-adding. It's a tiny custom wrapper you copy into your own project (it is **not** part of Swift/Foundation):

```swift
@inline(__always)
func L(_ resource: LocalizedStringResource) -> String {
    String(localized: resource)
}
```

It's entirely optional — SwiftUI's own `Text("key")` or `String(localized:)` work fine without it — but if you're adding many strings at once, `L()` plus StringPilot's bulk key-adding is the fastest path. See [Using Localized Strings in Code](https://github.com/Bandan-Kumar-Mahto/xcstrings-autotranslate#using-localized-strings-in-code) in the xcstrings-autotranslate README for the other helper variants (`AppStrings`, `LanguageManager`, etc.) and thread-count tuning.

> Prefer editing localizations by hand instead of at build time? That's exactly what StringPilot (this app) is for — the two tools pair well: use StringPilot to add keys/audit/spot-check, and `translator.py` to keep everything filled in automatically as you build.

---

## 🤝 Support and Contributions

StringPilot's core application code is private, but we encourage public participation:

*   **Report Bugs / Request Features:** Please open an issue in the [Issues](https://github.com/Bandan-Kumar-Mahto/StringPilot-Xcode-Localization-Wizard/issues) tab.
*   **Submit Scripts:** If you have custom scripts for importing/exporting localized strings, feel free to submit a Pull Request to the public helper scripts section.

---

## 📜 License

This project is licensed under the **MIT License**. See the [LICENSE](LICENSE) file for more information.

---

*Made with ❤️ for macOS and iOS developers. Happy localizing!*