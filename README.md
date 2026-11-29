# 📱 Fuzion Academy – Standalone Android Native App

This is the **dedicated, standalone Android App project** for Fuzion Academy. It is completely isolated from the web application codebase, ensuring the web project remains untouched and clean.

---

## 🌟 Key Architecture & Features

- **Isolated & Lightweight**: Completely separate project with its own native Android Gradle configuration and mobile dependencies.
- **Always Cloud-Synced**: Points directly to the live production platform (`https://fuzion-academy.vercel.app`). When you update lessons, interactive games, or study materials on the website, the mobile app reflects those changes instantly without requiring an app store update.
- **Hardware Back Button Handling**: Enhanced `MainActivity.java` integrates with the WebView back-stack so tapping the phone's physical or gesture back button navigates through pages instead of exiting.
- **Full Media & Audio Permissions**:
  - `RECORD_AUDIO` & `MODIFY_AUDIO_SETTINGS` pre-configured for the **AI Speaking Coach**.
  - `READ_EXTERNAL_STORAGE` & `READ_MEDIA_IMAGES` pre-configured for PDF study materials and HTML activity uploads.
- **Smart Offline Fallback**: Bundled fallback screen (`www/index.html`) with an interactive "Retry Connection" handler if opened without cellular/WiFi connectivity.
- **Cloud APK Builder (GitHub Actions)**: Pre-configured CI/CD pipeline (`.github/workflows/build-apk.yml`) that compiles `.apk` and `.aab` bundles in the cloud for free with zero local Android Studio setup.

---

## 🚀 How to Build the APK

### Method 1: Cloud Build via GitHub Actions (Recommended — No Android Studio needed!)

1. Create a new repository on GitHub (e.g. `fuzion-academy-android`).
2. Run `push-to-github.bat` or push this folder to GitHub:
   ```bash
   git init
   git branch -M main
   git remote add origin https://github.com/<your-username>/fuzion-academy-android.git
   git add .
   git commit -m "feat: initial commit of standalone Fuzion Academy Android app"
   git push -u origin main
   ```
3. Go to the **Actions** tab in your GitHub repository.
4. You will see the **Build Android APK** workflow running.
5. In ~2 to 3 minutes, download your ready-to-install **`app-debug.apk`** and **`app-release.aab`** directly under **Artifacts**!

---

### Method 2: Local Build with Android Studio

1. Open **Android Studio**.
2. Select **Open** and choose the `android` folder inside this directory:  
   `d:\antigravity\fuzion-academy-android-app\android`
3. Wait for Gradle to sync.
4. Click **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
5. The output APK will be generated at:  
   `android/app/build/outputs/apk/debug/app-debug.apk`.

---

## 🛠️ App Configuration Reference

| Parameter | Value | Location |
| :--- | :--- | :--- |
| **App Name** | `Fuzion Academy` | `android/app/src/main/res/values/strings.xml` |
| **Package ID** | `com.fuzionacademy.app` | `capacitor.config.ts` & `build.gradle` |
| **Live Target URL** | `https://fuzion-academy.vercel.app` | `capacitor.config.ts` |
| **Offline Fallback** | `www/index.html` | `www/` & `android/app/src/main/assets/public/` |
| **CI/CD Pipeline** | GitHub Actions | `.github/workflows/build-apk.yml` |
