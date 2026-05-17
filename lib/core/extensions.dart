import 'package:flutter/material.dart';

extension IntFormatExt on int {
  String toCompact() {
    if (this >= 1000000) return '${(this / 1000000).toStringAsFixed(1)}M';
    if (this >= 1000) return '${(this / 1000).toStringAsFixed(1)}K';
    return toString();
  }
}

extension StringExt on String {
  String capitalizeFirstLetter() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
}

extension ColorExt on Color {
  Color contrastingColor() {
    final luminace = computeLuminance();
    return luminace > 0.5 ? Colors.black : Colors.white;
  }
}
