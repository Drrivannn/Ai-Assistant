import 'package:ai_assistant_project/helper/global.dart';
import 'package:ai_assistant_project/model/home_type.dart';
import 'package:ai_assistant_project/widget/home_card.dart';
import 'package:flutter/material.dart';

/// Home Tab: Displays the grid/list of available AI Features.
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure mq is initialized (safe check)
    mq = MediaQuery.sizeOf(context);

    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: mq.width * 0.04,
        vertical: mq.height * 0.04,
      ),
      // Maps each HomeType (Chat, Image) to a clickable Card widget
      children: HomeType.values.map((e) => HomeCard(homeType: e)).toList(),
    );
  }
}
