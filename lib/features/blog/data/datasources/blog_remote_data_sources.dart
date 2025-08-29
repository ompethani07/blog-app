// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:blog_app/core/error/excptions.dart';
import 'package:blog_app/features/blog/data/models/blog_model.dart';

abstract interface class BlogRemoteDataSource {
  Future<BlogModel> uploadBlog(BlogModel blogModel);
  Future<String> uploadImage({required File image, required BlogModel blog});

  Future<List<BlogModel>> fetchBlogs();
}

class BlogRemoteDataSourceImpl implements BlogRemoteDataSource {
  final SupabaseClient supabaseClient;
  BlogRemoteDataSourceImpl({required this.supabaseClient});
  @override
  Future<BlogModel> uploadBlog(BlogModel blogModel) async {
    try {
      final response = await supabaseClient
          .from('blogs')
          .insert(blogModel.toJson())
          .select();
      return BlogModel.fromJson(response[0]);
    } catch (e) {
      throw ServerExcption(message: e.toString());
    }
  }

  @override
  Future<String> uploadImage({
    required File image,
    required BlogModel blog,
  }) async {
    try {
      await supabaseClient.storage
          .from('blog_images')
          .upload('${blog.id}/${blog.title}', image);
      final imageUrl = supabaseClient.storage
          .from('blog_images')
          .getPublicUrl('${blog.id}/${blog.title}');
      return imageUrl;
    } catch (e) {
      throw ServerExcption(message: e.toString());
    }
  }

  @override
  Future<List<BlogModel>> fetchBlogs() async {
    try {
      final response = await supabaseClient
          .from('blogs')
          .select('*, profiles(name)');
      return (response as List)
          .map(
            (blog) => BlogModel.fromJson(
              blog,
            ).copyWith(posterName: blog['profiles']['name']),
          )
          .toList();
    } catch (e) {
      throw ServerExcption(message: e.toString());
    }
  }
}
