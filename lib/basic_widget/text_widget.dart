import 'package:flutter/material.dart';

class MyTextWidget extends StatelessWidget {
  const MyTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Nama saya Rafi Hamdi, belajar Flutter",
      style: TextStyle(color: Color.fromARGB(255, 54, 57, 244), fontSize: 14),
      textAlign: TextAlign.center,
    );
  }
}