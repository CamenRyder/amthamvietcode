import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/config/size_screen.dart';

class BestBirdAskChart extends StatefulWidget {
  double ratio;
  double raito2;
  BestBirdAskChart({super.key, required this.ratio,required this.raito2});

  @override
  State<BestBirdAskChart> createState() => _BestBirdAskChartState();
}

class _BestBirdAskChartState extends State<BestBirdAskChart> {
  @override
  Widget build(BuildContext context) {
    double widthpa = (GetSize().getWidth(context) * 2 / 3) / 100;
    return Column(
      children: [
        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AutoSizeText(
                "Bid",
                style: GlobalStyles.boldStyle,
              ),
              Text("Ask", style: GlobalStyles.boldStyle)
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(widget.ratio.toString() + "%",
                style:
                    GlobalStyles.boldStyle.copyWith(color: Color(0xFF11DE63))),
            Stack(
              alignment: Alignment.centerLeft,
              children: [
                Container(
                  width: widthpa * 100,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Color(0xFFFC2222),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                Container(
                  height: 12,
                  width: widthpa * widget.ratio,
                  decoration: BoxDecoration(
                    color: Color(0xFF11DE63),
                    borderRadius: BorderRadius.circular(10),
                  ),
                )
              ],
            ),
            Text(
              ( widget.raito2).toStringAsFixed(1) + "%",
              style: GlobalStyles.boldStyle.copyWith(color: Color(0xFFFC2222)),
            ),
          ],
        ),
      ],
    );
  }
}
