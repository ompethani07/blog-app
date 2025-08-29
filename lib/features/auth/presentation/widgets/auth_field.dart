import 'package:flutter/material.dart';

class AuthField extends StatefulWidget {
  final String hintText;
  final TextEditingController textEditingController;
  final bool isPassword; // instead of isObsecureText
  const AuthField({
    Key? key,
    required this.hintText,
    required this.textEditingController,
    this.isPassword = false,
  }) : super(key: key);

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText =
        widget.isPassword; // start with true if it's a password field
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: _obscureText,
      controller: widget.textEditingController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "${widget.hintText} is missing";
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: widget.hintText,
        suffixIcon: widget.isPassword
            ? IconButton(
                padding: EdgeInsets.only(right: 25),
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : null,
      ),
    );
  }
}
