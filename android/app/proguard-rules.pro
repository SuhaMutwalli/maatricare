# ===========================
# PROGUARD RULES FOR MAATRICARE
# ===========================

# --- TensorFlow Lite ---
-keep class org.tensorflow.lite.** { *; }
-dontwarn org.tensorflow.lite.**

# --- Flutter core ---
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugins.** { *; }

# --- Firebase & Google Play Services ---
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**

# --- Play Store SplitInstall / Deferred Components ---
-keep class com.google.android.play.core.splitinstall.** { *; }
-dontwarn com.google.android.play.core.splitinstall.**
-keep class com.google.android.play.core.splitcompat.** { *; }
-dontwarn com.google.android.play.core.splitcompat.**
-keep class com.google.android.play.core.tasks.** { *; }
-dontwarn com.google.android.play.core.tasks.**

# --- OkHttp / GRPC dependencies ---
-keep class com.squareup.okhttp.** { *; }
-dontwarn com.squareup.okhttp.**
-keep class io.grpc.** { *; }
-dontwarn io.grpc.**

# --- Reflection, common runtime types ---
-dontwarn java.lang.reflect.**
-keepattributes Signature, *Annotation*, Exceptions

# --- Your own app namespace (replace if needed) ---
-keep class com.example.maatricare.** { *; }

# --- Debug-friendly (keep code readable) ---
-dontshrink
-dontoptimize
