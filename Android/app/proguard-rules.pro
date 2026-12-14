# R8 rules for EchoSense. R8 shrinks, optimizes and obfuscates (renames) code in
# release builds. Everything below keeps a name that something looks up at runtime
# by its string, where renaming would break it.

# --- App code ---------------------------------------------------------------

# The model allowlist JSON is parsed with Gson, which matches JSON keys to field
# names by reflection. Renamed fields would come back null and the model list
# would be empty.
-keep class com.terranet.echosense.android.data.ModelAllowlist { <init>(...); <fields>; }
-keep class com.terranet.echosense.android.data.AllowedModel { <init>(...); <fields>; }
-keep class com.terranet.echosense.android.data.DefaultConfig { <init>(...); <fields>; }

# EchoSenseWorkerFactory recognizes the download worker by the end of its class
# name, and WorkManager stores that name with queued work, so work queued by an
# earlier version must still resolve after an update.
-keep class com.terranet.echosense.android.worker.DownloadWorker { <init>(...); }

# --- Protobuf lite (DataStore settings) -------------------------------------

# Generated lite messages are read and written through their field names.
-keepclassmembers class * extends com.google.protobuf.GeneratedMessageLite { <fields>; }

# --- Native libraries -------------------------------------------------------
# These call into Java from C/C++ by class, method and field name, which R8
# cannot see. Keeping them whole costs little: they are thin wrappers around
# native code.

# LiteRT-LM (on-device Gemma)
-keep class com.google.ai.edge.litertlm.** { *; }
# MediaPipe Tasks (object detection)
-keep class com.google.mediapipe.** { *; }
-dontwarn com.google.mediapipe.**
# Tesseract OCR
-keep class com.googlecode.tesseract.android.** { *; }
-keep class com.googlecode.leptonica.android.** { *; }
# TensorFlow Lite (Play services)
-keep class org.tensorflow.lite.** { *; }
-dontwarn org.tensorflow.lite.**

# --- Better crash reports ---------------------------------------------------

# Keep file and line numbers, so Play Console can map stack traces back to the
# source with the mapping file that is uploaded inside the app bundle.
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# --- Optional dependencies that are not bundled ------------------------------

# pdfbox-android only uses the JPEG 2000 decoder if that separate library is
# added; it is not, and PDF text extraction does not need it.
-dontwarn com.gemalto.jp2.JP2Decoder
