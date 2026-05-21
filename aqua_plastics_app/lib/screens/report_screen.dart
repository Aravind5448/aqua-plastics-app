import 'package:flutter/material.dart';
import '../models/inspection.dart';

class ReportScreen extends StatelessWidget {
  final Inspection inspection;

  const ReportScreen({super.key, required this.inspection});

  Color _statusColor(String s) {
    switch (s) {
      case 'ok': return Colors.green;
      case 'na': return Colors.red;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inspection Report')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Column(
                children: [
                  Text('AQUA PLASTICS',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('PROCESS INSPECTION LOGBOOK',
                      style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
            const Divider(),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 8,
                  children: [
                    _detail('Machine', inspection.machineName),
                    _detail('Machine No', inspection.machineId),
                    _detail('Date', inspection.date),
                    _detail('Part Name', inspection.partName),
                    _detail('Part No', inspection.partNumber),
                    _detail('Material', inspection.material),
                    _detail('Color', inspection.color),
                    _detail('Cavity', inspection.cavity),
                    _detail('Part Weight', inspection.partWeight),
                    _detail('Runner Weight', inspection.runnerWeight),
                    _detail('Overall Weight', inspection.overallWeight),
                    _detail('Sample Size', inspection.sampleSize),
                    _detail('Status', inspection.status.toUpperCase()),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (inspection.changeovers.isNotEmpty) ...[
              const Text('Changeovers:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Card(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('Part')), DataColumn(label: Text('Material')),
                      DataColumn(label: Text('Color')), DataColumn(label: Text('Cavity')),
                      DataColumn(label: Text('Time')), DataColumn(label: Text('PW')),
                      DataColumn(label: Text('RW')), DataColumn(label: Text('OW')),
                    ],
                    rows: inspection.changeovers.map((c) => DataRow(cells: [
                      DataCell(Text(c.partName)), DataCell(Text(c.material)),
                      DataCell(Text(c.color)), DataCell(Text(c.cavity)),
                      DataCell(Text(c.changeTime)), DataCell(Text(c.partWeight)),
                      DataCell(Text(c.runnerWeight)), DataCell(Text(c.overallWeight)),
                    ])).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            const Text('Checkpoints:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 8,
                columns: [
                  const DataColumn(label: Text('#')), const DataColumn(label: Text('Check Point')),
                  ...Inspection.hourLabels.map((l) => DataColumn(label: Text(l, style: const TextStyle(fontSize: 10)))),
                  const DataColumn(label: Text('Remarks')),
                ],
                rows: List.generate(inspection.checkpoints.length, (i) {
                  final c = inspection.checkpoints[i];
                  return DataRow(cells: [
                    DataCell(Text('${i + 1}')),
                    DataCell(SizedBox(width: 100, child: Text(c.checkpoint, style: const TextStyle(fontSize: 12)))),
                    ...Inspection.hours.map((h) => DataCell(Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: _statusColor(_getHourValue(c, h)).withAlpha(60),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(_getHourValue(c, h).toUpperCase(),
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                    ))),
                    DataCell(SizedBox(width: 80, child: Text(c.remarks, style: const TextStyle(fontSize: 10)))),
                  ]);
                }),
              ),
            ),
            if (inspection.commonRemarks.isNotEmpty) ...[
              const SizedBox(height: 8),
              Card(
                child: ListTile(
                  title: const Text('Common Remarks'),
                  subtitle: Text(inspection.commonRemarks),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _getHourValue(CheckpointStatus c, String hour) {
    final map = {
      'hour08': c.hour08, 'hour09': c.hour09, 'hour10': c.hour10,
      'hour11': c.hour11, 'hour12': c.hour12, 'hour13': c.hour13,
      'hour14': c.hour14, 'hour15': c.hour15, 'hour16': c.hour16,
      'hour17': c.hour17, 'hour18': c.hour18, 'hour19': c.hour19,
    };
    return map[hour] ?? '-';
  }

  Widget _detail(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(value.isEmpty ? '-' : value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
