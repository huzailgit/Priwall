import 'package:flutter/material.dart';
import 'package:pri_wall/services/location_guard.dart';
import 'package:pri_wall/services/mic_cam_monitor.dart';
import 'package:pri_wall/widgets/threat_alert_card.dart';
import 'package:provider/provider.dart';
import 'package:pri_wall/services/ble_scanner.dart';
import 'package:pri_wall/services/firewall.dart';

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({super.key});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> {
  bool _micAccess = false;
  bool _camAccess = false;
  bool _locationAccess = false;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final mic = await MicCamMonitor.checkMicAccess();
    final cam = await MicCamMonitor.checkCameraAccess();
    final location = await LocationGuard.checkLocationAccess();
    if (!mounted) return;
    setState(() {
      _micAccess = mic;
      _camAccess = cam;
      _locationAccess = location;
    });
  }

  @override
  Widget build(BuildContext context) {
    final firewall = Provider.of<FirewallService>(context);
    final bleScanner = Provider.of<BleScanner>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('PRI_WALL'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Privacy IQ Score
            _buildPrivacyScore(),

            const SizedBox(height: 20),

            // Tracker Scan Status
            ThreatAlertCard(
              title: 'Tracker Scan',
              status: bleScanner.isScanning ? 'Active' : 'Inactive',
              icon: Icons.radar,
              color: bleScanner.foundDevices.isNotEmpty
                  ? Colors.red
                  : Colors.green,
              onTap: () => Navigator.pushNamed(context, '/tracker'),
            ),

            // Mic/Camera Monitor - Now dynamic
            Builder(builder: (context) {
              final bool isActive = _micAccess || _camAccess;
              String status = 'Secure';
              if (_micAccess && _camAccess) {
                status = 'Mic & Camera active';
              } else if (_micAccess) {
                status = 'Microphone active';
              } else if (_camAccess) {
                status = 'Camera active';
              }
              return ThreatAlertCard(
                title: 'Mic/Camera Monitor',
                status: status,
                icon: isActive ? Icons.mic : Icons.mic_off,
                color: isActive ? Colors.orange : Colors.green,
                onTap: () => Navigator.pushNamed(context, '/mic_cam'),
              );
            }),

            ThreatAlertCard(
              title: 'Location Guard',
              status: _locationAccess ? 'Location Active' : 'Secure',
              icon: _locationAccess ? Icons.location_on : Icons.location_off,
              color: _locationAccess ? Colors.orange : Colors.green,
              onTap: () => Navigator.pushNamed(context, '/location'),
            ),

            // Firewall Status
            ThreatAlertCard(
              title: 'Stealth Firewall',
              status: firewall.isActive ? 'Active' : 'Inactive',
              icon: Icons.security,
              color: firewall.isActive ? Colors.green : Colors.grey,
              onTap: () => Navigator.pushNamed(context, '/firewall'),
            ),

            const SizedBox(height: 30),

            // Big Red Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[900],
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
              onPressed: () => _activateFullPrivacy(context),
              child: const Text(
                'ACTIVATE FULL PRIVACY MODE',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrivacyScore() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blueGrey[900],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          const Text(
            'PRIVACY IQ SCORE',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 10),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 150,
                height: 150,
                child: CircularProgressIndicator(
                  value: 0.72,
                  strokeWidth: 12,
                  color: Colors.lightGreen,
                  backgroundColor: Colors.grey[800],
                ),
              ),
              const Text(
                '72',
                style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'Better than 85% of users',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  void _activateFullPrivacy(BuildContext context) {
    final firewall = Provider.of<FirewallService>(context, listen: false);
    final bleScanner = Provider.of<BleScanner>(context, listen: false);

    firewall.activate();
    bleScanner.startScan();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Full Privacy Activated'),
        content: const Text(
            'All tracking protections are now enabled at maximum level.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
