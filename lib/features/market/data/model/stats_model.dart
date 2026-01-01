class Data {
  final Stats stats;
  final UserInteractions userInteractions;

  Data({required this.stats, required this.userInteractions});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      stats: Stats.fromJson(json['stats']),
      userInteractions: UserInteractions.fromJson(json['user_interactions']),
    );
  }
}

class Stats {
  final int likes;
  final int bookmarks;
  final int shares;
  final int views;
  final int comments;
  final int reports;

  Stats({
    required this.likes,
    required this.bookmarks,
    required this.shares,
    required this.views,
    required this.comments,
    required this.reports,
  });

  factory Stats.fromJson(Map<String, dynamic> json) {
    return Stats(
      likes: json['likes'],
      bookmarks: json['bookmarks'],
      shares: json['shares'],
      views: json['views'],
      comments: json['comments'],
      reports: json['reports'],
    );
  }
}

class UserInteractions {
  final bool isLiked;
  final bool isBookmarked;
  final bool hasReported;

  UserInteractions({
    required this.isLiked,
    required this.isBookmarked,
    required this.hasReported,
  });

  factory UserInteractions.fromJson(Map<String, dynamic> json) {
    return UserInteractions(
      isLiked: json['is_liked'],
      isBookmarked: json['is_bookmarked'],
      hasReported: json['has_reported'],
    );
  }
}
