import 'package:flutter/material.dart';

/// Parses a hex color string returned by the backend (`#RRGGBB`, `RRGGBB`,
/// `#AARRGGBB`, or `AARRGGBB`). Returns `null` when absent or invalid so callers
/// can fall back to neutral theme tokens without client-side color rules.
Color? parseServerHexColor(String? hex) {
  if (hex == null) return null;
  final normalized = hex.trim().replaceFirst('#', '');
  if (normalized.length != 6 && normalized.length != 8) return null;
  final fullHex = normalized.length == 6 ? 'FF$normalized' : normalized;
  final value = int.tryParse(fullHex, radix: 16);
  if (value == null) return null;
  return Color(value);
}
