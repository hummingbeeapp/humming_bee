import 'package:flutter/material.dart';

class UiHelper {
  static CustomImage({required String image}) {
    return Image.asset('assets/image/$image');
  }


  static CustomText({required String text}){
    return Text('$text');
  }

}
