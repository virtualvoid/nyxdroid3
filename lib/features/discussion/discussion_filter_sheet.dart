// author: juraj.suchan@gmail.com

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

typedef DiscussionFilterChoice = ({int? rating, bool reminders});

const discussionBestChoices = [1, 3, 5, 10];
const discussionWorstChoices = [-1, -3, -5];

Future<DiscussionFilterChoice?> showDiscussionFilterSheet(
  BuildContext context, {
  int? rating,
  bool reminders = false,
}) => showModalBottomSheet<DiscussionFilterChoice>(
  context: context,
  isScrollControlled: true,
  builder: (_) => DiscussionFilterSheet(rating: rating, reminders: reminders),
);

class DiscussionFilterSheet extends StatefulWidget {
  const DiscussionFilterSheet({
    super.key,
    required this.rating,
    required this.reminders,
  });

  final int? rating;
  final bool reminders;

  @override
  State<DiscussionFilterSheet> createState() => _DiscussionFilterSheetState();
}

class _DiscussionFilterSheetState extends State<DiscussionFilterSheet> {
  late int? _rating = widget.rating;
  late bool _reminders = widget.reminders;

  void _apply() =>
      Navigator.of(context).pop((rating: _rating, reminders: _reminders));

  void _clear() => Navigator.of(context).pop((rating: null, reminders: false));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.filterTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Text(
              l10n.filterRatingTitle,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                ChoiceChip(
                  key: const Key('discussion_rating_any'),
                  label: Text(l10n.filterRatingOff),
                  selected: _rating == null,
                  onSelected: (_) => setState(() => _rating = null),
                ),
                for (final n in discussionBestChoices)
                  ChoiceChip(
                    key: Key('discussion_rating_$n'),
                    label: Text(l10n.filterRatingAtLeast(n)),
                    selected: _rating == n,
                    onSelected: (_) => setState(() => _rating = n),
                  ),
                for (final n in discussionWorstChoices)
                  ChoiceChip(
                    key: Key('discussion_rating_$n'),
                    label: Text(l10n.filterRatingAtMost(n)),
                    selected: _rating == n,
                    onSelected: (_) => setState(() => _rating = n),
                  ),
              ],
            ),
            SwitchListTile(
              key: const Key('discussion_filter_reminders'),
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.filterOnlyReminders),
              value: _reminders,
              onChanged: (v) => setState(() => _reminders = v),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  key: const Key('discussion_filter_clear'),
                  onPressed: _clear,
                  child: Text(l10n.filterClear),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  key: const Key('discussion_filter_apply'),
                  onPressed: _apply,
                  child: Text(l10n.positiveButton),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
