import 'package:flutter/material.dart';

class AppIconBox extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color? iconColor;
  final double size;
  final double? iconSize;

  const AppIconBox({
    super.key,
    required this.icon,
    required this.color,
    this.iconColor,
    this.size = 40,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(icon, color: iconColor ?? color, size: iconSize),
    );
  }
}
