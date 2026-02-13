/// Post model class representing a post from JSONPlaceholder API
/// Lab 8.2 - JSON → Model Conversion
class Post {
  /// The unique identifier for the post.
  final int id;

  /// The identifier of the user who created the post.
  final int userId;

  /// The title of the post.
  final String title;

  /// The body content of the post.
  final String body;

  /// Creates a new Post instance.
  Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });

  /// Factory constructor to create a Post from JSON
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int,
      userId: json['userId'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  /// Convert Post to JSON (for POST requests)
  Map<String, dynamic> toJson() {
    return {'id': id, 'userId': userId, 'title': title, 'body': body};
  }

  @override
  String toString() {
    return 'Post(id: $id, userId: $userId, title: $title)';
  }
}
