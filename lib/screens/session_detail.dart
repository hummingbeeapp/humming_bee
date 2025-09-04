import 'package:flutter/material.dart';
import 'package:my_breathing_space/colors/colors.dart';
import 'package:my_breathing_space/screens/guidelines.dart';
import 'package:my_breathing_space/screens/program_detail.dart';
import 'package:my_breathing_space/styles/styles.dart';

import '../constants/string.dart';
import '../utility/CustomBlueButton.dart';
import 'chooseSession.dart';

class SessionDetail extends StatefulWidget {
  const SessionDetail({super.key});

  @override
  State<SessionDetail> createState() => _SessionDetailState();
}

class _SessionDetailState extends State<SessionDetail> {
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      // This keeps the button at the bottom
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 50),
        child: CustomBlueButton(
          text: AppString.begin_session,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Guidelines()),
            );
          },
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset('assets/images/pose.png'),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 4, 0, 0),
                    child: Text(AppString.program, style: shrikhand),
                  ),

                  //List
                  ListView.builder(
                    padding: EdgeInsets.fromLTRB(0, 20, 10, 10),
                    itemCount: 5,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Kapalabhati',
                              style: montseeratTextStyleSmall.copyWith(
                                fontWeight: FontWeight.w300,
                                fontSize: 13,
                              ),
                            ),
                            Image.asset(
                              'assets/images/red_pic.png',
                              width: 15,
                              height: 15,
                            ),
                            Text(
                              '3 mins',
                              style: montseeratTextStyleSmall.copyWith(
                                fontWeight: FontWeight.w300,
                                fontSize: 13,
                              ),
                            ),
                            SizedBox(
                              height: 35,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: AppColors.blue,
                                ),
                                child: ElevatedButton(
                                  onPressed: () {
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(
                                    //     builder: (context) => ,
                                    //   ),
                                    // );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: EdgeInsets.all(10),
                                  ),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        'assets/images/video_thumbnail.png',
                                        width: 22,
                                        height: 22,
                                        color: Colors.white,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        AppString.tutorial,
                                        style: montseeratTextStyleSmall
                                            .copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 11,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
