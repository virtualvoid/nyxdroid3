// author: juraj.suchan@gmail.com

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/user_activity.dart';
import '../../core/providers.dart';
import '../../features/discussion/link_actions.dart';
import '../../l10n/app_localizations.dart';

class ActiveFriendsBar extends ConsumerWidget {
  const ActiveFriendsBar({super.key, required this.friends});

  final List<UserActivity> friends;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(appPrefsProvider.select((p) => p.showActiveFriends))) {
      return const SizedBox.shrink();
    }
    final named = [
      for (final f in friends)
        if ((f.username ?? '').isNotEmpty) f,
    ];
    if (named.isEmpty) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      key: const Key('active_friends_bar'),
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        children: [
          Center(
            child: Tooltip(
              message: AppLocalizations.of(context).friendsOnline,
              child: Icon(
                Icons.people_outline,
                size: 18,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
          for (final f in named)
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: ActionChip(
                visualDensity: VisualDensity.compact,
                labelStyle: const TextStyle(fontSize: 12),
                label: Text(f.username!),
                tooltip: f.location,
                onPressed: f.discussionId == null
                    ? null
                    : () => openDiscussion(context, f.discussionId!),
              ),
            ),
        ],
      ),
    );
  }
}
