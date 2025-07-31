import 'package:flutter/services.dart';

/// A class to interact with the native location guard functionality.
class LocationGuard {
  static const MethodChannel _channel = MethodChannel('pri_wall/location');

  /// Checks if the app has been granted location access (Always or When In Use).
  ///
  /// Returns `true` if access is granted, `false` otherwise.
  /// Returns `false` and prints an error if the native call fails.
  static Future<bool> checkLocationAccess() async {
    try {
      final bool hasAccess = await _channel.invokeMethod('checkLocationAccess');
      return hasAccess;
    } on PlatformException catch (e) {
      print("Failed to check location access: '${e.message}'.");
      return false;
    }
  }

  /// Retrieves a list of app identifiers that have location access.
  ///
  /// NOTE: On iOS, this method is a placeholder and will return an empty list
  /// due to platform security restrictions.
  static Future<List<String>> getAppsWithLocationAccess() async {
    try {
      final List<dynamic>? apps =
          await _channel.invokeMethod('getLocationApps');
      return apps?.cast<String>() ?? [];
    } on PlatformException catch (e) {
      print("Failed to get location apps: '${e.message}'.");
      return [];
    }
  }
}
