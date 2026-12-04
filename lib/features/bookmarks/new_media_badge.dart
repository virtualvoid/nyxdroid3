// author: juraj.suchan@gmail.com

import 'package:flutter/material.dart';

class NewMediaBadge extends StatelessWidget {
  const NewMediaBadge({
    super.key,
    required this.icon,
    required this.count,
    required this.tooltip,
    required this.fontSize,
  });

  final IconData icon;
  final int count;
  final String tooltip;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return Tooltip(
      message: tooltip,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: fontSize, color: color),
          const SizedBox(width: 2),
          Text(
            '$count',
            style: TextStyle(fontSize: fontSize - 3, color: color),
          ),
        ],
      ),
    );
  }
}
