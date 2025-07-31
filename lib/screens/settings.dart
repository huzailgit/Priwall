import 'package:flutter/material.dart';
import 'package:pri_wall/widgets/toggle_switch.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'GENERAL',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const ToggleSwitch(
            title: 'Start on Boot',
            subtitle: 'Launch protection when device starts',
            value: true,
          ),
          const ToggleSwitch(
            title: 'Dark Mode',
            subtitle: 'Switch between light and dark theme',
            value: true,
          ),
          const ToggleSwitch(
            title: 'Aggressive Mode',
            subtitle: 'Maximum protection (may impact battery)',
            value: false,
          ),
          const SizedBox(height: 24),
          const Text(
            'NOTIFICATIONS',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const ToggleSwitch(
            title: 'Tracker Alerts',
            subtitle: 'Notify when trackers are detected',
            value: true,
          ),
          const ToggleSwitch(
            title: 'Mic/Camera Access',
            subtitle: 'Alert when apps use mic/camera',
            value: true,
          ),
          const ToggleSwitch(
            title: 'Vibration Alerts',
            subtitle: 'Vibrate for critical alerts',
            value: true,
          ),
          const SizedBox(height: 24),
          const Text(
            'ADVANCED',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          ListTile(
            title: const Text('App Whitelist'),
            subtitle: const Text('Manage apps exempt from protection'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showWhitelist(context),
          ),
          ListTile(
            title: const Text('Reset All Settings'),
            subtitle: const Text('Restore default configurations'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _confirmReset(context),
          ),
          const SizedBox(height: 40),
          Center(
            child: Text(
              'PRI_WALL v1.0.0',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showWhitelist(BuildContext context) {
    // Show whitelist management
  }

  void _confirmReset(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Settings?'),
        content:
            const Text('This will restore all settings to default values.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Implement reset
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings reset successfully')),
              );
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
