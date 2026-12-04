// author: juraj.suchan@gmail.com

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/last_filter.dart';

class LastFilterNotifier extends Notifier<LastFilter> {
  @override
  LastFilter build() => LastFilter.none;

  void set(LastFilter filter) => state = filter;
}

final lastFilterProvider = NotifierProvider<LastFilterNotifier, LastFilter>(
  LastFilterNotifier.new,
);
