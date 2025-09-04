import 'package:flutter/material.dart';
import 'package:my_breathing_space/colors/colors.dart';
import 'package:my_breathing_space/styles/styles.dart';

class Premium extends StatefulWidget {
  const Premium({super.key});

  @override
  State<Premium> createState() => _PremiumState();
}

class _PremiumState extends State<Premium> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.backgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 50),
            Text(
              'My Breathing Space\npremium',
              style: petronaTextStyle,
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 50),

            Row(children: [
              Image.asset('assets/images/tick_green.png', width: 18, height: 18,),
              SizedBox(width: 5),
              Text('Loads of exercises with tutorials, savvy hacks\nand first-hand info', style: montseeratTextStyleSmall.copyWith(letterSpacing: 1, fontSize: 14),)
            ]),


            SizedBox(height: 10),

            Row(children: [
              Image.asset('assets/images/tick_green.png', width: 18, height: 18,),
              SizedBox(width: 5),
              Text('Unlock all teaching content and get the\nfreedom to do what you feel like', style: montseeratTextStyleSmall.copyWith(letterSpacing: 1, fontSize: 14) )
            ]),

            SizedBox(height: 10),

            Row(children: [
              Image.asset('assets/images/tick_green.png', width: 18, height: 18,),
              SizedBox(width: 5),
              Text('New exclusive content every week', style: montseeratTextStyleSmall.copyWith(letterSpacing: 1, fontSize: 14) )
            ]),

            SizedBox(height: 30),

            Text(
              'Choose your plan',
              style: petronaTextStyleSmall
            ),

          ],
        ),
      ),
    );
  }
}
