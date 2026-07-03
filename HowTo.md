# 📖 StringPilot Developer & Publisher How-To Guide

This file outlines instructions for managing the StringPilot public repository, updating content, handling submodules, and publishing releases.

---

## 🚀 Committing and Pushing Changes
Whenever you update files in the public `App` repository, run the following:

```bash
# 1. Add modified and new files
git add README.md .gitignore HowTo.md

# 2. Commit the changes
git commit -m "docs: update public documentation and publishing guide"

# 3. Push to the public repository
git push origin main
```

---

## 👥 Cloning the Repository with Submodules
Since the public `App` repository is linked as a submodule in the private `Code` repository, standard clones will not pull this folder automatically. Use one of these methods:

### Method A: Clone recursively (recommended for new setups)
```bash
git clone --recursive https://github.com/Bandan-Kumar-Mahto/LocalizerHelper.git
```

### Method B: Initialize submodules (if already cloned)
If you already cloned the repository without the recursive flag, pull down the `App` folder using:
```bash
git submodule update --init --recursive
```

---

## 📦 Publishing a New Release & Uploading `.dmg`

### Method A: Using the GitHub Web UI (No tools required)
1. Navigate to the public repository in your browser: `https://github.com/Bandan-Kumar-Mahto/StringPilot-Xcode-Localization-Wizard`
2. Click **Releases** on the right sidebar, then click **Draft a new release**.
3. Choose a tag version (e.g., `v1.0.0`).
4. Give it a title (e.g., `StringPilot v1.0.0`).
5. Drag and drop your built `StringPilot.dmg` file into the attachment box.
6. Click **Publish release**.

### Method B: Using GitHub CLI (`gh` tool)
If you have the GitHub CLI installed, run this command from the root of the `App` folder:
```bash
gh release create v1.0.0 ./StringPilot.dmg --title "StringPilot v1.0.0" --notes "Initial public release of StringPilot Xcode Localization Wizard"
```

---

## 💿 Building a Premium Aligned DMG
By default, the `build_release.sh` script will package the application using standard macOS `hdiutil`. To generate a beautifully aligned macOS drag-and-drop DMG:

1. Install **`create-dmg`** via Homebrew:
   ```bash
   brew install create-dmg
   ```
2. Run the script:
   ```bash
   ./build_release.sh
   ```
The script will automatically detect `create-dmg` and generate a professionally formatted distribution DMG with custom window sizes and correct layout coordinates.

