// author: juraj.suchan@gmail.com

import '../json_utils.dart';

class Presence {
  const Presence({required this.username, this.freshness = 1});

  final String username;
  final double freshness;

  static Presence? fromJson(Map<String, dynamic> j) {
    final username = asString(j['username']);
    if (username == null || username.isEmpty) return null;
    final f = j['freshness'];
    return Presence(
      username: username,
      freshness: f is num ? f.toDouble().clamp(0.0, 1.0) : 1,
    );
  }
}
