// author: juraj.suchan@gmail.com

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'discussion_state.dart';

class DiscussionFilterBanner extends StatelessWidget {
  const DiscussionFilterBanner({
    super.key,
    required this.state,
    required this.onClear,
  });

  final DiscussionState state;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    if (!state.filtered) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final rating = state.filterRating;
    final user = state.filterUser;
    final text = state.filterText;
    return Padding(
      key: const Key('discussion_filter_banner'),
      padding: const EdgeInsets.fromLTRB(12, 4, 4, 0),
      child: Row(
        children: [
          Expanded(
            child: Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                if ((user ?? '').isNotEmpty)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text('@$user'),
                  ),
                if ((text ?? '').isNotEmpty)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text(text!, overflow: TextOverflow.ellipsis),
                  ),
                if (rating != null)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text(
                      rating > 0
                          ? l10n.filterRatingAtLeast(rating)
                          : l10n.filterRatingAtMost(rating),
                    ),
                  ),
                if (state.filterReminders)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text(l10n.filterOnlyReminders),
                  ),
              ],
            ),
          ),
          IconButton(
            key: const Key('discussion_filter_banner_clear'),
            tooltip: l10n.filterClear,
            icon: const Icon(Icons.close),
            onPressed: onClear,
          ),
        ],
      ),
    );
  }
}
