// author: juraj.suchan@gmail.com

import 'package:flutter/material.dart';

import '../../core/models/presence.dart';
import '../../l10n/app_localizations.dart';

class PresenceBar extends StatelessWidget {
  const PresenceBar({super.key, required this.presence});

  final List<Presence> presence;

  @override
  Widget build(BuildContext context) {
    if (presence.isEmpty) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      key: const Key('presence_bar'),
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        children: [
          Center(
            child: Tooltip(
              message: AppLocalizations.of(context).presenceHere,
              child: Icon(
                Icons.visibility_outlined,
                size: 18,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
          for (final p in presence)
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: Opacity(
                opacity: 0.45 + 0.55 * p.freshness,
                child: Chip(
                  visualDensity: VisualDensity.compact,
                  labelStyle: const TextStyle(fontSize: 12),
                  label: Text(p.username),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
