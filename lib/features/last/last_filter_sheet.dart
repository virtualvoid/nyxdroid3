// author: juraj.suchan@gmail.com

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/last_filter.dart';
import '../../l10n/app_localizations.dart';
import 'last_controller.dart';
import 'last_domains_notifier.dart';
import 'last_filter_notifier.dart';

const lastRatingChoices = [1, 3, 5, 10, 20];

Future<void> showLastFilterSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const LastFilterSheet(),
    );

class LastFilterSheet extends ConsumerWidget {
  const LastFilterSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final filter = ref.watch(lastFilterProvider);
    final domains = ref.watch(lastDomainsProvider);

    void update(LastFilter next) {
      ref.read(lastFilterProvider.notifier).set(next);
      ref.read(lastControllerProvider.notifier).refresh();
    }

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
            SwitchListTile(
              key: const Key('last_filter_friends'),
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.lastFilterRatedByFriends),
              value: filter.ratedByFriends,
              onChanged: (v) => update(filter.copyWith(ratedByFriends: v)),
            ),
            SwitchListTile(
              key: const Key('last_filter_me'),
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.lastFilterRatedByMe),
              value: filter.ratedByMe,
              onChanged: (v) => update(filter.copyWith(ratedByMe: v)),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.lastFilterMinRating,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  key: const Key('last_rating_any'),
                  label: Text(l10n.filterRatingOff),
                  selected: filter.minRating == null,
                  onSelected: (_) =>
                      update(filter.copyWith(clearMinRating: true)),
                ),
                for (final n in lastRatingChoices)
                  ChoiceChip(
                    key: Key('last_rating_$n'),
                    label: Text('$n'),
                    selected: filter.minRating == n,
                    onSelected: (_) => update(filter.copyWith(minRating: n)),
                  ),
              ],
            ),
            if (domains.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                l10n.lastFilterCategory,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 4),
              DropdownButton<int?>(
                key: const Key('last_filter_domain'),
                isExpanded: true,
                value: domains.any((d) => d.id == filter.domain)
                    ? filter.domain
                    : null,
                items: [
                  DropdownMenuItem<int?>(
                    value: null,
                    child: Text(l10n.lastFilterAllCategories),
                  ),
                  for (final d in domains)
                    DropdownMenuItem<int?>(
                      value: d.id,
                      child: Text(d.name, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: (v) => update(
                  v == null
                      ? filter.copyWith(clearDomain: true)
                      : filter.copyWith(domain: v),
                ),
              ),
            ],
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                key: const Key('last_filter_clear'),
                onPressed: filter.isActive
                    ? () => update(LastFilter.none)
                    : null,
                child: Text(l10n.filterClear),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
