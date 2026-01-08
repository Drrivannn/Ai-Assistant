import 'package:ai_assistant_project/helper/global.dart';
import 'package:ai_assistant_project/model/home_type.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomeCard extends StatelessWidget {
  final HomeType homeType;
  const HomeCard({super.key, required this.homeType});

  @override
  Widget build(BuildContext context) {
    Animate.restartOnHotReload = true;
    final double imageSize = mq.width * .35;
    final double fixedHeight = mq.height * .15;

    return Container(
      margin: EdgeInsets.only(bottom: mq.height * .02),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(24)),
        gradient: const LinearGradient(
          colors: [Color(0xFF007AFF), Color(0xFF5856D6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5856D6).withOpacity(0.25),
            blurRadius: 15, // increased blur for softer shadow
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.15), width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: const BorderRadius.all(Radius.circular(24)),
          onTap: homeType.onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: homeType.leftAlign
                ? Row(
                    children: [
                      Container(
                        width: imageSize,
                        height: fixedHeight,
                        padding: homeType.padding,
                        child: Lottie.asset(
                          'assets/lottie/${homeType.lottie}',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        homeType.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold, // Bold text
                          color: Colors.white, // White text
                          letterSpacing: 0.5,
                        ),
                      ),
                      const Spacer(flex: 2),
                    ],
                  )
                : Row(
                    children: [
                      const Spacer(flex: 2),
                      Text(
                        homeType.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold, // Bold text
                          color: Colors.white, // White text
                          letterSpacing: 0.5,
                        ),
                      ),
                      Container(
                        width: imageSize,
                        height: fixedHeight,
                        padding: homeType.padding,
                        child: Lottie.asset(
                          'assets/lottie/${homeType.lottie}',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
          ),
        ),
      ),
    ).animate().fade(duration: 600.ms, curve: Curves.easeIn);
  }
}
