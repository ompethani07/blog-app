part of 'blog_bloc.dart';

@immutable
sealed class BlogState {}

final class BlogInitial extends BlogState {}

final class BlogLoading extends BlogState {}

final class Failure extends BlogState {
  final String message;

  Failure(this.message);
}

final class BlogSuccess extends BlogState {}

final class BlogsFetched extends BlogState {
  final List<Blog> blogs;

  BlogsFetched(this.blogs);
}
