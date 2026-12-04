// author: juraj.suchan@gmail.com

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

class FilterAction extends StatelessWidget {
  const FilterAction({
    super.key,
    required this.active,
    required this.onPressed,
  });

  final bool active;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
    key: const Key('filter_action'),
    tooltip: AppLocalizations.of(context).filterTitle,
    icon: Badge(isLabelVisible: active, child: const Icon(Icons.filter_list)),
    onPressed: onPressed,
  );
}
