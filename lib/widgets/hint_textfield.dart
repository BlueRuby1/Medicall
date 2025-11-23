import 'package:flutter/material.dart';
class HintTextfield extends StatelessWidget {
  const HintTextfield({super.key, required this.hint, this.textEditingController});
  final String hint;
  final TextEditingController? textEditingController;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textEditingController,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        hintText: hint,
      ),
    );
  }
}