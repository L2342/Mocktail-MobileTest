import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final _col = FirebaseFirestore.instance.collection('usuarios');

  Future<Map<String, dynamic>?> getById(String uid) async {
    final doc = await _col.doc(uid).get();
    if (!doc.exists) return null;
    return doc.data();
  }
}
