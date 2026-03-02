import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final TextInputType type;
  final Widget? suffix;
  final int? maxLength;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.type,
    this.maxLength,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoTextField(
      controller: controller,
      placeholder: hint,
      keyboardType: type,
      suffix: suffix,
      maxLength: maxLength,
      placeholderStyle: TextStyle(fontSize: 15, color: Colors.grey[700]),
    );
  }
}
