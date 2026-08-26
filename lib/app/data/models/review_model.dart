class ReviewModel {
  final String id;
  final String userName;
  final String userAvatar;
  final String timeAgo;
  final double rating;
  final String comment;

  ReviewModel({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.timeAgo,
    required this.rating,
    required this.comment,
  });
}
