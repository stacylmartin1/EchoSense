# Changelog

All notable changes to EchoSense are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

## [1.1.2] - 2026-12-13

### Android

Version 1.1.2 (versionCode 21).

#### Fixed

- Camera failed to start on Android 17 (API 37) devices whose cameras report the
  new dynamic range profiles (8192, 16384). Binding the camera threw
  `NullPointerException: Dynamic range profile cannot be converted to a
  DynamicRange object: 8192`, leaving no preview on the Navigate (including
  Safety), Currency, Read, Magnifier and Translate screens. Affected both debug
  and R8 release builds.

#### Changed

- Release builds are now shrunk and obfuscated with R8, which Google Play
  requires (its DEX code optimization check flagged 0% obfuscation). Keep rules
  in `app/proguard-rules.pro` preserve the names looked up at runtime: the model
  allowlist classes parsed by Gson, `DownloadWorker`, protobuf settings fields,
  and the LiteRT-LM, MediaPipe, Tesseract and TFLite wrappers called from native
  code. The app bundle carries the R8 mapping file, so Play Console shows
  readable crash stack traces.
- Upgraded CameraX (`camera-core`, `camera-camera2`, `camera-lifecycle`,
  `camera-view`) from 1.4.2 to 1.5.3, which includes the Android 17 dynamic range
  fix from CameraX 1.5.2. CameraX now logs a warning for unknown profiles
  (`DynamicRangesCompatApi33Impl: Dynamic range profile cannot be converted…`)
  and skips them instead of crashing.
- Replaced the deprecated `setTargetResolution(Size(768, 768))` with a
  `ResolutionSelector` (768×768 target, closest-higher-then-lower fallback) in
  `NavigationAssistanceScreen` (image capture) and `DocumentReaderScreen` (image
  analysis). CameraX's default 4:3 aspect ratio preference now applies, so the
  selected stream size may differ slightly from before (for example 1280×960 on
  the emulator).
