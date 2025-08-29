import 'dart:io';

import 'package:blog_app/core/error/failure.dart';
import 'package:blog_app/features/blog/domain/entites/blog.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class BlogRepository {
  Future<Either<Failure, Blog>> uploadBlog({
    required String title,
    required String description,
    required File image,
    required String posterId,
    required List<String> tags,
  });

  Future<Either<Failure, List<Blog>>> getAllBlogs();
}
