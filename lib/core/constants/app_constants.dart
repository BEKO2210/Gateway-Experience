/// App-wide constants for the Gateway Experience application.
class AppConstants {
  AppConstants._();

  /// Application name
  static const String appName = 'Gateway Experience';

  /// Application version
  static const String appVersion = '1.0.0';

  /// Focus Level identifiers
  static const int focusLevel3 = 3;
  static const int focusLevel10 = 10;
  static const int focusLevel12 = 12;

  /// Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 600);

  /// Audio settings defaults
  static const int defaultSampleRate = 44100;
  static const int defaultBitDepth = 16;
}
