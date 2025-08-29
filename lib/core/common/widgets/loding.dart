import 'package:flutter/material.dart';

class Loding extends StatelessWidget {
  const Loding({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}