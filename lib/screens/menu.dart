import 'package:flutter/material.dart';
import 'package:my_breathing_space/colors/colors.dart';
import 'package:my_breathing_space/constants/string.dart';
import 'package:my_breathing_space/screens/chooseSession.dart';
import 'package:my_breathing_space/screens/duration.dart';
import 'package:my_breathing_space/screens/levels.dart';
import 'package:my_breathing_space/screens/session_player.dart';
import 'package:my_breathing_space/screens/styles.dart';

import '../styles/styles.dart';
import '../utility/CustomBlueButton.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          //Heading text
          Padding(
            padding: const EdgeInsets.all(90.0),
            child: Text(AppString.breathe, style: shrikhand),
          ),

          //Duration
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) =>
                            DurationScreen(), // replace with your screen widget
                  ),
                );
              },
              child: SizedBox(
                height: 60,
                width: double.infinity,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.greyDark,
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Image.asset(
                          "assets/images/timer.png",
                          width: 20,
                          height: 20,
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            AppString.tenMin,
                            style: montseeratTextStyleMedium,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Transform.rotate(
                          angle: 1.57,
                          child: Image.asset(
                            "assets/images/arrow.png",
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          //Style
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) =>
                            StylesScreen(), // replace with your screen widget
                  ),
                );
              },
              child: SizedBox(
                height: 60,
                width: double.infinity,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.greyDark,
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Image.asset(
                          "assets/images/energising.png",
                          width: 20,
                          height: 20,
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            AppString.energising,
                            style: montseeratTextStyleMedium,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Transform.rotate(
                          angle: 1.57,
                          child: Image.asset(
                            "assets/images/arrow.png",
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          //Levels
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) =>
                        LevelsScreen(), // replace with your screen widget
                  ),
                );
              },
              child: SizedBox(
                height: 60,
                width: double.infinity,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.greyDark,
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Image.asset(
                          "assets/images/levels.png",
                          width: 20,
                          height: 20,
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            AppString.allLevels,
                            style: montseeratTextStyleMedium,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Transform.rotate(
                          angle: 1.57,
                          child: Image.asset(
                            "assets/images/arrow.png",
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          Spacer(),

          //Button
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 80),
            child: CustomBlueButton(
              text: AppString.breathe,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChooseSession()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
