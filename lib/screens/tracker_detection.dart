import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pri_wall/services/ble_scanner.dart';
import 'package:pri_wall/widgets/radar_animation.dart';

class TrackerDetectionScreen extends StatelessWidget {
  const TrackerDetectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bleScanner = Provider.of<BleScanner>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tracker Detection'),
      ),
      body: Column(
        children: [
          // Radar Animation
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: RadarAnimation(),
          ),

          // Scan Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: ElevatedButton(
              onPressed: bleScanner.isScanning
                  ? bleScanner.stopScan
                  : bleScanner.startScan,
              child: Text(bleScanner.isScanning ? 'STOP SCAN' : 'START SCAN'),
            ),
          ),

          // Device List
          Expanded(
            child: ListView.builder(
              itemCount: bleScanner.foundDevices.length,
              itemBuilder: (context, index) {
                final device = bleScanner.foundDevices[index];
                return ListTile(
                  leading: const Icon(Icons.bluetooth),
                  title: Text(
                      device.name.isEmpty ? 'Unknown Device' : device.name),
                  subtitle: Text(device.id.toString()),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check),
                        onPressed: () => bleScanner.markAsSafe(device),
                      ),
                      IconButton(
                        icon: const Icon(Icons.warning),
                        onPressed: () => bleScanner.reportSuspicious(device),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
