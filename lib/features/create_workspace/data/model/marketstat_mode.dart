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

  Map<String, dynamic> toJson() => {
    'likes': likes,
    'bookmarks': bookmarks,
    'shares': shares,
    'views': views,
    'comments': comments,
    'reports': reports,
  };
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
}
