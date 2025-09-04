import 'package:flutter/material.dart';
import 'package:my_breathing_space/screens/session_player.dart';
import 'package:my_breathing_space/utility/CustomBlueButton.dart';

import '../colors/colors.dart';
import '../constants/string.dart';
import '../styles/styles.dart';
import 'chooseSession.dart';

class Guidelines extends StatefulWidget {
  const Guidelines({super.key});

  @override
  State<Guidelines> createState() => _GuidelinesState();
}

class _GuidelinesState extends State<Guidelines> {
  bool dontShow = false; // state for checkbox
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
                child: Text(AppString.guidelines, style: shrikhand),
              ),
            ],
          ),

          //List of instructions
          ListView.builder(
            padding: EdgeInsets.fromLTRB(0, 20, 10, 10),
            itemCount: 8,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(30, 20, 0, 0),
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/tick_green.png",
                      width: 23,
                      height: 23,
                    ),
                    SizedBox(width: 8),
                    Text(AppString.empty1, style: montseeratTextStyleMedium),
                  ],
                ),
              );
            },
          ),

          Spacer(),

          Padding(
            padding: const EdgeInsets.fromLTRB(10, 20, 0, 0),
            child: Row(
              children: [
                Checkbox(
                  value: dontShow,
                  onChanged: (bool? value) {
                    setState(() {
                      dontShow = value ?? false;
                    });
                  },
                  activeColor: AppColors.blue, // your custom color
                ),
                Text(AppString.dont_show, style: montseeratTextStyleMedium),
              ],
            ),
          ),

          //Button
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 25, 20, 80),
            child: CustomBlueButton(
              text: AppString.start,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SessionPlayer()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
