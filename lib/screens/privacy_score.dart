import 'package:flutter/material.dart';

class PrivacyScoreScreen extends StatelessWidget {
  const PrivacyScoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy IQ Score'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue[900]!, Colors.blue[700]!],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text(
                    'YOUR PRIVACY IQ',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 200,
                        height: 200,
                        child: CircularProgressIndicator(
                          value: 0.82,
                          strokeWidth: 12,
                          color: Colors.lightGreenAccent,
                          backgroundColor: Colors.white24,
                        ),
                      ),
                      const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '82',
                            style: TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Excellent',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Better than 92% of users',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'WEEKLY CHALLENGES',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 16),
            _buildChallengeTile(
              'Block 3 tracking domains',
              '0/3 completed',
              0.0,
              Icons.block,
            ),
            _buildChallengeTile(
              'Revoke location from 2 apps',
              '1/2 completed',
              0.5,
              Icons.location_off,
            ),
            _buildChallengeTile(
              'Scan for BLE trackers',
              'Not started',
              0.0,
              Icons.radar,
            ),
            const SizedBox(height: 24),
            const Text(
              'BADGES EARNED',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBadge('Invisible', Icons.visibility_off, true),
                _buildBadge('Shielded', Icons.shield, true),
                _buildBadge('Paranoid Pro', Icons.security, false),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChallengeTile(
      String title, String subtitle, double progress, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey[200],
          color: Colors.green,
        ),
        trailing: Text(subtitle),
      ),
    );
  }

  Widget _buildBadge(String title, IconData icon, bool earned) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: earned ? Colors.blue[800] : Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: earned ? Colors.white : Colors.grey[500],
            size: 30,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            color: earned ? Colors.black : Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
