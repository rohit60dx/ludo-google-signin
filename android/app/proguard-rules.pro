# ---- FIX FOR OKHTTP AND SSL PROVIDERS ----

-dontwarn org.bouncycastle.**
-dontwarn org.conscrypt.**
-dontwarn org.openjsse.**

# Keep OkHttp classes
-keep class okhttp3.internal.** { *; }
-keep class okhttp3.** { *; }
