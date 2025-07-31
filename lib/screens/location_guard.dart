import 'package:flutter/material.dart';
import 'package:pri_wall/services/location_guard.dart';

class LocationGuardScreen extends StatefulWidget {
  const LocationGuardScreen({super.key});

  @override
  State<LocationGuardScreen> createState() => _LocationGuardScreenState();
}

class _LocationGuardScreenState extends State<LocationGuardScreen> {
  List<String> _locationApps = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchLocationApps();
  }

  Future<void> _fetchLocationApps() async {
    // On iOS, this will likely return an empty list due to platform restrictions.
    final apps = await LocationGuard.getAppsWithLocationAccess();
    if (!mounted) return;
    setState(() {
      _locationApps = apps;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Location Guard'),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'APPS WITH LOCATION PERMISSION',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _locationApps.isEmpty
                    ? const Center(
                        child: Padding(
                        padding: EdgeInsets.all(24.0),
                        child: Text(
                          'No apps with location access found, or this feature is not supported on your OS.',
                          textAlign: TextAlign.center,
                        ),
                      ))
                    : ListView.builder(
                        itemCount: _locationApps.length,
                        itemBuilder: (context, index) {
                          final packageName = _locationApps[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            child: ListTile(
                              leading: const Icon(Icons.location_on,
                                  color: Colors.red),
                              title: Text(packageName),
                              subtitle: const Text('Has location permission'),
                              trailing: IconButton(
                                icon:
                                    const Icon(Icons.block, color: Colors.red),
                                onPressed: () =>
                                    _revokeLocationAccess(packageName),
                              ),
                            ),
                          );
                        },
                      ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.map),
              label: const Text('VIEW LOCATION HEATMAP'),
              onPressed: _showHeatmap,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _revokeLocationAccess(String packageName) {
    // In a real app, this would trigger a platform channel call
    // to open the app's settings page.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Revoke access for $packageName in settings.')),
    );
  }

  void _showHeatmap() {
    // This would navigate to a new screen to show a map visualization.
    // Not implemented for this example.
  }
}
