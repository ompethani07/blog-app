import 'package:blog_app/core/common/widgets/loding.dart';
import 'package:blog_app/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:blog_app/features/blog/presentation/pages/add_new_blog_page.dart';
import 'package:blog_app/features/blog/presentation/widgets/blog_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlogPage extends StatefulWidget {
  const BlogPage({super.key});

  static route() => MaterialPageRoute(builder: (context) => const BlogPage());

  @override
  State<BlogPage> createState() => _BlogPageState();
}

class _BlogPageState extends State<BlogPage> {
  @override
  void initState() {
    context.read<BlogBloc>().add(FetchAllBlogs());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Blog App'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.add_circle_outline_outlined,
              color: Colors.white,
            ),
            iconSize: 32,
            onPressed: () {
              Navigator.push(context, AddNewBlogPage.route());
              // Implement search functionality here
            },
          ),
        ],
      ),
      body: BlocConsumer<BlogBloc, BlogState>(
        listener: (context, state) {
          if (state is Failure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message.toString())));
          }
        },
        builder: (context, state) {
          if (state is BlogLoading) {
            return const Loding();
          }
          if (state is BlogsFetched) {
            final blogs = state.blogs;
            if (blogs.isEmpty) {
              return const Center(child: Text('No blogs available.'));
            } else {
              return ListView.builder(
                itemCount: blogs.length,
                itemBuilder: (context, index) {
                  final blog = blogs[index];
                  return BlogCard(blog: blog);
                },
              );
            }
          }
          const SizedBox();
          return const Center(child: Text('Something went wrong!'));
        },
      ),
    );
  }
}
