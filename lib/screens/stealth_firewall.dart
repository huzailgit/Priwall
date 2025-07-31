import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pri_wall/services/firewall.dart';

class StealthFirewallScreen extends StatelessWidget {
  const StealthFirewallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firewall = Provider.of<FirewallService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stealth Firewall'),
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Enable Firewall'),
            subtitle: Text(firewall.isActive
                ? 'Blocking ${firewall.blockedDomains.length} trackers'
                : 'Firewall is inactive'),
            value: firewall.isActive,
            onChanged: (value) =>
                value ? firewall.activate() : firewall.deactivate(),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'BLOCKED TRACKING DOMAINS',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: firewall.blockedDomains.length,
              itemBuilder: (context, index) {
                final domain = firewall.blockedDomains[index];
                return ListTile(
                  leading: const Icon(Icons.block, color: Colors.red),
                  title: Text(domain),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => firewall.removeBlockedDomain(domain),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('ADD CUSTOM DOMAIN'),
              onPressed: () => _addCustomDomain(context, firewall),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _addCustomDomain(BuildContext context, FirewallService firewall) {
    final domainController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Block New Domain'),
        content: TextField(
          controller: domainController,
          decoration: const InputDecoration(
            hintText: 'e.g., analytics.example.com',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (domainController.text.isNotEmpty) {
                firewall.addBlockedDomain(domainController.text);
                Navigator.pop(context);
              }
            },
            child: const Text('Block'),
          ),
        ],
      ),
    );
  }
}
