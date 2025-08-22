import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market/demo_model.dart';
import 'package:msvn/src/screens/market/widgets/note_circel_chart.dart';

class PieChartSample2 extends StatefulWidget {
  PieChartSample2({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => PieChart2State();
}

class PieChart2State extends State {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: GetSize().getWidth(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          // const SizedBox(
          //   height: 10,
          // ),
          SizedBox(
            width: GetSize().getWidth(context) / 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Indicator(
                  color: Color(0xff0293ee),
                  text: listdemo[0].title,
                  isSquare: true,
                  size: 12,
                  value: listdemo[0].value.toString(),
                  ratio: listdemo[0].ratio.toString(),
                ),
                SizedBox(
                  height: 4,
                ),
                Indicator(
                  color: Color(0xfff8b250),
                  text: listdemo[1].title,
                  isSquare: true,
                  size: 12,
                  value: listdemo[1].value.toString(),
                  ratio: listdemo[1].ratio.toString(),
                ),
                SizedBox(
                  height: 4,
                ),
                Indicator(
                  color: Color(0xff845bef),
                  text: listdemo[2].title,
                  isSquare: true,
                  size: 12,
                  value: listdemo[2].value.toString(),
                  ratio: listdemo[2].ratio.toString(),
                ),
                SizedBox(
                  height: 4,
                ),
                Indicator(
                  color: Color(0xff13d38e),
                  text: listdemo[3].title,
                  isSquare: true,
                  size: 12,
                  value: listdemo[3].value.toString(),
                  ratio: listdemo[3].ratio.toString(),
                ),
                SizedBox(
                  height: 18,
                ),
              ],
            ),
          ),
          Container(
            height: GetSize().getWidth(context) / 3,
            width: GetSize().getWidth(context) / 3,
            child: AspectRatio(
              aspectRatio: 1,
              child: PieChart(
                PieChartData(
                  pieTouchData: PieTouchData(
                      touchCallback: (FlTouchEvent event, pieTouchResponse) {
                    setState(() {
                      if (!event.isInterestedForInteractions ||
                          pieTouchResponse == null ||
                          pieTouchResponse.touchedSection == null) {
                        touchedIndex = -1;
                        return;
                      }
                      touchedIndex =
                          pieTouchResponse.touchedSection!.touchedSectionIndex;
                    });
                  }),
                  borderData: FlBorderData(
                    show: false,
                  ),
                  startDegreeOffset: 270,
                  sectionsSpace: 0,
                  centerSpaceRadius: GetSize().getWidth(context) / 10,
                  sections: showingSections(listdemo),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<PieChartSectionData> showingSections(List<DemoModelChart> listChart) {
    // print("duysss   " + listChart.length.toString());
    return List.generate(4, (i) {
      final isTouched = i == touchedIndex;
      final fontSize = isTouched ? 25.0 : 12.0;
      final radius = isTouched ? 50.0 : 30.0;
      switch (i) {
        case 0:
          return PieChartSectionData(
            color: listChart[0].color,
            value: double.parse(listChart[0].ratio.toString()),
            showTitle: false,
            radius: radius,
            titleStyle: GlobalStyles.boldStyle.copyWith(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 1:
          return PieChartSectionData(
            color: listChart[1].color,
            value: double.parse(listChart[1].ratio.toString()),
            showTitle: false,
            radius: radius,
            titleStyle: GlobalStyles.boldStyle.copyWith(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 2:
          return PieChartSectionData(
            color: listChart[2].color,
            value: double.parse(listChart[2].ratio.toString()),
            showTitle: false,
            radius: radius,
            titleStyle: GlobalStyles.boldStyle.copyWith(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 3:
          return PieChartSectionData(
            color: listChart[3].color,
            value: double.parse(listChart[3].ratio.toString()),
            showTitle: false,
            radius: radius,
            titleStyle: GlobalStyles.boldStyle.copyWith(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        case 4:
          return PieChartSectionData(
            color: listChart[4].color,
            value: double.parse(listChart[4].ratio.toString()),
            showTitle: false,
            radius: radius,
            titleStyle: GlobalStyles.boldStyle.copyWith(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: const Color(0xffffffff)),
          );
        default:
          throw Error();
      }
    });
  }
}
