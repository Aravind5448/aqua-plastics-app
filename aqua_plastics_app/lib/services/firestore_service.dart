import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/inspection.dart';
import '../models/machine.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> saveInspection(Inspection inspection) async {
    final docRef = inspection.id.isEmpty
        ? _db.collection('inspections').doc()
        : _db.collection('inspections').doc(inspection.id);
    inspection.id = docRef.id;
    await docRef.set(inspection.toJson());
  }

  Future<void> updateInspection(Inspection inspection) async {
    await _db.collection('inspections').doc(inspection.id).update({
      'status': inspection.status,
      'okCount': inspection.okCount,
      'naCount': inspection.naCount,
      'checkpoints': inspection.checkpoints.map((e) => e.toJson()).toList(),
      'changeovers': inspection.changeovers.map((e) => e.toJson()).toList(),
      'commonRemarks': inspection.commonRemarks,
    });
  }

  Stream<List<Inspection>> getInspections(String workerId) {
    return _db
        .collection('inspections')
        .where('workerId', isEqualTo: workerId)
        .orderBy('submittedAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) {
              final data = d.data();
              data['id'] = d.id;
              return Inspection.fromJson(data);
            }).toList());
  }

  Stream<List<Inspection>> getAllInspections() {
    return _db
        .collection('inspections')
        .orderBy('submittedAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) {
              final data = d.data();
              data['id'] = d.id;
              return Inspection.fromJson(data);
            }).toList());
  }

  Stream<List<Inspection>> getInspectionsByDate(String date) {
    return _db
        .collection('inspections')
        .where('date', isEqualTo: date)
        .orderBy('machineName')
        .snapshots()
        .map((snap) => snap.docs.map((d) {
              final data = d.data();
              data['id'] = d.id;
              return Inspection.fromJson(data);
            }).toList());
  }

  Future<void> seedMachines() async {
    final existing = await _db.collection('machines').limit(1).get();
    if (existing.docs.isNotEmpty) return;
    for (final m in Machine.defaults) {
      await _db.collection('machines').doc(m.id).set(m.toJson());
    }
  }

  Stream<List<Machine>> getMachines() {
    return _db.collection('machines').snapshots().map((snap) =>
        snap.docs.map((d) => Machine.fromJson(d.data())).toList());
  }
}
