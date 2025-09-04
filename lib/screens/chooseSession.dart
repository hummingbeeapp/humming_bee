import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:my_breathing_space/colors/colors.dart';
import 'package:my_breathing_space/screens/session_detail.dart';

import '../constants/string.dart';
import '../styles/styles.dart';

class ChooseSession extends StatefulWidget {
  const ChooseSession({super.key});

  @override
  State<ChooseSession> createState() => _ChooseSessionState();
}

class _ChooseSessionState extends State<ChooseSession> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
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
                child: Text(AppString.choose_your_session, style: shrikhand),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(20, 30, 0, 0),
            child: Text(AppString.up_next, style: montseeratTextStyleMedium),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Container(
              height: 90,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                color: AppColors.greyLight,
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(
                      width: 100,
                      height: double.infinity,
                      child: Image.asset(
                        'assets/images/pose.png',
                        fit:
                            BoxFit
                                .cover, // This will zoom and crop the image to cover the box
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 8),
                        Text(AppString.enter_flow, style: montseeratSemiBold),
                        Text(
                          AppString.beginner,
                          style: montseeratTextStyleSmall,
                        ),
                        SizedBox(height: 8),

                        Text(
                          AppString.bhramari,
                          style: montseeratTextStyleSmall.apply(
                            color: AppColors.customGray,
                          ),
                        ),
                        Text(
                          AppString.shavasana,
                          style: montseeratTextStyleSmall.apply(
                            color: AppColors.customGray,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(20, 30, 0, 15),
            child: Text(AppString.explore, style: montseeratTextStyleMedium),
          ),

          //List of sessions
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: 9,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SessionDetail(),
                        ),
                      );
                    },
                    child: Container(
                      height: 90,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        color: AppColors.greyLight,
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SizedBox(
                              width: 100,
                              height: double.infinity,
                              child: Image.asset(
                                'assets/images/pose.png',
                                fit:
                                    BoxFit
                                        .cover, // This will zoom and crop the image to cover the box
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 8),
                                Text(
                                  AppString.enter_flow,
                                  style: montseeratSemiBold,
                                ),
                                Text(
                                  AppString.beginner,
                                  style: montseeratTextStyleSmall,
                                ),
                                SizedBox(height: 8),

                                Text(
                                  AppString.bhramari,
                                  style: montseeratTextStyleSmall.apply(
                                    color: AppColors.customGray,
                                  ),
                                ),
                                Text(
                                  AppString.shavasana,
                                  style: montseeratTextStyleSmall.apply(
                                    color: AppColors.customGray,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Add other widgets here if needed
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
