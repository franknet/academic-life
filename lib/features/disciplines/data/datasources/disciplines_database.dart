import 'package:academic_life/features/disciplines/data/models/discipline_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DisciplinesDatabase {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addDiscipline(DisciplineModel discipline) async {
    await _firestore.collection('disciplines').add(discipline.toJson());
  }

  Future<void> updateDiscipline(DisciplineModel discipline) async {
    await _firestore
        .collection('disciplines')
        .doc(discipline.id)
        .update(discipline.toJson());
  }

  Future<void> deleteDiscipline(String id) async {
    await _firestore.collection('disciplines').doc(id).delete();
  }

  Stream<List<DisciplineModel>> getDisciplines() {
    return _firestore.collection('disciplines').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => DisciplineModel.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }
}
