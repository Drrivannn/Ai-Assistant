import 'package:ai_assistant_project/helper/global.dart';
import 'package:ai_assistant_project/widget/custom_loading.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    mq = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SizedBox(
        width: double.maxFinite,
        child: Column(
          children: [
            const Spacer(flex: 1),
            Card(
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              child: Padding(
                padding: EdgeInsets.all(mq.width * 0.05),
                child: Image.asset(
                  'assets/images/logo.png',
                  width: mq.width * 0.15,
                ),
              ),
            ),

            //spacer
            const Spacer(),

            //custom laoding
            const CustomLoading(),
          ],
        ),
      ),
    );
  }
}
