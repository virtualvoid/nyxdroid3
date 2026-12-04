// author: juraj.suchan@gmail.com

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/last_domain.dart';

class LastDomainsNotifier extends Notifier<List<LastDomain>> {
  @override
  List<LastDomain> build() => const [];

  void set(List<LastDomain> domains) => state = domains;
}

final lastDomainsProvider =
    NotifierProvider<LastDomainsNotifier, List<LastDomain>>(
      LastDomainsNotifier.new,
    );
