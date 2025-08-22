import 'package:flutter/material.dart';

import '../../../../main.dart';

class DateButton extends StatelessWidget {
  DateButton({
    required this.title,
    required this.textColor,
    required this.backgroundColor,
    required this.function,
  });
  final Function function;
  final String title;
  final Color backgroundColor;
  final Color textColor;
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: GestureDetector(
        onTap: () {
          function();
        },
        child: Container(
          alignment: Alignment.center,
          width: 75,
          height: 40,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(3),
          ),
          child: Text(
            title,
            style: GlobalStyles.normalStyle.copyWith(
              fontSize: 13,
              color: textColor,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
