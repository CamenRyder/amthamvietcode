import 'package:fl_chart/fl_chart.dart';
import 'package:msvn/main.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/screens/asset/widget/pie_chart_sample.dart';
import 'package:msvn/src/screens/market/demo_model.dart';
import 'package:shared/modules/asset/models/portfolio_model.dart';

class PieChartSample extends StatefulWidget {
  List<PortfolioItem> portfolioItemes;
  PieChartSample({super.key, required this.portfolioItemes});

  @override
  State<StatefulWidget> createState() => _PieChart2State();
}

class _PieChart2State extends State<PieChartSample> {
  int touchedIndex = -1;
  List<PortfolioItem> _portfolioItemes1 = [];
  List<DemoModelChart> listItemChart = [];
  num getTotal() {
    num total = 0;
    for (var element in _portfolioItemes1) {
      total = total + element.currentInvestValue!;
    }
    print("totalL " + total.toString());
    return total;
  }

  Color getColor(index) {
    switch (index) {
      case 0:
        return ColorConstants().green1MBKE;
        break;
      case 1:
        return ColorConstants().red1MBKE;
        break;
      case 2:
        return ColorConstants().yellow1MBKE;
        break;
      case 3:
        return ColorConstants().blue1MBKE;
        break;
      case 4:
        return ColorConstants().purple1;
        break;
      default:
        return ColorConstants().green1MBKE;
    }
  }

  List<DemoModelChart> mapListModelChart() {
    List<int> listIndex = [];
    num total = getTotal();
    List<DemoModelChart> listTop5 = [];
    DemoModelChart? item;
    bool getbool(int index) {
      for (int i = 0; i < listIndex.length; i++) {
        if (index == listIndex[i]) {
          return true;
        }
      }
      return false;
    }

    if (_portfolioItemes1.length > 5) {
      num raito = 0;
      num totalItem = 0;
      listIndex = [];
      int index = 0;
      for (int j = 0; j < 4; j++) {
        print(
            "mapListModelChart: leght: " + _portfolioItemes1.length.toString());

        num max = 0;

        for (int i = 0; i < _portfolioItemes1.length; i++) {
          print("mapListModelChart: max: " +
              max.toString() +
              " currentInvestValue: " +
              _portfolioItemes1[i].currentInvestValue.toString());
          if (_portfolioItemes1[i].currentInvestValue! >= max) {
            if (getbool(i) == false) {
              print("mapListModelChart: max: Thoả");
              print("mapListModelChart: max: " +
                  max.toString() +
                  " currentInvestValue: " +
                  _portfolioItemes1[i].currentInvestValue.toString());
              max = _portfolioItemes1[i].currentInvestValue!;

              item = DemoModelChart(
                  title: _portfolioItemes1[i].symbol!,
                  value: _portfolioItemes1[i].currentInvestValue!,
                  ratio: _portfolioItemes1[i].currentInvestValue! / total * 100,
                  color: getColor(j));

              index = i;
            }
          }
        }

        listIndex.add(index);
        raito = raito + item!.ratio * 100;
        totalItem = totalItem + item.value;
        listTop5.add(item!);
      }
      listTop5.add(DemoModelChart(
          title: LocaleKeys.others.tr(),
          value: total - totalItem,
          ratio: (total - totalItem) / total * 100,
          color: ColorConstants().grey6MBKE));
    } else {
      num totalItem = 0;

      for (int i = 0; i < _portfolioItemes1.length; i++) {
        item = DemoModelChart(
            title: _portfolioItemes1[i].symbol!,
            value: _portfolioItemes1[i].currentInvestValue!,
            ratio: _portfolioItemes1[i].currentInvestValue! / total * 100,
            color: getColor(i));
        totalItem = totalItem + _portfolioItemes1[i].currentInvestValue!;
        listTop5.add(item);
      }
    }
    return listTop5;
  }

  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      _portfolioItemes1 = widget.portfolioItemes;
      listItemChart = mapListModelChart();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const SizedBox(
          height: 10,
        ),
        Expanded(
          child: AspectRatio(
            aspectRatio: 1,
            child: Stack(
              children: [
                PieChart(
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
                        touchedIndex = pieTouchResponse
                            .touchedSection!.touchedSectionIndex;
                      });
                    }),
                    borderData: FlBorderData(
                      show: false,
                    ),
                    startDegreeOffset: 270,
                    sectionsSpace: 0,
                    centerSpaceRadius: GetSize().getWidth(context) / 7,
                    sections: showingSections(listItemChart),
                  ),
                ),
                Center(
                  child: AutoSizeText(
                    getTotal().convertNumberZero(),
                    style: GlobalStyles.normalStyle
                        .copyWith(color: Colors.white, fontSize: normalSize),
                  ),
                )
              ],
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: EdgeInsets.only(right: 10),
            // height: 21.0 * listItemChart.length,
            constraints: BoxConstraints(
              minHeight: 16.0 * listItemChart.length,
              maxHeight: 35.0 * listItemChart.length,
            ),
            child: ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: ((context, index) {
                return Column(
                  children: [
                    PieChartNote(
                      color: listItemChart[index].color,
                      text: listItemChart[index].title,
                      isSquare: true,
                      value:
                          listItemChart[index].value.convertDoubleNumberZero(),
                      ratio:
                          listItemChart[index].ratio.convertDoubleNumberZero(),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                  ],
                );
              }),
              itemCount: listItemChart.length,
            ),
          ),
        ),
      ],
    );
  }

  List<PieChartSectionData> showingSections(List<DemoModelChart> listChart) {
    return List.generate(listChart.length, (i) {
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
      }
    });
  }
}
