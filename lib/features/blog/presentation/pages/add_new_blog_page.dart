import 'dart:io';

import 'package:blog_app/core/common/widgets/loding.dart';
import 'package:blog_app/core/cubit/app_user_cubit/appuser_cubit.dart';
import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:blog_app/core/utils/pick_image.dart';
import 'package:blog_app/core/utils/show_snakbar.dart';
import 'package:blog_app/features/blog/domain/entites/blog.dart';
import 'package:blog_app/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:blog_app/features/blog/presentation/pages/blog_page.dart';
import 'package:blog_app/features/blog/presentation/widgets/blog_editor.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddNewBlogPage extends StatefulWidget {
  static route() =>
      MaterialPageRoute(builder: (context) => const AddNewBlogPage());
  const AddNewBlogPage({super.key});

  @override
  State<AddNewBlogPage> createState() => _AddNewBlogPageState();
}

class _AddNewBlogPageState extends State<AddNewBlogPage> {
  final TextEditingController blogTitile = TextEditingController();
  final TextEditingController blogContent = TextEditingController();
  List<String> selectedTags = [];
  File? image;
  final formkey = GlobalKey<FormState>();
  void selectImage() async {
    final pickedImage = await pickImage();
    if (pickedImage != null) {
      setState(() {
        image = File(pickedImage.path);
      });
    }
  }

  void uploadBlog() {
    if (formkey.currentState!.validate() &&
        image != null &&
        selectedTags.isNotEmpty) {
      // Upload blog
      context.read<BlogBloc>().add(
        BlogUpload(
          title: blogTitile.text,
          description: blogContent.text,
          image: image!,
          posterId:
              (context.read<AppuserCubit>().state as AppUserLoggedIn).user.id,
          tags: selectedTags,
        ),
      );
    } else {
      showSnakBar(context, 'Please fill all the fields');
    }
  }

  @override
  void dispose() {
    blogTitile.dispose();
    blogContent.dispose();
    selectedTags.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Blog'),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_rounded, color: Colors.white),
            iconSize: 30,
            onPressed: uploadBlog,
          ),
        ],
        centerTitle: true,
      ),
      body: BlocConsumer<BlogBloc, BlogState>(
        listener: (context, state) {
          if (state is Failure) {
            showSnakBar(context, state.message.toString());
          } else if (state is BlogSuccess) {
            showSnakBar(context, 'Blog uploaded successfully');
            Navigator.pushAndRemoveUntil(
              context,
              BlogPage.route(),
              (_) => false,
            );
          }
        },
        builder: (context, state) {
          if (state is BlogLoading) {
            return const Loding();
          }
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: formkey,
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    if (image != null)
                      GestureDetector(
                        onTap: selectImage,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(
                            image!,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      )
                    else
                      GestureDetector(
                        onTap: selectImage,
                        child: DottedBorder(
                          options: RectDottedBorderOptions(
                            color: Colors.grey,
                            strokeWidth: 2,
                            dashPattern: const [6, 3],
                            padding: const EdgeInsets.all(16),
                          ),
                          child: GestureDetector(
                            onTap: selectImage,
                            child: Container(
                              height: 200,
                              width: double.infinity,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.folder_open, size: 40),
                                  SizedBox(height: 15),
                                  Text(
                                    'Select Blog Image',
                                    style: TextStyle(fontSize: 15),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    SizedBox(height: 30),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            [
                                  'technology',
                                  'science',
                                  'health',
                                  'travel',
                                  'food',
                                  'lifestyle',
                                ]
                                .map(
                                  (tag) => Padding(
                                    padding: const EdgeInsets.only(right: 15.0),
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          if (selectedTags.contains(tag)) {
                                            selectedTags.remove(tag);
                                          } else {
                                            selectedTags.add(tag);
                                          }
                                        });
                                      },
                                      child: Chip(
                                        label: Text(tag),
                                        color: selectedTags.contains(tag)
                                            ? const MaterialStatePropertyAll(
                                                AppPallete.gradient1,
                                              )
                                            : null,
                                        side: BorderSide(
                                          color: selectedTags.contains(tag)
                                              ? Colors.transparent
                                              : const Color.fromARGB(
                                                  255,
                                                  88,
                                                  86,
                                                  86,
                                                ),
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                    SizedBox(height: 30),
                    BlogEditor(controller: blogTitile, hintText: "Blog Title"),
                    SizedBox(height: 20),
                    BlogEditor(
                      controller: blogContent,
                      hintText: "Blog Content",
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
