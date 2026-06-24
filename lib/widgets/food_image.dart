import 'dart:io';

import 'package:flutter/material.dart';

/// Resolves asset vs local file paths for food images.
class FoodImage extends StatelessWidget {
  const FoodImage({
    super.key,
    required this.path,
    required this.source,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  final String path;
  final String source;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    if (path.isEmpty) return _fallback(context, null, null);

    final Widget image;
    if (source == 'local') {
      image = Image.file(
        File(path),
        width: width,
        height: height,
        fit: fit,
        errorBuilder: _fallback,
      );
    } else {
      image = Image.asset(
        path,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: _fallback,
      );
    }

    if (borderRadius == null) return image;
    return ClipRRect(borderRadius: borderRadius!, child: image);
  }

  Widget _fallback(BuildContext context, Object? _, StackTrace? __) {
    return Container(
      width: width,
      height: height,
      color: const Color(0xFF2A2A2A),
      child: const Icon(Icons.restaurant, color: Color(0xFF9CA3AF)),
    );
  }
}
