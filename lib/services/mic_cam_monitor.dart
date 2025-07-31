import 'package:flutter/services.dart';

/// A class to interact with the native microphone and camera monitor.
class MicCamMonitor {
  static const MethodChannel _channel = MethodChannel('pri_wall/mic_cam');

  /// Checks if the app has been granted microphone access.
  ///
  /// Returns `true` if access is granted, `false` otherwise.
  /// Returns `false` and prints an error if the native call fails.
  static Future<bool> checkMicAccess() async {
    try {
      final bool hasAccess = await _channel.invokeMethod('checkMicAccess');
      return hasAccess;
    } on PlatformException catch (e) {
      print("Failed to check mic access: '${e.message}'.");
      return false;
    }
  }

  /// Checks if the app has been granted camera access.
  static Future<bool> checkCameraAccess() async {
    try {
      final bool hasAccess = await _channel.invokeMethod('checkCameraAccess');
      return hasAccess;
    } on PlatformException catch (e) {
      print("Failed to check camera access: '${e.message}'.");
      return false;
    }
  }
}