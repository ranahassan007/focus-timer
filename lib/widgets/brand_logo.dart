import 'package:flutter/material.dart';

/// In-app Focus Timer logo asset.
class BrandLogo extends StatelessWidget {
  const BrandLogo({
    super.key,
    this.height = 56,
    this.fit = BoxFit.contain,
  });

  final double height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/branding/logo.png',
      height: height,
      fit: fit,
      filterQuality: FilterQuality.high,
    );
  }
}

class BrandIconMark extends StatelessWidget {
  const BrandIconMark({super.key, this.size = 48});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.22),
      child: Image.asset(
        'assets/branding/app_icon.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
