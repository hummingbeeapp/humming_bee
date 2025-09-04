import 'package:flutter/material.dart';

class UiHelper {
  static CustomImage({
    required String image,
    required double width,
    required double height,
  }) {
    return Image.asset('assets/image/$image', width: width, height: height);
  }

  static CustomText({required String text}) {
    return Text('$text');
  }
}
