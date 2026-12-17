import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/disciplines/data/models/discipline_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DisciplinesDatabase {
  final FirebaseFirestore _firestore;
  final AuthFirebaseDataSource authDataSource;

  DisciplinesDatabase({
    required this.authDataSource,
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  String get _currentUserId {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      throw StateError('No authenticated user found.');
    }
    return user.id;
  }

  CollectionReference<Map<String, dynamic>> get _disciplinesCollection {
    return _firestore
        .collection('users')
        .doc(_currentUserId)
        .collection('disciplines');
  }

  Future<void> addDiscipline(DisciplineModel discipline) async {
    final withUser = discipline.copyWith(userId: _currentUserId);
    await _disciplinesCollection.add(withUser.toJson());
  }

  Future<void> updateDiscipline(DisciplineModel discipline) async {
    final withUser = discipline.copyWith(userId: _currentUserId);
    await _disciplinesCollection.doc(withUser.id).update(withUser.toJson());
  }

  Future<void> deleteDiscipline(String id) async {
    await _disciplinesCollection.doc(id).delete();
  }

  Stream<List<DisciplineModel>> getDisciplines() {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      return Stream.error(StateError('No authenticated user found.'));
    }

    return _firestore
        .collection('users')
        .doc(user.id)
        .collection('disciplines')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map(
                (doc) => DisciplineModel.fromJson({...doc.data(), 'id': doc.id}),
              )
              .toList();
        });
  }
}
