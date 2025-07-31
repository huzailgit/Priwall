class AppUsageLog {
  final String appName;
  final String packageName;
  final DateTime timestamp;
  final bool isMic; // false means camera
  final Duration duration;

  AppUsageLog({
    required this.appName,
    required this.packageName,
    required this.timestamp,
    required this.isMic,
    required this.duration,
  });
}
