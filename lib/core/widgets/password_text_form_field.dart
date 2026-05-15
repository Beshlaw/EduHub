import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PasswordTextFormField extends StatefulWidget {
  const PasswordTextFormField({
    super.key,
    required this.hintText,
    this.controller,
    this.onChanged,
    this.validator,
  });
  final String hintText;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;

  @override
  State<PasswordTextFormField> createState() => _PasswordTextFormFieldState();
}

class _PasswordTextFormFieldState extends State<PasswordTextFormField> {
  bool _isObscure = true;
  void passwordVisibility() {
    setState(() {
      _isObscure = !_isObscure;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: widget.onChanged,
      controller: widget.controller,
      validator: widget.validator,
      obscureText: _isObscure,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: Icon(CupertinoIcons.lock),
        suffixIcon: InkWell(
          onTap: () {
            passwordVisibility();
          },
          child: Icon(
            _isObscure ? CupertinoIcons.eye : CupertinoIcons.eye_fill,
          ),
        ),
      ),
    );
  }
}
