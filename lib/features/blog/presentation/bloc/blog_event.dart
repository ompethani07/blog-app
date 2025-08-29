part of 'blog_bloc.dart';

@immutable
sealed class BlogEvent {}

final class BlogUpload extends BlogEvent {
  final String title;
  final String description;
  final File image;
  final String posterId;
  final List<String> tags;

  BlogUpload({
    required this.title,
    required this.description,
    required this.image,
    required this.posterId,
    required this.tags,
  });
}

final class FetchAllBlogs extends BlogEvent {}
