// author: juraj.suchan@gmail.com

class LastFilter {
  const LastFilter({
    this.minRating,
    this.ratedByFriends = false,
    this.ratedByMe = false,
    this.domain,
  });

  static const none = LastFilter();

  final int? minRating;
  final bool ratedByFriends;
  final bool ratedByMe;
  final int? domain;

  bool get isActive =>
      minRating != null || ratedByFriends || ratedByMe || domain != null;

  Map<String, dynamic> get query => {
    if (minRating != null) 'min_rating': minRating,
    if (ratedByFriends) 'rated_by_friends': true,
    if (ratedByMe) 'rated_by_me': true,
    if (domain != null) 'domain': domain,
  };

  LastFilter copyWith({
    int? minRating,
    bool clearMinRating = false,
    bool? ratedByFriends,
    bool? ratedByMe,
    int? domain,
    bool clearDomain = false,
  }) => LastFilter(
    minRating: clearMinRating ? null : (minRating ?? this.minRating),
    ratedByFriends: ratedByFriends ?? this.ratedByFriends,
    ratedByMe: ratedByMe ?? this.ratedByMe,
    domain: clearDomain ? null : (domain ?? this.domain),
  );
}
