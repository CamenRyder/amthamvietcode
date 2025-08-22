import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/src/config/global_style.dart';

import 'color_constants.dart';

class ThemeConfig {
  static ThemeData get darkTheme => createTheme(
        brightness: Brightness.dark,
        background: ColorConstants.darkScaffoldBackgroundColor,
        cardBackground: ColorConstants.secondaryDarkAppColor,
        primaryText: ColorConstants.grey1MBKED,
        secondaryText1: Colors.white,
        secondaryText2: ColorConstants.yellow2MBKED,
        secondaryText3: ColorConstants.grey6MBKED,
        tertiaryText1: ColorConstants.red1MBKED,
        tertiaryText2: ColorConstants.greenMBKED,
        intermediaryText: Colors.white,
        accentColor: ColorConstants.secondaryDarkAppColor,
        divider: Colors.black45,
        buttonBackground: Colors.white,
        buttonText: ColorConstants.secondaryDarkAppColor,
        disabled: ColorConstants.secondaryDarkAppColor,
        error: Color(0xFFFC2222),
        backGroundIcon: Color.fromRGBO(44, 44, 46, 1),
        dialogColor: Color(0xFF1C1C1E),
        hintColor: ColorConstants().grey2IDP,
      );

  static ThemeData get lightTheme => createTheme(
        brightness: Brightness.light,
        background: ColorConstants.lightScaffoldBackgroundColor,
        cardBackground: ColorConstants.secondaryAppColor,
        primaryText: Colors.pink,
        secondaryText1: Colors.blue,
        secondaryText2: Colors.orange,
        secondaryText3: Colors.yellow,
        tertiaryText1: Colors.green,
        tertiaryText2: Colors.red,
        intermediaryText: Colors.black,
        accentColor: ColorConstants.secondaryAppColor,
        divider: ColorConstants.secondaryAppColor,
        buttonBackground: Colors.black38,
        buttonText: ColorConstants.secondaryAppColor,
        disabled: ColorConstants.secondaryAppColor,
        error: Colors.red,
        backGroundIcon: Color(0xFFF0F0F0),
        dialogColor: Colors.white,
        hintColor: ColorConstants().grey15MBKE,
      );

  static ThemeData createTheme({
    required Brightness brightness,
    required Color background,
    required Color primaryText,
    required Color secondaryText1,
    required Color secondaryText2,
    required Color secondaryText3,
    required Color tertiaryText1,
    required Color tertiaryText2,
    required Color intermediaryText,
    required Color accentColor,
    required Color divider,
    required Color buttonBackground,
    required Color buttonText,
    required Color cardBackground,
    required Color disabled,
    required Color error,
    required Color backGroundIcon,
    required Color dialogColor,
    required Color hintColor,
  }) {
    final baseTextTheme = TextStyle();

    return ThemeData(
      hintColor: hintColor,
      dialogBackgroundColor: dialogColor,
      shadowColor: backGroundIcon,
      primaryColorDark: intermediaryText,
      brightness: brightness,
      canvasColor: background,
      cardColor: background,
      dividerColor: divider,
      dividerTheme: DividerThemeData(
        color: divider,
        space: 1,
        thickness: 1,
      ),
      /*cardTheme: CardTheme(
        color: cardBackground,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAliasWithSaveLayer,
      ),*/
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.0),
                      side: BorderSide(color: Colors.red))),
              padding: MaterialStateProperty.all<EdgeInsets>(
                  const EdgeInsets.all(16)))),
      primaryColor: accentColor,
      appBarTheme: AppBarTheme(
        systemOverlayStyle:
            SystemUiOverlayStyle(statusBarBrightness: brightness),
        color: background,
        iconTheme: IconThemeData(
          color: intermediaryText,
        ),
      ),
      iconTheme: IconThemeData(
        color: secondaryText1,
        size: 16.0,
      ),
      buttonTheme: ButtonThemeData(
        textTheme: ButtonTextTheme.primary,
        colorScheme: ColorScheme(
          brightness: brightness,
          primary: accentColor,
          secondary: accentColor,
          surface: background,
          background: background,
          error: error,
          onPrimary: buttonText,
          onSecondary: buttonText,
          onSurface: buttonText,
          onBackground: buttonText,
          onError: buttonText,
        ),
        padding: const EdgeInsets.all(16.0),
      ),
      cupertinoOverrideTheme: CupertinoThemeData(
        brightness: brightness,
        primaryColor: accentColor,
      ),
      inputDecorationTheme: InputDecorationTheme(
        errorStyle: GlobalStyles.boldStyle.copyWith(color: error),
        labelStyle: GlobalStyles.boldStyle.copyWith(
          fontFamily: '',
          fontWeight: FontWeight.w600,
          fontSize: 16.0,
          color: primaryText.withOpacity(0.5),
        ),
        // hintStyle: GlobalStyles.boldStyle.copyWith(
        //   color: secondaryText,
        //   fontSize: 13.0,
        //   fontWeight: FontWeight.w300,
        // ),
      ),
      fontFamily: '',
      colorScheme: ColorScheme.fromSwatch()
          .copyWith(secondary: accentColor, brightness: brightness),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: accentColor,
        selectionColor: accentColor,
        selectionHandleColor: accentColor,
      ),
    );
  }
}
