// ignore_for_file: public_member_api_docs, sort_constructors_first
class Blog {
  final String id;
  final String title;
  final String posterId;
  final String content;
  final DateTime updateAt;
  final List<String> tags;
  final String imageUrl;
  final String? posterName;
  Blog({
    required this.id,
    required this.title,
    required this.posterId,
    required this.content,
    required this.updateAt,
    required this.tags,
    required this.imageUrl,
    this.posterName,
  });

  Blog copyWith({
    String? id,
    String? title,
    String? posterId,
    String? content,
    DateTime? updateAt,
    List<String>? tags,
    String? imageUrl,
  }) {
    return Blog(
      id: id ?? this.id,
      title: title ?? this.title,
      posterId: posterId ?? this.posterId,
      content: content ?? this.content,
      updateAt: updateAt ?? this.updateAt,
      tags: tags ?? this.tags,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
