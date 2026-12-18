import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/disciplines/data/models/discipline_model.dart';
import 'package:academic_life/features/disciplines/data/models/disciplines_summary_model.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_exception.dart';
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
      throw const DisciplineException(DisciplineErrorType.unauthenticated);
    }
    return user.id;
  }

  CollectionReference<Map<String, dynamic>> _disciplinesCollection(String uid) {
    return _firestore.collection('users').doc(uid).collection('disciplines');
  }

  DocumentReference<Map<String, dynamic>> _summaryDoc(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('disciplines_summary')
        .doc('summary');
  }

  Future<void> addDiscipline(DisciplineModel discipline) async {
    try {
      final uid = _currentUserId;
      final payload = {
        ...discipline.copyWith(userId: uid).toJson(),
        'createdAt': DateTime.now().toUtc().toIso8601String(),
      };
      await _disciplinesCollection(uid).add(payload);
    } on DisciplineException {
      rethrow;
    } catch (e) {
      throw DisciplineException(
        DisciplineErrorType.saveFailed,
        message: e.toString(),
      );
    }
  }

  Future<void> updateDiscipline(DisciplineModel discipline) async {
    final docId = discipline.id;
    if (docId.isEmpty) {
      throw const DisciplineException(DisciplineErrorType.updateFailed);
    }

    try {
      final uid = _currentUserId;
      final withUser = discipline.copyWith(userId: uid);
      await _disciplinesCollection(
        uid,
      ).doc(docId).set(withUser.toJson(), SetOptions(merge: true));
    } on DisciplineException {
      rethrow;
    } catch (e) {
      throw DisciplineException(
        DisciplineErrorType.updateFailed,
        message: e.toString(),
      );
    }
  }

  Future<void> deleteDiscipline(String id) async {
    try {
      final uid = _currentUserId;
      await _disciplinesCollection(uid).doc(id).delete();
    } on DisciplineException {
      rethrow;
    } catch (e) {
      throw DisciplineException(
        DisciplineErrorType.deleteFailed,
        message: e.toString(),
      );
    }
  }

  Stream<List<DisciplineModel>> getDisciplines() {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      return Stream.error(
        const DisciplineException(DisciplineErrorType.unauthenticated),
      );
    }

    return _disciplinesCollection(user.id).snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => DisciplineModel.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  Stream<DisciplinesSummaryModel?> watchSummary() {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      return Stream.value(null);
    }

    return _summaryDoc(user.id).snapshots().map((snapshot) {
      final data = snapshot.data();
      if (data == null) return null;
      return DisciplinesSummaryModel.fromJson(data);
    });
  }
}
