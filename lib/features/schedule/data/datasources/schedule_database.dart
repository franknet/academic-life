import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/schedule/data/models/schedule_event_model.dart';
import 'package:academic_life/features/schedule/data/models/schedule_summary_model.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_exception.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ScheduleDatabase {
  final FirebaseFirestore _firestore;
  final AuthFirebaseDataSource authDataSource;

  ScheduleDatabase({
    required this.authDataSource,
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  String get _currentUserId {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      throw const ScheduleException(ScheduleErrorType.unauthenticated);
    }
    return user.id;
  }

  CollectionReference<Map<String, dynamic>> _eventsCollection(String uid) {
    return _firestore.collection('users').doc(uid).collection('schedule_events');
  }

  DocumentReference<Map<String, dynamic>> _summaryDoc(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('schedule_summary')
        .doc('summary');
  }

  Stream<List<ScheduleEventModel>> watchEvents() {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      return Stream.error(
        const ScheduleException(ScheduleErrorType.unauthenticated),
      );
    }

    return _eventsCollection(user.id).snapshots().map((snapshot) {
      return snapshot.docs
          .map(
            (doc) => ScheduleEventModel.fromJson({...doc.data(), 'id': doc.id}),
          )
          .toList();
    });
  }

  Stream<ScheduleSummaryModel?> watchSummary() {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      return Stream.value(null);
    }

    return _summaryDoc(user.id).snapshots().map((snapshot) {
      final data = snapshot.data();
      if (data == null) return null;
      return ScheduleSummaryModel.fromJson(data);
    });
  }

  Future<void> addEvent(ScheduleEventModel event) async {
    try {
      final uid = _currentUserId;
      final payload = {
        ...event.copyWith(userId: uid).toJson(),
        'createdAt': DateTime.now().toUtc().toIso8601String(),
      };
      await _eventsCollection(uid).add(payload);
    } on ScheduleException {
      rethrow;
    } catch (e) {
      throw ScheduleException(
        ScheduleErrorType.saveFailed,
        message: e.toString(),
      );
    }
  }

  Future<void> updateEvent(ScheduleEventModel event) async {
    final docId = event.id;
    if (docId == null || docId.isEmpty) {
      throw const ScheduleException(ScheduleErrorType.updateFailed);
    }

    try {
      final uid = _currentUserId;
      final withUser = event.copyWith(userId: uid);
      await _eventsCollection(
        uid,
      ).doc(docId).set(withUser.toJson(), SetOptions(merge: true));
    } on ScheduleException {
      rethrow;
    } catch (e) {
      throw ScheduleException(
        ScheduleErrorType.updateFailed,
        message: e.toString(),
      );
    }
  }

  Future<void> deleteEvent(String id) async {
    try {
      final uid = _currentUserId;
      await _eventsCollection(uid).doc(id).delete();
    } on ScheduleException {
      rethrow;
    } catch (e) {
      throw ScheduleException(
        ScheduleErrorType.deleteFailed,
        message: e.toString(),
      );
    }
  }
}
