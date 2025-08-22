import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class PieChartNote extends StatelessWidget {
  final Color color;
  final String text;
  final bool isSquare;
  final double size;
  final String value;
  final String ratio;
  final Color textColor;

  const PieChartNote({
    Key? key,
    required this.color,
    required this.text,
    required this.isSquare,
    required this.ratio,
    required this.value,
    this.size = 16,
    this.textColor = const Color(0xff505050),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: <Widget>[
        CircleAvatar(
          backgroundColor: color,
          radius: 5,
        ),
        SizedBox(
          width: 5,
        ),
        SizedBox(
          width: 40,
          child: AutoSizeText(
            text,
            textAlign: TextAlign.center,
            style: GlobalStyles.boldStyle
                .copyWith(color: color, fontSize: smallSize),
          ),
        ),
        SizedBox(
          width: 3,
        ),
        Expanded(
          child: Column(
            children: [
              AutoSizeText(
                minFontSize: 12,
                maxFontSize: 14,
                overflow: TextOverflow.clip,
                maxLines: 2,
                value,
                style: GlobalStyles.normalStyle
                    .copyWith(color: Colors.white, fontSize: smallSize),
              ),
              AutoSizeText(
                overflow: TextOverflow.clip,
                maxLines: 2,
                "(" + ratio + "%)",
                style: GlobalStyles.normalStyle
                    .copyWith(color: Colors.white, fontSize: smallSize),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
