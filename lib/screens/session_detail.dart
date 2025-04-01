import 'package:flutter/material.dart';
import 'package:my_breathing_space/colors/colors.dart';
import 'package:my_breathing_space/screens/program_detail.dart';
import 'package:my_breathing_space/screens/session_player.dart';
import 'package:my_breathing_space/styles/styles.dart';

class SessionDetail extends StatefulWidget {
  const SessionDetail({super.key});

  @override
  State<SessionDetail> createState() => _SessionDetailState();
}

class _SessionDetailState extends State<SessionDetail> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.backgroundColor,
      child: Column(
        children: [
          Image.asset('assets/images/pose.png'),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 8),

                Text(
                  'Session 1 - Title of the session',
                  style: petronaTextStyle.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  'Beginner',
                  style: montseeratTextStyle.copyWith(
                    fontWeight: FontWeight.w300,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Image.asset(
                      'assets/images/video_thumbnail.png',
                      width: 22,
                      height: 22,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Audio',
                      style: montseeratTextStyleSmall.copyWith(
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    SizedBox(width: 10),

                    Text(
                      '-',
                      style: montseeratTextStyleSmall.copyWith(
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    SizedBox(width: 10),

                    Text(
                      '10 mins',
                      style: montseeratTextStyleSmall.copyWith(
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 50),

                Text(
                  'Program',
                  style: petronaTextStyleSmall.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 21,
                  ),
                ),

                SizedBox(
                  child: ListView.builder(
                    itemCount: 5,
                    shrinkWrap: true,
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
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFF3486BF), // #3486BF
                                      Color(0xFF183F59),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ProgramDetail(),
                                      ),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    // Make the ElevatedButton background transparent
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
                                        'Tutorial',
                                        style: montseeratTextStyleSmall.copyWith(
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
                ),

                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: SizedBox(
                    height: 60,
                    width: double.infinity,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF3486BF), // #3486BF
                            Color(0xFF183F59),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SessionPlayer(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                        ),
                        child: Text(
                          'Start session',
                          style: montseeratTextStyle.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
