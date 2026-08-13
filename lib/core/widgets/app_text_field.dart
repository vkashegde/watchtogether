import 'package:flutter/material.dart';

/// Standard labeled text field, wrapping [TextFormField] so hint
/// placement and submit/validator wiring stay consistent across forms.
class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.hintText,
    super.key,
    this.controller,
    this.onFieldSubmitted,
    this.textInputAction,
    this.autofocus = false,
  });

  final String hintText;
  final TextEditingController? controller;
  final void Function(String)? onFieldSubmitted;
  final TextInputAction? textInputAction;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      autofocus: autofocus,
      onFieldSubmitted: onFieldSubmitted,
      textInputAction: textInputAction,
      decoration: InputDecoration(hintText: hintText),
    );
  }
}
