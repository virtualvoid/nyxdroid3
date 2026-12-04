// author: juraj.suchan@gmail.com

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/last_filter.dart';
import '../../l10n/app_localizations.dart';
import 'last_controller.dart';
import 'last_domains_notifier.dart';
import 'last_filter_notifier.dart';

class LastFilterBar extends ConsumerWidget {
  const LastFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(lastFilterProvider);
    if (!filter.isActive) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final domains = ref.watch(lastDomainsProvider);
    final notifier = ref.read(lastFilterProvider.notifier);
    final controller = ref.read(lastControllerProvider.notifier);

    void update(LastFilter next) {
      notifier.set(next);
      controller.refresh();
    }

    String? domainName;
    for (final d in domains) {
      if (d.id == filter.domain) domainName = d.name;
    }

    return Padding(
      key: const Key('last_filter_bar'),
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Wrap(
          spacing: 6,
          runSpacing: 4,
          children: [
            if (filter.minRating != null)
              InputChip(
                label: Text(l10n.filterRatingAtLeast(filter.minRating!)),
                onDeleted: () => update(filter.copyWith(clearMinRating: true)),
              ),
            if (filter.ratedByFriends)
              InputChip(
                label: Text(l10n.lastFilterRatedByFriends),
                onDeleted: () => update(filter.copyWith(ratedByFriends: false)),
              ),
            if (filter.ratedByMe)
              InputChip(
                label: Text(l10n.lastFilterRatedByMe),
                onDeleted: () => update(filter.copyWith(ratedByMe: false)),
              ),
            if (filter.domain != null)
              InputChip(
                label: Text(domainName ?? '#${filter.domain}'),
                onDeleted: () => update(filter.copyWith(clearDomain: true)),
              ),
          ],
        ),
      ),
    );
  }
}
