import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/report_model.dart';

class ReportService {
  final _col = FirebaseFirestore.instance.collection('reportes');

  // US-12: Stream de todos los reportes, ordenados por fecha desc
  Stream<List<ReportModel>> getAll() {
    return _col
        .orderBy('fecha', descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => ReportModel.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  // US-13: Un reporte por ID
  Future<ReportModel?> getById(String id) async {
    final doc = await _col.doc(id).get();
    if (!doc.exists) return null;
    return ReportModel.fromMap(doc.id, doc.data()!);
  }
}
