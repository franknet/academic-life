import 'dart:typed_data';

import 'package:equatable/equatable.dart';

enum ProfilePhotoSource { camera, gallery, storage }

enum ProfilePermissionStatus { granted, denied, permanentlyDenied }

class PickedProfilePhoto extends Equatable {
  final Uint8List bytes;
  final String fileName;

  const PickedProfilePhoto({required this.bytes, required this.fileName});

  @override
  List<Object?> get props => [bytes, fileName];
}
