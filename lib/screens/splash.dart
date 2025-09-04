import 'package:flutter/material.dart';
import 'package:my_breathing_space/colors/colors.dart';
import 'package:my_breathing_space/constants/string.dart';
import 'package:my_breathing_space/screens/menu.dart';
import 'package:my_breathing_space/screens/program_detail.dart';
import 'package:my_breathing_space/screens/session_detail.dart';

import '../styles/styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate after 3 seconds
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MenuScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.backgroundColor, // Start color (example blue)
              AppColors.blue,
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo.png', width: 200, height: 200),
              SizedBox(height: 20),
              Text(AppString.humming_bee, style: shrikhand),
            ],
          ),
        ),
      ),
    );
  }
}
