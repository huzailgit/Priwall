import 'package:flutter/material.dart';
import 'package:pri_wall/screens/home_dashboard.dart';
import 'package:pri_wall/screens/location_guard.dart';
import 'package:pri_wall/screens/mic_cam_monitor.dart';
import 'package:pri_wall/screens/settings.dart';
import 'package:pri_wall/screens/stealth_firewall.dart';
import 'package:pri_wall/screens/tracker_detection.dart';
import 'package:pri_wall/services/firewall.dart';
import 'package:pri_wall/services/ble_scanner.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services
  final firewallService = FirewallService();
  final bleScanner = BleScanner();

  await firewallService.initialize();
  await bleScanner.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => firewallService),
        ChangeNotifierProvider(create: (_) => bleScanner),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PRI_WALL',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        brightness: Brightness.dark,
        fontFamily: 'RobotoMono',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeDashboard(),
        '/settings': (context) => const SettingsScreen(),
        '/tracker': (context) => const TrackerDetectionScreen(),
        '/mic_cam': (context) => const MicCamMonitorScreen(),
        '/firewall': (context) => const StealthFirewallScreen(),
        '/location': (context) => LocationGuardScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
