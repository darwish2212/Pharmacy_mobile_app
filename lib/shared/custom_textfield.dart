import 'package:flutter/material.dart';

class MyTextfield extends StatelessWidget {
  final TextInputType textInputTypee;
  final bool ispassword;
  final String hinttext;

  MyTextfield({
    super.key,
    required this.textInputTypee,
    required this.ispassword,
    required this.hinttext, required TextEditingController controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      child: TextField(
        keyboardType: textInputTypee,
        obscureText: ispassword,
        decoration: InputDecoration(
          hintText: hinttext,
          enabledBorder: OutlineInputBorder(
            borderSide: Divider.createBorderSide(context),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
          ),
          filled: true,
          contentPadding: const EdgeInsets.all(12),
        ),
      ),
    );
  }
}
