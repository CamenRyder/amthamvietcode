import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

import '../config/global_style.dart';

class CustomButton extends StatelessWidget {
  CustomButton({
    Key? key,
    required this.title,
    required this.function,
    required this.color,
    this.fontSize = appBarSize,
    this.textColor = Colors.white,
    this.width = -1,
    this.enable = true,
  }) : super(key: key);
  final String title;
  double fontSize;
  Color color;
  bool enable;
  double width;
  Function function;
  Color textColor;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (enable) {
          function();
        }
      },
      child: Container(
        // margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        width: width != -1 ? width : double.infinity,
        alignment: Alignment.center,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: color,
        ),
        child: Text(
          title,
          style: GlobalStyles2.boldStyle.copyWith(
            fontSize: appBarSize,
            color: textColor,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
