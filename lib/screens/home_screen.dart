
import 'package:flutter/material.dart';
import '../widgets/action_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SafeHer Dashboard'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'Your Safety, Our Priority',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ActionTile(
              title: 'Emergency SOS',
              icon: Icons.warning,
              onTap: () => showMessage(context, 'SOS Activated'),
            ),
            ActionTile(
              title: 'Live Location Tracking',
              icon: Icons.location_on,
              onTap: () => showMessage(context, 'Tracking Started'),
            ),
            ActionTile(
              title: 'Nearby Safe Zones',
              icon: Icons.local_hospital,
              onTap: () => showMessage(context, 'Safe Zones Opened'),
            ),
          ],
        ),
      ),
    );
  }
}
