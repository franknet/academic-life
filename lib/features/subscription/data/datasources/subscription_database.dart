import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/subscription/data/models/subscription_purchase_model.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_exception.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SubscriptionDatabase {
  final FirebaseFirestore _firestore;
  final AuthFirebaseDataSource authDataSource;

  SubscriptionDatabase({
    required this.authDataSource,
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  String get currentUserId {
    final user = authDataSource.currentUser;
    if (user == null || user.id.isEmpty) {
      throw const SubscriptionException(SubscriptionErrorType.unauthenticated);
    }
    return user.id;
  }

  CollectionReference<Map<String, dynamic>> _subscriptionsCollection(
    String uid,
  ) {
    return _firestore.collection('users').doc(uid).collection('subscriptions');
  }

  Future<void> savePurchase(
    SubscriptionPurchaseModel purchase, {
    String? uid,
  }) async {
    try {
      final resolvedUid = (uid != null && uid.isNotEmpty) ? uid : currentUserId;
      final withUid = purchase.copyWith(userId: resolvedUid);
      final docId = _resolveDocId(withUid);

      await _subscriptionsCollection(
        resolvedUid,
      ).doc(docId).set(withUid.toJson(), SetOptions(merge: true));
    } on SubscriptionException {
      rethrow;
    } catch (e) {
      throw SubscriptionException(
        SubscriptionErrorType.persistenceFailed,
        message: e.toString(),
      );
    }
  }

  Stream<SubscriptionPurchaseModel?> watchLatestPurchase({String? uid}) {
    final resolvedUid = (uid != null && uid.isNotEmpty)
        ? uid
        : authDataSource.currentUser?.id;

    if (resolvedUid == null || resolvedUid.isEmpty) {
      return Stream.value(null);
    }

    return _subscriptionsCollection(resolvedUid)
        .orderBy('updatedAt', descending: true)
        .limit(1)
        .snapshots()
        .map((snapshot) {
          if (snapshot.docs.isEmpty) return null;
          final doc = snapshot.docs.first;
          final data = doc.data();
          return SubscriptionPurchaseModel.fromJson({
            ...data,
            if (data['purchaseId'] == null) 'purchaseId': doc.id,
          });
        });
  }

  Future<SubscriptionPurchaseModel?> getLatestPurchase({String? uid}) async {
    try {
      final resolvedUid = (uid != null && uid.isNotEmpty)
          ? uid
          : authDataSource.currentUser?.id;

      if (resolvedUid == null || resolvedUid.isEmpty) {
        return null;
      }

      final snapshot = await _subscriptionsCollection(
        resolvedUid,
      ).orderBy('updatedAt', descending: true).limit(1).get();

      if (snapshot.docs.isEmpty) return null;
      final doc = snapshot.docs.first;
      final data = doc.data();
      return SubscriptionPurchaseModel.fromJson({
        ...data,
        if (data['purchaseId'] == null) 'purchaseId': doc.id,
      });
    } catch (e) {
      throw SubscriptionException(
        SubscriptionErrorType.persistenceFailed,
        message: e.toString(),
      );
    }
  }

  String _resolveDocId(SubscriptionPurchaseModel purchase) {
    final rawId = purchase.purchaseId?.trim();
    if (rawId != null && rawId.isNotEmpty) {
      return rawId.replaceAll('/', '_');
    }
    final timestamp =
        (purchase.transactionDate ?? purchase.updatedAt).millisecondsSinceEpoch;
    return '${purchase.productId}_$timestamp';
  }
}
