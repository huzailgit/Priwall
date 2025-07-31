import 'package:flutter/material.dart';

class FirewallService with ChangeNotifier {
  bool _isActive = false;
  List<String> _blockedDomains = [];
  List<String> _allowedApps = [];

  bool get isActive => _isActive;
  List<String> get blockedDomains => _blockedDomains;
  List<String> get allowedApps => _allowedApps;

  Future<void> initialize() async {
    // Load saved preferences
    _blockedDomains = [
      'google-analytics.com',
      'facebook.com',
      'doubleclick.net',
    ];
  }

  Future<void> activate() async {
    _isActive = true;
    notifyListeners();
    // Start VPN service via platform channel
  }

  Future<void> deactivate() async {
    _isActive = false;
    notifyListeners();
    // Stop VPN service
  }

  void addBlockedDomain(String domain) {
    _blockedDomains.add(domain);
    notifyListeners();
  }

  void removeBlockedDomain(String domain) {
    _blockedDomains.remove(domain);
    notifyListeners();
  }

  void addAllowedApp(String appId) {
    _allowedApps.add(appId);
    notifyListeners();
  }

  void removeAllowedApp(String appId) {
    _allowedApps.remove(appId);
    notifyListeners();
  }
}
