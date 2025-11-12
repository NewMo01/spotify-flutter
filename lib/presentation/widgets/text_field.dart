import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  const MyTextField({
    super.key,
    required this.controller,
    required this.hintTxt,
  });

  final TextEditingController controller;
  final String hintTxt;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextFormField(
        controller: controller,
        validator: validator,
        textAlignVertical: TextAlignVertical.center,
        textAlign: TextAlign.left,

        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 30,
          ),
       
          hintText: hintTxt,
        ).applyDefaults(Theme.of(context).inputDecorationTheme),
      ),
    );
  }

  String? validator(String? s) {
    if (s!.isEmpty) return 'Please fill empty fields';
    return null;
  }
}
