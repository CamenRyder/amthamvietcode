import 'package:flutter/material.dart';
import 'package:msvn/src/widgets/constants.dart';

import '../../main.dart';

class BuildRow extends StatelessWidget {
  BuildRow(
      {Key? key,
      this.fontSize = textSize,
      this.fontWeight = FontWeight.w400,
      required this.title,
      required this.text,
      this.colorText = Colors.black})
      : super(key: key);
  final String title;
  final String text;
  FontWeight? fontWeight;
  Color colorText;
  double fontSize;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Container(
            child: Text(
              title,
              style: GlobalStyles2.normalStyle.copyWith(
                  fontSize: fontSize,
                  color: Theme.of(context).hintColor,
                  fontWeight: fontWeight),
              softWrap: true,
              maxLines: 2,
              textAlign: TextAlign.left,
            ),
          ),
        ),
        SizedBox(
          width: 10,
        ),
        Container(
          child: Text(
            text,
            style: GlobalStyles2.normalStyle.copyWith(
              fontSize: fontSize,
              color: Theme.of(context).primaryColorDark,
            ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
