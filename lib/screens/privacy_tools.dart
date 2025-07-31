import 'package:flutter/material.dart';
import 'package:pri_wall/widgets/toggle_switch.dart';

class PrivacyToolsScreen extends StatelessWidget {
  const PrivacyToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Tools'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildToolCard(
            icon: Icons.security,
            title: 'App Reputation Scanner',
            subtitle: 'Scan installed apps for trackers and risky permissions',
            action: () => _scanApps(context),
          ),
          _buildToolCard(
            icon: Icons.restart_alt,
            title: '1-Tap Permission Reset',
            subtitle: 'Reset all risky permissions to default',
            action: () => _resetPermissions(context),
          ),
          _buildToolCard(
            icon: Icons.sensors,
            title: 'Sensor Access Watch',
            subtitle: 'Monitor accelerometer, gyroscope access',
            action: () => _showSensorAccess(context),
          ),
          const SizedBox(height: 16),
          const ToggleSwitch(
            title: 'Offline-Only Mode',
            subtitle: 'Disable all internet access temporarily',
            value: false,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => _scheduleLockdown(context),
            child: const Text('SCHEDULE PRIVACY LOCKDOWN'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback action,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon, size: 36, color: Colors.blue),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: action,
      ),
    );
  }

  void _scanApps(BuildContext context) {
    // Implement app scanning
  }

  void _resetPermissions(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Permissions'),
        content: const Text(
            'This will reset all risky permissions for all apps. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Implement permission reset
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Permissions reset successfully')),
              );
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  void _showSensorAccess(BuildContext context) {
    // Show sensor access
  }

  void _scheduleLockdown(BuildContext context) {
    // Implement scheduling
  }
}
