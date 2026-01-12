# Flutter-specific ProGuard rules
# Add project specific ProGuard rules here.

# Keep Flutter wrapper classes
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Keep audio service classes
-keep class com.ryanheise.audioservice.** { *; }
