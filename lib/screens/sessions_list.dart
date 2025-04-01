import 'package:flutter/material.dart';
import 'package:my_breathing_space/screens/session_detail.dart';
import 'package:my_breathing_space/styles/styles.dart';

import '../colors/colors.dart';

class SessionList extends StatelessWidget {
  SessionList({super.key});

  String sessionType = 'Initiation';

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30),
          //Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.arrow_back, color: Colors.white),
              SizedBox(width: 20),
              Text(sessionType, style: petronaTextStyle),
              SizedBox(
                height: 40,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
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
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: EdgeInsets.all(10),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/pro.png',
                          width: 22,
                          height: 22,
                        ),
                        SizedBox(width: 5),
                        Text(
                          'Go pro',
                          style: montseeratTextStyleSmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),

          // Button widgets
          if (sessionType != 'Initiation')
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(10),
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 1),
                      borderRadius: BorderRadius.circular(5),
                      color: Color(0x54FFFFFF),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star, color: Colors.white),
                        SizedBox(width: 5),
                        Text('Beginner', style: montseeratTextStyleSmall),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(10),
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(width: 1, color: Colors.white),
                      borderRadius: BorderRadius.circular(5),
                      color: Color(0x54FFFFFF),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.timer, color: Colors.white),
                        SizedBox(width: 5),
                        Text('10 mins', style: montseeratTextStyleSmall),
                      ],
                    ),
                  ),
                ),
              ],
            ),

          SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(
              'Up next:',
              style: montseeratTextStyleSmall.copyWith(fontSize: 16),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              color: AppColors.greyDark,
              borderRadius: BorderRadius.circular(8),
            ),
            margin: EdgeInsets.all(10),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/dummy.png',
                  width: 80,
                  height: 80,
                ),
                SizedBox(width: 5),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bhastrika Pranayama',
                        style: montseeratTextStyleSmall.copyWith(
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        'Beginner - 10 mins',
                        style: montseeratTextStyleSmall,
                      ),
                      Text(
                        'Bhramari - Nadi Sodhana - Kapalabathi',
                        style: montseeratTextStyleSmall.copyWith(
                          color: AppColors.grey,
                          fontSize: 10,
                        ),
                      ),
                      Text(
                        'Surya Bedhana - Savasana',
                        style: montseeratTextStyleSmall.copyWith(
                          color: AppColors.grey,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/images/tick_done.png',
                    width: 20,
                    height: 20,
                  ),
                ),
              ],
            ),
          ),


          SizedBox(height: 40),

          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(
              'Explore:',
              style: montseeratTextStyleSmall.copyWith(fontSize: 16),
            ),
          ),

          //list of items
          ListView.builder(
            itemCount: 5,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SessionDetail()),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.greyDark,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  margin: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/dummy.png',
                        width: 80,
                        height: 80,
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Bhastrika Pranayama',
                              style: montseeratTextStyleSmall.copyWith(
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              'Beginner - 10 mins',
                              style: montseeratTextStyleSmall,
                            ),
                            Text(
                              'Bhramari - Nadi Sodhana - Kapalabathi',
                              style: montseeratTextStyleSmall.copyWith(
                                color: AppColors.grey,
                                fontSize: 10,
                              ),
                            ),
                            Text(
                              'Surya Bedhana - Savasana',
                              style: montseeratTextStyleSmall.copyWith(
                                color: AppColors.grey,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(
                          'assets/images/tick_done.png',
                          width: 20,
                          height: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
