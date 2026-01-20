import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/materi_model.dart';

final materiProvider = StreamProvider<List<MateriModel>>((ref) {
  return FirebaseFirestore.instance
      .collection('Materi')
      .snapshots()
      .map((snapshot) {
    return snapshot.docs
        .map((doc) => MateriModel.fromMap(doc.data()))
        .toList();
  });
});
