// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  const MyButton({
    super.key,
    this.pressed,
    required this.child,
    required this.vertical,
  });

  final void Function()? pressed;
  final Widget child;
  final double vertical;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: pressed,

        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: vertical),
        ),
        child: child,
      ),
    );
  }
}
