// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:fpdart/fpdart.dart';
import 'package:uuid/uuid.dart';

import 'package:blog_app/core/error/excptions.dart';
import 'package:blog_app/core/error/failure.dart';
import 'package:blog_app/core/network/connection_checker.dart';
import 'package:blog_app/features/blog/data/datasources/blog_local_data_source.dart';
import 'package:blog_app/features/blog/data/datasources/blog_remote_data_sources.dart';
import 'package:blog_app/features/blog/data/models/blog_model.dart';
import 'package:blog_app/features/blog/domain/entites/blog.dart';
import 'package:blog_app/features/blog/domain/repository/blog_repository.dart';
import 'package:http/http.dart' as http;

class BlogRepositoryImpl implements BlogRepository {
  final BlogRemoteDataSource blogRemoteDataSource;
  final BlogLocalDataSource blogLocalDataSource;
  final ConnectionChecker connectionChecker;
  BlogRepositoryImpl({
    required this.blogRemoteDataSource,
    required this.blogLocalDataSource,
    required this.connectionChecker,
  });
  @override
  Future<Either<Failure, Blog>> uploadBlog({
    required String title,
    required String description,
    required File image,
    required String posterId,
    required List<String> tags,
  }) async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure('No Interent connection'));
      }
      BlogModel blogModel = BlogModel(
        id: const Uuid().v1(),
        title: title,
        content: description,
        imageUrl: '',
        posterId: posterId,
        tags: tags,
        updateAt: DateTime.now(),
      );

      // upload image first
      final imageUrl = await blogRemoteDataSource.uploadImage(
        blog: blogModel,
        image: image,
      );

      // assign updated model with imageUrl
      blogModel = blogModel.copyWith(imageUrl: imageUrl);

      // upload blog with updated imageUrl
      final uploadedBlog = await blogRemoteDataSource.uploadBlog(blogModel);

      return Right(uploadedBlog);
    } on ServerExcption catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Blog>>> getAllBlogs() async {
    try {
      if (!await (connectionChecker.isConnected)) {
        final blogs = blogLocalDataSource.loadBlogs();
        return right(blogs);
      }

      final blogs = await blogRemoteDataSource.fetchBlogs();

      // 👇 Download & attach image bytes for offline cache
      final blogsWithImages = await Future.wait(
        blogs.map((blog) async {
          try {
            final response = await http.get(Uri.parse(blog.imageUrl));
            if (response.statusCode == 200) {
              return blog.copyWith(imageBytes: response.bodyBytes);
            }
          } catch (_) {}
          return blog; // fallback if download fails
        }),
      );

      blogLocalDataSource.uploadLocalBlogs(blogs: blogsWithImages);

      return Right(blogsWithImages);
    } on ServerExcption catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}
