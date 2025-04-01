import 'package:flutter/material.dart';
import 'package:my_breathing_space/screens/sessions_list.dart';

import '../styles/styles.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double sliderValue = 0; // Initial value for the slider
  String sliderLabel = 'Initiation';
  String secondSliderLabel = '10 mins';
  double secondSliderValue = 0; // Initial value for the second slider

  void onSliderChanged(double value) {
    setState(() {
      sliderValue = value;
      if (sliderValue <= 0.25) {
        sliderLabel = 'Initiation';
        secondSliderValue = 0; //Refreshing the second label
        secondSliderLabel = '10 mins';
      } else if (sliderValue <= 0.5) {
        sliderLabel = 'Beginner';
      } else if (sliderValue <= 0.75) {
        sliderLabel = 'Intermediate';
      } else {
        sliderLabel = 'Advanced';
      }
    });
  }

  void onSecondSliderChanged(double value) {
    setState(() {
      secondSliderValue = value;
      if (secondSliderValue <= 0.25) {
        secondSliderLabel = '10 mins';
      } else if (secondSliderValue <= 0.75) {
        secondSliderLabel = '30 mins';
      } else {
        secondSliderLabel = '60 mins';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/home_bg.jpg',
              fit: BoxFit.cover, // Makes the image cover the entire screen
            ),
          ),
          // Positioned widgets on top of the background
          Positioned(
            top: 100, // You can adjust the position of the text here
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'What kind of breathing session\nwould you like today?',
                style: petronaTextStyleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          Positioned(
            bottom: 0, // Positions the widget at the bottom
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  topLeft: Radius.circular(20),
                ),
                border: Border(
                  top: BorderSide(
                    color: Colors.white.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                color: Color(0xFF1D1D2169),
              ),
              child: Column(
                children: [
                  SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star_border, color: Colors.white),
                      SizedBox(width: 10),
                      Text(
                        sliderLabel,
                        style: montseeratTextStyle.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  Slider(
                    value: sliderValue,
                    min: 0,
                    max: 1,
                    onChanged: onSliderChanged,
                    activeColor: Colors.blue,
                  ),

                  SizedBox(height: 10),

                  if (sliderValue > 0.25)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.timer, color: Colors.white),
                        SizedBox(width: 10),
                        Text(
                          secondSliderLabel,
                          style: montseeratTextStyle.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                  // Conditionally render the second slider based on the first slider's value
                  if (sliderValue > 0.25)
                    Slider(
                      min: 0,
                      max: 1,
                      value: secondSliderValue,
                      onChanged: onSecondSliderChanged,
                      activeColor: Colors.blue,
                    ),

                  Padding(
                    padding: const EdgeInsets.all(14.0),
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
                                builder: (context) => SessionList(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            // Make the ElevatedButton background transparent
                            shadowColor: Colors.transparent,
                          ),
                          child: Text(
                            'Breathe',
                            style: montseeratTextStyle.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
