// author: juraj.suchan@gmail.com

import '../json_utils.dart';

class LastDomain {
  const LastDomain({
    required this.id,
    required this.name,
    this.ignored = false,
  });

  final int id;
  final String name;
  final bool ignored;

  static LastDomain? fromJson(Map<String, dynamic> j) {
    final id = asInt(j['domain_id']);
    if (id == null) return null;
    return LastDomain(
      id: id,
      name: asString(j['name']) ?? '',
      ignored: asBool(j['ignored']),
    );
  }
}
