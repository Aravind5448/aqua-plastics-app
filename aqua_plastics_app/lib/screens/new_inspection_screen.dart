import 'package:flutter/material.dart';
import '../models/inspection.dart';
import '../models/machine.dart';
import '../services/firestore_service.dart';
import '../services/auth_service.dart';

class NewInspectionScreen extends StatefulWidget {
  final FirestoreService firestore;
  final AuthService auth;

  const NewInspectionScreen({super.key, required this.firestore, required this.auth});

  @override
  State<NewInspectionScreen> createState() => _NewInspectionScreenState();
}

class _NewInspectionScreenState extends State<NewInspectionScreen> {
  int _step = 0;
  Machine? _selectedMachine;
  final _formKeys = GlobalKey<FormState>();

  final _partNameCtrl = TextEditingController();
  final _partNumberCtrl = TextEditingController();
  final _materialCtrl = TextEditingController();
  final _colorCtrl = TextEditingController();
  final _cavityCtrl = TextEditingController();
  final _partWeightCtrl = TextEditingController();
  final _runnerWeightCtrl = TextEditingController();
  final _overallWeightCtrl = TextEditingController();
  final _commonRemarksCtrl = TextEditingController();

  List<CheckpointStatus> _checkpoints = [];
  String _sampleSize = '';
  int _selectedHour = 0;

  @override
  void initState() {
    super.initState();
    _checkpoints = Inspection.checkpointNames
        .map((n) => CheckpointStatus(checkpoint: n))
        .toList();
  }

  void _toggleStatus(int checkpointIndex) {
    setState(() {
      final hourField = Inspection.hours[_selectedHour];
      final current = _checkpoints[checkpointIndex];
      final val = _getHourValue(current, hourField);
      if (val == '-') {
        _setHourValue(current, hourField, 'ok');
      } else if (val == 'ok') {
        _setHourValue(current, hourField, 'na');
      } else {
        _setHourValue(current, hourField, '-');
      }
    });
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

  void _setHourValue(CheckpointStatus c, String hour, String val) {
    switch (hour) {
      case 'hour08': c.hour08 = val; break;
      case 'hour09': c.hour09 = val; break;
      case 'hour10': c.hour10 = val; break;
      case 'hour11': c.hour11 = val; break;
      case 'hour12': c.hour12 = val; break;
      case 'hour13': c.hour13 = val; break;
      case 'hour14': c.hour14 = val; break;
      case 'hour15': c.hour15 = val; break;
      case 'hour16': c.hour16 = val; break;
      case 'hour17': c.hour17 = val; break;
      case 'hour18': c.hour18 = val; break;
      case 'hour19': c.hour19 = val; break;
    }
  }

  int _countStatus(String status) {
    int count = 0;
    for (final c in _checkpoints) {
      for (final h in Inspection.hours) {
        if (_getHourValue(c, h) == status) count++;
      }
    }
    return count;
  }

  Future<void> _submit() async {
    final ok = _countStatus('ok');
    final na = _countStatus('na');

    final inspection = Inspection(
      machineId: _selectedMachine!.id,
      machineName: _selectedMachine!.name,
      date: DateTime.now().toIso8601String().substring(0, 10),
      workerId: widget.auth.currentUser?.uid ?? '',
      workerName: widget.auth.currentUser?.phoneNumber ?? '',
      partName: _partNameCtrl.text,
      partNumber: _partNumberCtrl.text,
      material: _materialCtrl.text,
      color: _colorCtrl.text,
      cavity: _cavityCtrl.text,
      partWeight: _partWeightCtrl.text,
      runnerWeight: _runnerWeightCtrl.text,
      overallWeight: _overallWeightCtrl.text,
      sampleSize: _sampleSize,
      status: 'submitted',
      commonRemarks: _commonRemarksCtrl.text,
      okCount: ok,
      naCount: na,
      checkpoints: _checkpoints,
    );

    await widget.firestore.saveInspection(inspection);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Inspection submitted!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Step ${_step + 1} of 3'),
        actions: [
          if (_step > 0)
            TextButton(
              onPressed: () => setState(() => _step--),
              child: const Text('Back'),
            ),
        ],
      ),
      body: Stepper(
        currentStep: _step,
        onStepContinue: () {
          if (_step < 2) {
            setState(() => _step++);
          } else {
            _submit();
          }
        },
        onStepCancel: _step > 0 ? () => setState(() => _step--) : null,
        controlsBuilder: (context, details) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              children: [
                if (_step < 2)
                  ElevatedButton(
                    onPressed: details.onStepContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    ),
                    child: const Text('Next', style: TextStyle(fontSize: 18)),
                  )
                else
                  ElevatedButton(
                    onPressed: details.onStepContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    ),
                    child: const Text('Submit', style: TextStyle(fontSize: 18)),
                  ),
                if (_step > 0) ...[
                  const SizedBox(width: 16),
                  TextButton(
                    onPressed: details.onStepCancel,
                    child: const Text('Back', style: TextStyle(fontSize: 18)),
                  ),
                ],
              ],
            ),
          );
        },
        steps: [
          Step(
            title: const Text('Select Machine & Part'),
            isActive: _step == 0,
            content: _buildStep1(),
          ),
          Step(
            title: const Text('Hourly Checks'),
            isActive: _step == 1,
            content: _buildStep2(),
          ),
          Step(
            title: const Text('Review & Submit'),
            isActive: _step == 2,
            content: _buildStep3(),
          ),
        ],
      ),
    );
  }

  Widget _buildStep1() {
    return Form(
      key: _formKeys,
      child: Column(
        children: [
          StreamBuilder<List<Machine>>(
            stream: widget.firestore.getMachines(),
            builder: (context, snapshot) {
              final machines = snapshot.data ?? Machine.defaults;
              return DropdownButtonFormField<Machine>(
                value: _selectedMachine,
                decoration: _inputDec('Select Machine'),
                isExpanded: true,
                items: machines.map((m) => DropdownMenuItem(
                  value: m,
                  child: Text('${m.name} - ${m.id}', style: const TextStyle(fontSize: 18)),
                )).toList(),
                onChanged: (v) => setState(() => _selectedMachine = v),
                validator: (v) => v == null ? 'Select a machine' : null,
              );
            },
          ),
          const SizedBox(height: 12),
          TextField(controller: _partNameCtrl, decoration: _inputDec('Part Name'), style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 12),
          TextField(controller: _partNumberCtrl, decoration: _inputDec('Part Number'), style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 12),
          TextField(controller: _materialCtrl, decoration: _inputDec('Material'), style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 12),
          TextField(controller: _colorCtrl, decoration: _inputDec('Color'), style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 12),
          TextField(controller: _cavityCtrl, decoration: _inputDec('Cavity'), keyboardType: TextInputType.number, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 12),
          TextField(controller: _partWeightCtrl, decoration: _inputDec('Part Weight'), keyboardType: TextInputType.number, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 12),
          TextField(controller: _runnerWeightCtrl, decoration: _inputDec('Runner Weight'), keyboardType: TextInputType.number, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 12),
          TextField(controller: _overallWeightCtrl, decoration: _inputDec('Overall Weight'), keyboardType: TextInputType.number, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _sampleSize.isEmpty ? null : _sampleSize,
            decoration: _inputDec('Sample Size'),
            items: const [
              DropdownMenuItem(value: 'Single', child: Text('Single', style: TextStyle(fontSize: 18))),
              DropdownMenuItem(value: 'Multiple', child: Text('Multiple', style: TextStyle(fontSize: 18))),
            ],
            onChanged: (v) => setState(() => _sampleSize = v ?? ''),
          ),
        ],
      ),
    );
  }

  Widget _buildStep2() {
    return Column(
      children: [
        SizedBox(
          height: 48,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: Inspection.hourLabels.length,
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: ChoiceChip(
                label: Text(Inspection.hourLabels[i],
                    style: TextStyle(fontSize: 14, color: _selectedHour == i ? Colors.white : Colors.black)),
                selected: _selectedHour == i,
                selectedColor: Colors.blue,
                onSelected: (_) => setState(() => _selectedHour = i),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text('Hour: ${Inspection.hourLabels[_selectedHour]}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const Divider(),
        Expanded(
          child: ListView.builder(
            itemCount: _checkpoints.length,
            itemBuilder: (_, i) {
              final val = _getHourValue(_checkpoints[i], Inspection.hours[_selectedHour]);
              Color bg;
              IconData icon;
              if (val == 'ok') {
                bg = Colors.green;
                icon = Icons.check_circle;
              } else if (val == 'na') {
                bg = Colors.red;
                icon = Icons.cancel;
              } else {
                bg = Colors.grey.shade300;
                icon = Icons.remove_circle_outline;
              }
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 2),
                child: ListTile(
                  title: Text(_checkpoints[i].checkpoint,
                      style: const TextStyle(fontSize: 16)),
                  trailing: GestureDetector(
                    onTap: () => _toggleStatus(i),
                    child: Container(
                      width: 80,
                      height: 48,
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(icon, color: Colors.white, size: 20),
                          const SizedBox(width: 4),
                          Text(val.toUpperCase(),
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16)),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        TextField(
          controller: _commonRemarksCtrl,
          decoration: _inputDec('Common Remarks'),
          maxLines: 2,
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildStep3() {
    final ok = _countStatus('ok');
    final na = _countStatus('na');
    final total = ok + na;
    return SingleChildScrollView(
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text('Machine: ${_selectedMachine?.name ?? ""}',
                      style: const TextStyle(fontSize: 18)),
                  Text('Part: ${_partNameCtrl.text}',
                      style: const TextStyle(fontSize: 18)),
                  Text('Date: ${DateTime.now().toIso8601String().substring(0, 10)}',
                      style: const TextStyle(fontSize: 18)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _StatCard(label: 'OK', count: ok, color: Colors.green),
              _StatCard(label: 'NA', count: na, color: Colors.red),
              _StatCard(label: 'Total', count: total, color: Colors.blue),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Checkpoints Summary:',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ...List.generate(_checkpoints.length, (i) {
                    final c = _checkpoints[i];
                    List<String> okH = [];
                    List<String> naH = [];
                    for (int h = 0; h < Inspection.hours.length; h++) {
                      final v = _getHourValue(c, Inspection.hours[h]);
                      if (v == 'ok') okH.add(Inspection.hourLabels[h]);
                      else if (v == 'na') naH.add(Inspection.hourLabels[h]);
                    }
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text(
                        '${c.checkpoint}: OK[${okH.length}] NA[${naH.length}]',
                        style: const TextStyle(fontSize: 14),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDec(String label) => InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    filled: true,
  );
}

class _StatCard extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  const _StatCard({required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withAlpha(30),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            Text('$count',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: color)),
            Text(label, style: TextStyle(fontSize: 16, color: color)),
          ],
        ),
      ),
    );
  }
}
