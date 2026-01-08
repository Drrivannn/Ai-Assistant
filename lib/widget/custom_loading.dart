import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class CustomLoading extends StatelessWidget {
  const CustomLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      height: 80,
      child: Lottie.asset(
        'assets/lottie/AI_animation.json',
        fit: BoxFit.contain,
      ),
    );
  }
}