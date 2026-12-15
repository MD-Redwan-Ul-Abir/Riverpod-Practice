import 'package:flutter/material.dart';
import '../utils/utils.dart';

/// Loads an image from `assets/images/` by name.
class CustomAssetImage extends StatelessWidget {
  final String path;
  final double? scale;
  final double? width;
  final double? height;

  const CustomAssetImage({
    super.key,
    required this.path,
    this.scale,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      Utils.getImagePath(path),
      scale: scale ?? 1,
      width: width,
      height: height,
    );
  }
}

/// Loads an icon from `assets/icons/` by name, with optional tint.
class CustomAssetIcon extends StatelessWidget {
  final String path;
  final double scale;
  final Color? color;

  const CustomAssetIcon({
    super.key,
    required this.path,
    this.scale = 1,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      Utils.getIconPath(path),
      scale: scale,
      color: color,
    );
  }
}
