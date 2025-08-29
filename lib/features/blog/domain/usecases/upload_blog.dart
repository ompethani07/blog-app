import 'dart:io';

import 'package:blog_app/core/error/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/blog/domain/entites/blog.dart';
import 'package:blog_app/features/blog/domain/repository/blog_repository.dart';
import 'package:fpdart/fpdart.dart';

class UploadBlog implements Usecase<Blog, UploadBlogParams> {
  final BlogRepository blogRepository;
  UploadBlog({required this.blogRepository});
  @override
  Future<Either<Failure, Blog>> call(params) async {
    return await blogRepository.uploadBlog(
      title: params.title,
      description: params.description,
      image: params.image,
      posterId: params.posterId,
      tags: params.tags,
    );
  }
}

class UploadBlogParams {
  final String title;
  final String description;
  final File image;
  final String posterId;
  final List<String> tags;
  UploadBlogParams({
    required this.title,
    required this.description,
    required this.image,
    required this.posterId,
    required this.tags,
  });
}
