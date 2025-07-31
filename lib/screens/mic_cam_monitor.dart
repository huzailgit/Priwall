import 'package:flutter/material.dart';
import 'package:pri_wall/models/app_usage_log.dart';
import 'package:pri_wall/widgets/threat_alert_card.dart';

class MicCamMonitorScreen extends StatefulWidget {
  const MicCamMonitorScreen({super.key});

  @override
  State<MicCamMonitorScreen> createState() => _MicCamMonitorScreenState();
}

class _MicCamMonitorScreenState extends State<MicCamMonitorScreen> {
  bool _alwaysListen = false;
  final List<AppUsageLog> _logs = [
    AppUsageLog(
      appName: "Facebook",
      packageName: "com.facebook.katana",
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      isMic: true,
      duration: const Duration(seconds: 30),
    ),
    AppUsageLog(
      appName: "Instagram",
      packageName: "com.instagram.android",
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      isMic: false,
      duration: const Duration(minutes: 2),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mic & Camera Monitor'),
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Always Monitor'),
            subtitle: const Text('Continuously watch for mic/camera access'),
            value: _alwaysListen,
            onChanged: (value) => setState(() => _alwaysListen = value),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'RECENT ACCESS EVENTS',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _logs.length,
              itemBuilder: (context, index) {
                final log = _logs[index];
                return ThreatAlertCard(
                  title: log.appName,
                  status: '${log.isMic ? 'Mic' : 'Camera'} accessed '
                      '${_formatTime(log.timestamp)} for '
                      '${log.duration.inSeconds}s',
                  icon: log.isMic ? Icons.mic : Icons.videocam,
                  color: Colors.orange,
                  onTap: () => _showAppActions(log.packageName),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) return 'just now';
    if (difference.inHours < 1) return '${difference.inMinutes} min ago';
    if (difference.inDays < 1) return '${difference.inHours} hours ago';
    return '${difference.inDays} days ago';
  }

  void _showAppActions(String packageName) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.block),
            title: const Text('Block App'),
            onTap: () {
              // Implement block logic
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('App Info'),
            onTap: () {
              // Show app info
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.close),
            title: const Text('Cancel'),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
