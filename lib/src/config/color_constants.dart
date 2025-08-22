import 'dart:ui';
import 'package:flutter/material.dart';

Color hexToColor(String hex) {
  assert(RegExp(r'^#([0-9a-fA-F]{6})|([0-9a-fA-F]{8})$').hasMatch(hex),
      'hex color must be #rrggbb or #rrggbbaa');

  return Color(
    int.parse(hex.substring(1), radix: 16) +
        (hex.length == 7 ? 0xff000000 : 0x00000000),
  );
}

class ColorConstants {
  Color mainColor = const Color(0xFFFECF00);
  static Color lightScaffoldBackgroundColor = Colors.white;
  static Color darkScaffoldBackgroundColor = Color(0xFF0E1115);

  static Color secondaryAppColor = hexToColor('#5E92F3');
  static Color secondaryDarkAppColor = Color(0x5E2E353D);
  static Color grey1MBKED = const Color(0xFF848D9C);
  static Color yellow2MBKED = const Color(0xFFFECF00);
  static Color yellow3MBKED = const Color(0xFFEEC945);
  static Color grey6MBKED = const Color(0xFFACB4C9);
  static Color red1MBKED = const Color(0xFFFC2222);
  static Color greenMBKED = Colors.green;
  static Color white1MBKED = Colors.white;
  static Color green1MBKED = const Color(0xFF11DE63);

  Color transparentMBKE = Colors.transparent;
  //yelow

  Color yellow1MBKE = const Color(0xFFF7D146);
  Color yellow2MBKE = const Color(0xFFFECF00);
  Color yellow3MBKE = const Color(0xFFEEC945);
  Color yellow4MBKE = const Color(0xFFCCAF14);
  Color yellow5MBKE = const Color(0xFFFEC611);
  Color yellow6MBKE = const Color(0xFFE8BC27);
  Color yellow7MBKE = const Color(0xFFE0CF72);
//grey
  Color grey1MBKE = const Color(0xFF848D9C);
  Color grey2MBKE = const Color(0xFF515B6F);
  Color grey3MBKE = const Color(0xFF9AA5B7);
  Color grey4MBKE = const Color(0xFFC4C4C4);
  Color grey5MBKE = const Color(0xFF2E353F);
  Color grey6MBKE = const Color(0xFFACB4C9);
  Color grey7MBKE = const Color(0xFFD8D8D8);
  Color grey8MBKE = const Color(0xFF353E48);
  Color grey9MBKE = const Color(0xFFF2F1F6);
  Color grey10MBKE = const Color(0xFFF2F1F6);
  Color grey11MBKE = const Color(0xFFF7F2F7);
  Color grey12MBKE = const Color(0xFF7A98BC);
  Color grey13MBKE = const Color(0xFFF0F0F0);
  Color grey14MBKE = const Color(0xFF8B8B8D);
  Color grey15MBKE = const Color(0xFF777777);
  Color grey16MBKE = const Color(0xFF969696);
  Color grey17MBKE = const Color(0xFFF9F9F9);
  Color grey18MBKE = const Color(0xFFE1E1E2);
  Color grey19MBKE = const Color(0xFFF2F2F2);
  Color grey20MBKE = const Color(0xFF8D9393);
  Color grey21MBKE = const Color(0xFF393C42);
  Color grey22MBKE = const Color(0xFFB1B1B1);
  Color grey23MBKE = const Color(0xFF636363);
  Color grey24MBKE = const Color(0xFF3C3B3B);

  Color grey1IDP = Color(0xFF8D9393);
  Color grey2IDP = const Color.fromRGBO(255, 248, 248, 0.4);

  Color buttonColor = const Color(0xFF232A35);
  //white
  Color white1MBKE = Colors.white;
  Color white2MBKE = Color(0xFF979EA7);
  //green
  Color green1MBKE = const Color(0xFF11DE63);
  Color green2MBKE = Colors.green;
  Color green3MBKE = Color(0xFF11DE63);
  //red
  Color red1MBKE = const Color(0xFFFC2222);
  Color red2MBKE = Color(0xFFF44336);
  Color red3MBKE = Color(0xFFE70A08);
  Color red1TPS = Color(0xFFFC2222);
  //black
  Color black1MBKE = const Color(0xFF030303);
  Color black2MBKE = const Color(0xFF0E1115);
  Color black3MBKE = Color.fromRGBO(34, 45, 57, 0.61);
  Color black4MBKE = const Color(0xFF000000);
  Color black5MBKE = const Color(0xFF2D2D2D);
  Color black6MBKE = const Color(0xFF191919);
  //orances
  Color orancesMBKE = const Color(0xFFFEB700);

  //blue

  Color blue1MBKE = const Color(0xFF007AFF);

  // Color blue1MBKE = const Color(0xFFFECF00);
  Color blue2MBKE = const Color(0xFFD1E4F6);
  Color blue3MBKE = const Color(0xFF00A7EE);
  //Purple
  Color purple1 = const Color(0xFF8551B2);
  Color purple2 = const Color(0xFFA45AEE);

  Color purple3 = const Color(0xFFDE21DF);
  //chart Circel

  Color equityColorChart = const Color(0xFFA49400);

  Color floorColor = const Color(0xFF0ACAE4);
  Color ceilingColor = const Color(0xFF8214DD);
  Color dividendsColorChart = const Color(0xFFBFBDBD);

  /// color relese
  Color yellowRelease = const Color(0xFF007AFF);
  Color blackRelease = Colors.black;
  Color whiteRelease = Colors.white;
  // Color greyRelease = Color.fromARGB(255, 0, 0, 0);
}
