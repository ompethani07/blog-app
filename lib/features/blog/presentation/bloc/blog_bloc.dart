// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/features/blog/domain/entites/blog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:blog_app/features/blog/domain/usecases/get_all_blogs.dart';
import 'package:blog_app/features/blog/domain/usecases/upload_blog.dart';

part 'blog_event.dart';
part 'blog_state.dart';

class BlogBloc extends Bloc<BlogEvent, BlogState> {
  final GetAllBlogs _getAllBlogs;
  final UploadBlog _uploadBlog;
  BlogBloc({required GetAllBlogs getAllBlogs, required UploadBlog uploadBlog})
    : _getAllBlogs = getAllBlogs,
      _uploadBlog = uploadBlog,
      super(BlogInitial()) {
    on<BlogEvent>((event, emit) {
      emit(BlogLoading());
    });
    on<BlogUpload>(_onBlogUpload);
    on<FetchAllBlogs>(_onFetchAllBlogs);
  }

  void _onBlogUpload(BlogUpload event, Emitter<BlogState> emit) async {
    try {
      final res = await _uploadBlog(
        UploadBlogParams(
          title: event.title,
          description: event.description,
          image: event.image,
          posterId: event.posterId,
          tags: event.tags,
        ),
      );
      debugPrint('$res');
      res.fold((l) => emit(Failure(l.message)), (r) => emit(BlogSuccess()));
    } catch (e) {
      // On failure
      emit(Failure(e.toString()));
    }
  }

  void _onFetchAllBlogs(FetchAllBlogs event, Emitter<BlogState> emit) async {
    try {
      final res = await _getAllBlogs(NoParams());
      debugPrint('$res');
      res.fold((l) => emit(Failure(l.message)), (r) => emit(BlogsFetched(r)));
    } catch (e) {
      // On failure
      emit(Failure(e.toString()));
    }
  }
}
