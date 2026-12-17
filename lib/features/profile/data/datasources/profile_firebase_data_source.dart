import 'dart:convert';
import 'dart:typed_data';

import 'package:academic_life/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:academic_life/features/profile/data/models/profile_model.dart';
import 'package:academic_life/features/profile/domain/entities/profile_exception.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileFirebaseDataSource {
  static const int maxPhotoBytes = 5 * 1024 * 1024;

  final FirebaseAuth firebaseAuth;
  final AuthLocalDataSource authLocalDataSource;
  final FirebaseFirestore _firestore;

  ProfileFirebaseDataSource({
    required this.firebaseAuth,
    required this.authLocalDataSource,
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  User _requireUser() {
    final user = firebaseAuth.currentUser;
    if (user == null || user.uid.isEmpty) {
      throw const ProfileException(ProfileErrorType.unauthenticated);
    }
    return user;
  }

  DocumentReference<Map<String, dynamic>> _userDoc(String uid) {
    return _firestore.collection('users').doc(uid);
  }

  Future<ProfileModel> getProfile() async {
    try {
      final user = _requireUser();
      final snapshot = await _userDoc(user.uid).get();
      return _mergeUserAndDoc(user, snapshot.data());
    } on ProfileException {
      rethrow;
    } catch (e) {
      throw ProfileException(
        ProfileErrorType.loadFailed,
        message: e.toString(),
      );
    }
  }

  Stream<ProfileModel> watchProfile() {
    final user = firebaseAuth.currentUser;
    if (user == null || user.uid.isEmpty) {
      return Stream.error(
        const ProfileException(ProfileErrorType.unauthenticated),
      );
    }

    return _userDoc(user.uid).snapshots().map((snapshot) {
      final current = firebaseAuth.currentUser ?? user;
      return _mergeUserAndDoc(current, snapshot.data());
    });
  }

  Future<ProfileModel> updateProfile(ProfileModel profile) async {
    try {
      final user = _requireUser();
      final trimmedName = profile.name.trim();
      final normalized = profile.copyWith(id: user.uid, name: trimmedName);

      if (trimmedName.isNotEmpty && trimmedName != (user.displayName ?? '')) {
        await user.updateDisplayName(trimmedName);
      }

      await _userDoc(
        user.uid,
      ).set(normalized.toJson(), SetOptions(merge: true));

      final snapshot = await _userDoc(user.uid).get();
      return _mergeUserAndDoc(user, snapshot.data());
    } on ProfileException {
      rethrow;
    } catch (e) {
      throw ProfileException(
        ProfileErrorType.updateFailed,
        message: e.toString(),
      );
    }
  }

  Future<ProfileModel> updateProfilePhoto(
    Uint8List bytes, {
    required String fileName,
  }) async {
    if (bytes.isEmpty || bytes.lengthInBytes > maxPhotoBytes) {
      throw const ProfileException(ProfileErrorType.imageTooLarge);
    }

    try {
      final user = _requireUser();
      final encoded = base64Encode(bytes);

      await _userDoc(user.uid).set({
        'uid': user.uid,
        'photoBase64': encoded,
        'photoFileName': fileName,
        'updatedAt': DateTime.now().toUtc().toIso8601String(),
      }, SetOptions(merge: true));

      final snapshot = await _userDoc(user.uid).get();
      return _mergeUserAndDoc(user, snapshot.data());
    } on ProfileException {
      rethrow;
    } catch (e) {
      throw ProfileException(
        ProfileErrorType.photoUploadFailed,
        message: e.toString(),
      );
    }
  }

  Future<ProfileModel> removeProfilePhoto() async {
    try {
      final user = _requireUser();
      await _userDoc(user.uid).set({
        'uid': user.uid,
        'photoBase64': FieldValue.delete(),
        'avatarUrl': FieldValue.delete(),
        'photoFileName': FieldValue.delete(),
        'updatedAt': DateTime.now().toUtc().toIso8601String(),
      }, SetOptions(merge: true));

      try {
        await user.updatePhotoURL(null);
      } catch (_) {
        // Ignore if FirebaseAuth provider does not support clearing photoURL.
      }

      final snapshot = await _userDoc(user.uid).get();
      return _mergeUserAndDoc(user, snapshot.data());
    } on ProfileException {
      rethrow;
    } catch (e) {
      throw ProfileException(
        ProfileErrorType.photoUploadFailed,
        message: e.toString(),
      );
    }
  }

  Future<void> signOut() async {
    try {
      await authLocalDataSource.clearSavedCredential();
      await firebaseAuth.signOut();
    } catch (e) {
      throw ProfileException(
        ProfileErrorType.signOutFailed,
        message: e.toString(),
      );
    }
  }

  ProfileModel _mergeUserAndDoc(User user, Map<String, dynamic>? data) {
    final docModel = data != null ? ProfileModel.fromJson(data) : null;
    final authEmail = user.email ?? '';
    final authName = user.displayName?.trim() ?? '';
    final fallbackName = authName.isNotEmpty
        ? authName
        : (authEmail.isNotEmpty ? authEmail.split('@').first : '');

    final resolvedName =
        (docModel != null && docModel.name.trim().isNotEmpty)
        ? docModel.name
        : fallbackName;
    final resolvedEmail =
        (docModel != null && docModel.email.trim().isNotEmpty)
        ? docModel.email
        : authEmail;

    return ProfileModel(
      id: user.uid,
      name: resolvedName,
      email: resolvedEmail,
      avatarUrl: docModel?.avatarUrl ?? user.photoURL,
      photoBase64: docModel?.photoBase64,
      institution: docModel?.institution,
      campus: docModel?.campus,
      course: docModel?.course,
      registrationNumber: docModel?.registrationNumber,
      currentSemester: docModel?.currentSemester,
      shiftModality: docModel?.shiftModality,
      expectedGraduation: docModel?.expectedGraduation,
    );
  }
}
