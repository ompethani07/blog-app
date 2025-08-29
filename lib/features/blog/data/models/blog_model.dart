import 'dart:typed_data';

import 'package:blog_app/features/blog/domain/entites/blog.dart';

class BlogModel extends Blog {
  final Uint8List? imageBytes; // 👈 for offline image storage
  BlogModel({
    required super.id,
    required super.title,
    required super.content,
    required super.tags,
    required super.imageUrl,
    required super.posterId,
    required super.updateAt,
    super.posterName,
    this.imageBytes,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'titile': title,
      'poster_id': posterId,
      'content': content,
      'updated_at': updateAt.toIso8601String(),
      'topics': tags,
      'image_url': imageUrl,
      'posterName': posterName, // 👈 store posterName too
      'imageBytes': imageBytes?.toList(), // 👈 stored in Hive
    };
  }

  factory BlogModel.fromJson(Map<String, dynamic> map) {
    return BlogModel(
      id: map['id'] as String,
      title: map['titile'] as String,
      posterId: map['poster_id'] as String,
      content: map['content'] as String,
      updateAt: DateTime.parse(map['updated_at'] as String),
      tags: List<String>.from(map['topics'] ?? []), // ✅ fixed
      imageUrl: map['image_url'] as String,
      posterName: map['posterName'] as String?, // 👈 read this
      imageBytes: map['imageBytes'] != null
          ? Uint8List.fromList(List<int>.from(map['imageBytes']))
          : null, // ✅ safely restore Uint8List
    );
  }
  @override
  BlogModel copyWith({
    String? id,
    String? title,
    String? content,
    String? imageUrl,
    String? posterId,
    List<String>? tags,
    DateTime? updateAt,
    String? posterName,
    Uint8List? imageBytes,
  }) {
    return BlogModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      imageUrl: imageUrl ?? this.imageUrl,
      posterId: posterId ?? this.posterId,
      tags: tags ?? this.tags,
      updateAt: updateAt ?? this.updateAt,
      posterName: posterName ?? this.posterName,
      imageBytes: imageBytes ?? this.imageBytes,
    );
  }
}
