import 'package:flutter/material.dart';
import 'package:my_breathing_space/colors/colors.dart';
import 'package:my_breathing_space/constants/string.dart';
import 'package:my_breathing_space/screens/chooseSession.dart';
import 'package:my_breathing_space/screens/session_player.dart';

import '../styles/styles.dart';
import '../utility/CustomBlueButton.dart';

class DurationScreen extends StatefulWidget {
  const DurationScreen({super.key});

  @override
  State<DurationScreen> createState() => _DurationScreenState();
}

class _DurationScreenState extends State<DurationScreen> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          //Heading text
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(30, 90, 10, 0),
                  child: Image.asset(
                    'assets/images/back_arrow.png',
                    height: 30,
                    width: 30,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 90, 0, 0),
                child: Text(AppString.duration, style: shrikhand),
              ),
            ],
          ),

          //list view
          ListView.builder(
            itemCount: 5,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              bool isSelected = selectedIndex == index;

              return GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: SizedBox(
                      height: 60,
                      width: double.infinity,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color:
                              isSelected ? AppColors.blue : AppColors.greyDark,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Center(
                                child: Text(
                                  AppString.tenMin,
                                  style: montseeratTextStyleMedium,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          Spacer(),

          //Button
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 80),
            child: CustomBlueButton(
              text: AppString.save,
              onPressed: () {
                if (selectedIndex == null) {
                  //No item selected
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Please select a level before proceeding."),
                    ),
                  );
                } else {
                  Navigator.pop(context);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
