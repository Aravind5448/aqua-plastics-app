import 'package:flutter/material.dart';
import '../models/inspection.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';

class DashboardScreen extends StatelessWidget {
  final FirestoreService firestore;
  final AuthService auth;

  const DashboardScreen({super.key, required this.firestore, required this.auth});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AQUA PLASTICS', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await auth.signOut();
              if (context.mounted) Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 120,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/new-inspection'),
                icon: const Icon(Icons.add_circle, size: 40),
                label: const Text('New Inspection',
                    style: TextStyle(fontSize: 24)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                const Icon(Icons.history, size: 28),
                const SizedBox(width: 8),
                Text('My Inspections',
                    style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: StreamBuilder<List<Inspection>>(
                stream: firestore.getInspections(auth.currentUser?.uid ?? ''),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.inbox, size: 64, color: Colors.grey),
                          SizedBox(height: 16),
                          Text('No inspections yet',
                              style: TextStyle(fontSize: 18, color: Colors.grey)),
                          Text('Tap "New Inspection" to start',
                              style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    );
                  }
                  final inspections = snapshot.data!;
                  return ListView.builder(
                    itemCount: inspections.length,
                    itemBuilder: (_, i) => _InspectionCard(inspection: inspections[i]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InspectionCard extends StatelessWidget {
  final Inspection inspection;
  const _InspectionCard({required this.inspection});

  Color _statusColor() {
    switch (inspection.status) {
      case 'draft':
        return Colors.orange;
      case 'submitted':
        return Colors.blue;
      case 'reviewed':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _statusColor().withAlpha(30),
          child: Text(inspection.machineName.isNotEmpty
              ? inspection.machineName.substring(0, 2)
              : '??'),
        ),
        title: Text(inspection.machineName,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        subtitle: Text(
          '${inspection.partName} | ${inspection.date} | '
          'OK:${inspection.okCount} NA:${inspection.naCount}',
          style: const TextStyle(fontSize: 14),
        ),
        trailing: Chip(
          label: Text(inspection.status.toUpperCase(),
              style: const TextStyle(fontSize: 12, color: Colors.white)),
          backgroundColor: _statusColor(),
        ),
        onTap: () => Navigator.pushNamed(context, '/view-report',
            arguments: inspection),
      ),
    );
  }
}
