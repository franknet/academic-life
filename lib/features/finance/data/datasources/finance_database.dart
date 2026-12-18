import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/finance/data/models/finance_summary_model.dart';
import 'package:academic_life/features/finance/data/models/payment_model.dart';
import 'package:academic_life/features/finance/domain/entities/finance_exception.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FinanceDatabase {
  final FirebaseFirestore _firestore;
  final AuthFirebaseDataSource authDataSource;

  FinanceDatabase({
    required this.authDataSource,
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  String get _currentUserId {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      throw const FinanceException(FinanceErrorType.unauthenticated);
    }
    return user.id;
  }

  CollectionReference<Map<String, dynamic>> _paymentsCollection(String uid) {
    return _firestore.collection('users').doc(uid).collection('payments');
  }

  DocumentReference<Map<String, dynamic>> _summaryDoc(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('finance')
        .doc('summary');
  }

  Stream<List<PaymentModel>> watchPayments() {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      return Stream.error(
        const FinanceException(FinanceErrorType.unauthenticated),
      );
    }

    return _paymentsCollection(user.id).snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => PaymentModel.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  Stream<PaymentModel?> watchPayment(String id) {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty || id.isEmpty) {
      return Stream.error(
        const FinanceException(FinanceErrorType.unauthenticated),
      );
    }

    return _paymentsCollection(user.id).doc(id).snapshots().map((snapshot) {
      final data = snapshot.data();
      if (!snapshot.exists || data == null) return null;
      return PaymentModel.fromJson({...data, 'id': snapshot.id});
    });
  }

  Stream<FinanceSummaryModel?> watchSummary() {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      return Stream.value(null);
    }

    return _summaryDoc(user.id).snapshots().map((snapshot) {
      final data = snapshot.data();
      if (data == null) return null;
      return FinanceSummaryModel.fromJson(data);
    });
  }

  Future<void> addPayment(PaymentModel payment) async {
    try {
      final uid = _currentUserId;
      final payload = {
        ...payment.copyWith(userId: uid).toJson(),
        'createdAt': DateTime.now().toUtc().toIso8601String(),
      };
      await _paymentsCollection(uid).add(payload);
    } on FinanceException {
      rethrow;
    } catch (e) {
      throw FinanceException(
        FinanceErrorType.saveFailed,
        message: e.toString(),
      );
    }
  }

  Future<void> updatePayment(PaymentModel payment) async {
    final docId = payment.id;
    if (docId == null || docId.isEmpty) {
      throw const FinanceException(FinanceErrorType.updateFailed);
    }

    try {
      final uid = _currentUserId;
      final withUser = payment.copyWith(userId: uid);
      await _paymentsCollection(
        uid,
      ).doc(docId).set(withUser.toJson(), SetOptions(merge: true));
    } on FinanceException {
      rethrow;
    } catch (e) {
      throw FinanceException(
        FinanceErrorType.updateFailed,
        message: e.toString(),
      );
    }
  }

  Future<void> deletePayment(String id) async {
    try {
      final uid = _currentUserId;
      await _paymentsCollection(uid).doc(id).delete();
    } on FinanceException {
      rethrow;
    } catch (e) {
      throw FinanceException(
        FinanceErrorType.deleteFailed,
        message: e.toString(),
      );
    }
  }
}
