import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/dashboard/data/models/dashboard_summary_model.dart';
import 'package:academic_life/features/dashboard/domain/entities/dashboard_exception.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DashboardDatabase {
  final FirebaseFirestore _firestore;
  final AuthFirebaseDataSource authDataSource;

  DashboardDatabase({
    required this.authDataSource,
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  DocumentReference<Map<String, dynamic>> _summaryDoc(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('dashboard')
        .doc('summary');
  }

  Stream<DashboardSummaryModel?> watchSummary() {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      return Stream.error(
        const DashboardException(DashboardErrorType.unauthenticated),
      );
    }

    return _summaryDoc(user.id).snapshots().map((snapshot) {
      final data = snapshot.data();
      if (!snapshot.exists || data == null) return null;
      return DashboardSummaryModel.fromJson(data);
    });
  }

  String? getCurrentUserDisplayName() => authDataSource.currentUser?.name;
}
