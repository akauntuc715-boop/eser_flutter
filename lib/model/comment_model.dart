class CommentModel {
  final String userName;
  final String? userImage;
  final String commentText;
  final double rating;
  final String date;

  CommentModel({
    required this.userName,
    this.userImage,
    required this.commentText,
    required this.rating,
    required this.date,
  });
}