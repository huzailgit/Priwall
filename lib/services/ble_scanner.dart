import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BleScanner with ChangeNotifier {
  List<BluetoothDevice> _foundDevices = [];
  bool _isScanning = false;

  List<BluetoothDevice> get foundDevices => _foundDevices;
  bool get isScanning => _isScanning;

  Future<void> initialize() async {
    // Check if Bluetooth is available
    if (await FlutterBluePlus.isAvailable == false) {
      debugPrint("Bluetooth not supported");
      return;
    }
  }

  Future<void> startScan() async {
    _isScanning = true;
    notifyListeners();

    // Listen for scan results
    FlutterBluePlus.scanResults.listen((results) {
      _foundDevices = results.map((result) => result.device).toList();
      notifyListeners();
    });

    // Start scan
    await FlutterBluePlus.startScan(
      timeout: const Duration(seconds: 15),
      androidUsesFineLocation: false,
    );

    _isScanning = false;
    notifyListeners();
  }

  Future<void> stopScan() async {
    await FlutterBluePlus.stopScan();
    _isScanning = false;
    notifyListeners();
  }

  void markAsSafe(BluetoothDevice device) {
    // Implement logic to mark device as safe
    notifyListeners();
  }

  void reportSuspicious(BluetoothDevice device) {
    // Implement logic to report device
    notifyListeners();
  }
}
