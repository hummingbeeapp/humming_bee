import 'package:flutter/material.dart';
import 'package:my_breathing_space/colors/colors.dart';
import 'package:my_breathing_space/constants/string.dart';
import 'package:my_breathing_space/screens/session_player.dart';
import 'package:my_breathing_space/styles/styles.dart';

class ProgramDetail extends StatefulWidget {
  const ProgramDetail({super.key});

  @override
  State<ProgramDetail> createState() => _ProgramDetailState();
}

class _ProgramDetailState extends State<ProgramDetail> {
  double _rotationAngle = 0.0;

  void _rotate() {
    setState(() {
      //Rotate the image by 90 degrees on click
      _rotationAngle += 90.0;
      if (_rotationAngle == 360) {
        _rotationAngle = 0.0; // Reset to 0 degrees if 360 degrees is reached
      }
    });
  }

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
                  'Kapalabhati',
                  style: petronaTextStyle.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  'Tutorial',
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

                //Method
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Method',
                      style: petronaTextStyleSmall.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 21,
                      ),
                    ),
                    GestureDetector(
                      onTap: _rotate,
                      child: Transform.rotate(
                        angle: _rotationAngle,
                        child: Image.asset(
                          'assets/images/arrow.png',
                          width: 16,
                          height: 16,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 40),

                //Benefits
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Benefits',
                      style: petronaTextStyleSmall.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 21,
                      ),
                    ),
                    Image.asset(
                      'assets/images/arrow.png',
                      width: 16,
                      height: 16,
                    ),
                  ],
                ),

                SizedBox(height: 40),

                //Contra-indications
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Contra-indications',
                      style: petronaTextStyleSmall.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 21,
                      ),
                    ),
                    Image.asset(
                      'assets/images/arrow.png',
                      width: 16,
                      height: 16,
                    ),
                  ],
                ),

                SizedBox(height: 40),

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
                          AppString.watch_tutorial,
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
