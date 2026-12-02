import 'package:flutter/material.dart';

const String kFallbackAvatar = 'assets/images/current_user.jpg';

ImageProvider resolveImageProvider(
  String? path, {
  String fallbackAsset = kFallbackAvatar,
}) {
  if (path == null || path.trim().isEmpty) {
    return AssetImage(fallbackAsset);
  }

  final String trimmed = path.trim();
  if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
    return NetworkImage(trimmed);
  }

  return AssetImage(trimmed);
}