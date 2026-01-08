import 'package:ai_assistant_project/helper/global.dart';
import 'package:ai_assistant_project/helper/pref.dart';
import 'package:ai_assistant_project/screen/auth/auth_wrapper.dart';
import 'package:ai_assistant_project/model/onboard.dart';
import 'package:ai_assistant_project/widget/custom_btn.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:get/get.dart';

class OboardingScreen extends StatefulWidget {
  const OboardingScreen({super.key});

  @override
  State<OboardingScreen> createState() => _OboardingScreenState();
}

class _OboardingScreenState extends State<OboardingScreen> {
  final PageController c = PageController();
  int _curr = 0; // State variable to track current page index

  @override
  void initState() {
    super.initState();
    c.addListener(() {
      setState(() {
        _curr = c.page!.round();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final list = [
      Onboard(
        title: "Ask Me Anything",
        subtitle: "I can help you anytime and anything you ask",
        lottie: 'AI_Messenger',
      ),
      Onboard(
        title: "Your AI Assistant",
        subtitle: "I am here to make your life easier and more fun",
        lottie: 'AI_Automation',
      ),
    ];

    return Scaffold(
      body: PageView.builder(
        controller: c,
        itemCount: list.length,
        itemBuilder: (ctx, ind) {
          final islast = ind == list.length - 1;

          return Column(
            children: [
              // Lottie
              Lottie.asset(
                'assets/lottie/${list[ind].lottie}.json',
                height: mq.height * .6,
                width: islast ? mq.width * .7 : null,
              ),

              // Title
              Text(
                list[ind].title,
                style: const TextStyle(
                  fontSize: 24, // Larger font
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),

              SizedBox(height: mq.height * .015),

              // Subtitle
              SizedBox(
                width: mq.width * .7,
                child: Text(
                  list[ind].subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.grey[400]
                        : Colors.grey[600],
                  ),
                ),
              ),

              const Spacer(),

              // Dots (Updated Design)
              Wrap(
                spacing: 10,
                children: List.generate(
                  list.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: i == _curr ? 20 : 10, // Dynamic width
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _curr
                          ? const Color(0xFF007AFF) // Blue
                          : Colors.grey.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // Button
              CustomBtn(
                text: islast ? 'Get Started' : 'Next',
                onTap: () {
                  if (islast) {
                    // Save preference
                    Pref.showOnboarding = false;
                    // Navigate to AuthWrapper, skipping splash
                    Get.offAll(() => const AuthWrapper(showSplash: false));
                  } else {
                    c.nextPage(
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.ease,
                    );
                  }
                },
              ),

              const Spacer(flex: 2),
            ],
          );
        },
      ),
    );
  }
}
//  Column(
//         // crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           //lottie
//           Lottie.asset(
//             'assets/lottie/AI_Messenger.json',
//             height: mq.height * .6,
//           ),

//           //title
//           Text(
//             "ask me anything",
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w900,
//               letterSpacing: 0.5,
//             ),
//           ),

//           //for adding some space
//           SizedBox(height: mq.height * .01),

//           //subtitle
//           SizedBox(
//             width: mq.width * .7,
//             child: Text(
//               "I can help you anytime and anything you ask",
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 13.5,
//                 fontWeight: FontWeight.w100,
//                 letterSpacing: 0.5,
//                 color: Colors.grey[700],
//               ),
//             ),
//           ),
//           Spacer(),
//           //dots
//           Wrap(
//             spacing: 10,
//             children: List.generate(
//               2,
//               (i) => Container(
//                 width: 10,
//                 height: 8,
//                 decoration: BoxDecoration(
//                   color: Colors.teal[600],
//                   borderRadius: BorderRadius.circular(5),
//                 ),
//               ),
//             ),
//           ),
//           Spacer(),
//           //button
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               shape: const StadiumBorder(),
//               elevation: 0,
//               textStyle: TextStyle(fontWeight: FontWeight.w300),
//               maximumSize: Size(mq.width * .4, 50),
//               foregroundColor: Colors.white, // <-- text/icon color
//               backgroundColor: Colors.blue,
//             ),
//             onPressed: () {},
//             child: Text('next'),
//           ),
//           Spacer(flex: 2),
//         ],
//       ),
