import 'package:ai_assistant_project/helper/global.dart';
import 'package:flutter/material.dart';

class CustomBtn extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const CustomBtn({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return //button
    Align(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: const StadiumBorder(),
          elevation: 0,
          textStyle: TextStyle(fontWeight: FontWeight.w500),
          maximumSize: Size(mq.width * .4, 50),
          foregroundColor: Colors.white, // <-- text/icon color
          backgroundColor: Colors.blue,
        ),
        onPressed: onTap,
        child: Text(text),
      ),
    );
  }
}
