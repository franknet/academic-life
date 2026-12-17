import 'dart:convert';
import 'dart:typed_data';

import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final String name;
  final String initials;
  final String? photoBase64;
  final String? avatarUrl;
  final double size;
  final bool isLoading;
  final bool showCameraButton;
  final VoidCallback? onCameraTap;

  const ProfileAvatar({
    super.key,
    required this.name,
    required this.initials,
    this.photoBase64,
    this.avatarUrl,
    this.size = 72.0,
    this.isLoading = false,
    this.showCameraButton = false,
    this.onCameraTap,
  });

  Uint8List? _decodeBase64(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      return base64Decode(raw);
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final decodedBytes = _decodeBase64(photoBase64);

    ImageProvider? imageProvider;
    if (decodedBytes != null) {
      imageProvider = MemoryImage(decodedBytes);
    } else if (avatarUrl != null && avatarUrl!.isNotEmpty) {
      imageProvider = NetworkImage(avatarUrl!);
    }

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.primaryContainer,
              border: Border.all(
                color: colorScheme.primary.withValues(alpha: 0.25),
                width: 2.0,
              ),
              image: imageProvider != null
                  ? DecorationImage(image: imageProvider, fit: BoxFit.cover)
                  : null,
            ),
            child: imageProvider == null
                ? Center(
                    child: Text(
                      initials,
                      style: (size >= 64 ? AppTextStyle.bold20 : AppTextStyle.bold14)
                          .copyWith(color: colorScheme.onPrimaryContainer),
                    ),
                  )
                : null,
          ),
          if (isLoading)
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withValues(alpha: 0.45),
              ),
              child: Center(
                child: SizedBox(
                  width: size * 0.34,
                  height: size * 0.34,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
          if (showCameraButton && onCameraTap != null)
            Positioned(
              right: -2.0,
              bottom: -2.0,
              child: Material(
                color: colorScheme.primary,
                shape: CircleBorder(
                  side: BorderSide(
                    color: colorScheme.surfaceContainerLowest,
                    width: 2.0,
                  ),
                ),
                elevation: 2.0,
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: isLoading ? null : onCameraTap,
                  child: Tooltip(
                    message: l10n.profileChangePhotoTooltip,
                    child: SizedBox(
                      width: 28.0,
                      height: 28.0,
                      child: Icon(
                        Icons.photo_camera,
                        size: 15.0,
                        color: colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
