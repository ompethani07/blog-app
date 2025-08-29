import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:blog_app/features/blog/domain/entites/blog.dart';

class BlogDetailPage extends StatelessWidget {
  final Blog blog;
  const BlogDetailPage({Key? key, required this.blog}) : super(key: key);

  static route() => MaterialPageRoute(
    builder: (context) => BlogDetailPage(
      blog: ModalRoute.of(context)!.settings.arguments as Blog,
    ),
  );

  /// Calculate reading time
  String calculateReadingTime(String content) {
    final words = content.trim().split(RegExp(r'\s+')).length;
    final minutes = (words / 200).ceil();
    return "$minutes min read";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Title
            Text(
              blog.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),

            /// Author
            Text(
              "By ${blog.posterName ?? 'Unknown'}",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[400],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 6),

            /// Date + Reading Time
            Row(
              children: [
                Text(
                  blog.updateAt.toString().split(' ')[0],
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
                const SizedBox(width: 12),
                Text(
                  calculateReadingTime(blog.content),
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),
            const SizedBox(height: 20),

            /// Blog Image (Offline + Online)
            if (blog is dynamic && (blog as dynamic).imageBytes != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(
                  (blog as dynamic).imageBytes as Uint8List,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              )
            else if (blog.imageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  blog.imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              )
            else
              Container(
                height: 200,
                width: double.infinity,
                color: Colors.grey[800],
                child: const Icon(Icons.image, size: 50, color: Colors.white70),
              ),

            const SizedBox(height: 20),

            /// Blog Content
            Text(
              blog.content,
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.grey[200],
              ),
            ),
            const SizedBox(height: 20),

            /// Tags
            Wrap(
              spacing: 8,
              children: blog.tags
                  .map(
                    (tag) => Chip(
                      label: Text(tag),
                      backgroundColor: Colors.grey[850],
                      labelStyle: const TextStyle(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
