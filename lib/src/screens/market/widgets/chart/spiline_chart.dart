import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class SpilineChart extends StatefulWidget {
  List<SplineAreaData>? chartData;
  SpilineChart({super.key, required this.chartData});

  @override
  State<SpilineChart> createState() => _SpilineChartState();
}

class _SpilineChartState extends State<SpilineChart> {
  @override
  List<SplineAreaData> chartData1 = [];
  List<SplineAreaData> chartData2 = [];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      _buildEmptyPointAreaChart(),
      // Container(
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //     children: [
      //       Padding(
      //         padding: const EdgeInsets.only(left: 40),
      //         child: Text(
      //           "9:00",
      //           style: GlobalStyles.normalStyle.copyWith(
      //               color: Colors.white,
      //               fontWeight: FontWeight.w400,
      //               fontSize: 10),
      //         ),
      //       ),
      //       Text(
      //         "11:30",
      //         style: GlobalStyles.normalStyle.copyWith(
      //             color: Colors.white,
      //             fontWeight: FontWeight.w400,
      //             fontSize: 10),
      //       ),
      //       Text(
      //         "14:30",
      //         style: GlobalStyles.normalStyle.copyWith(
      //             color: Colors.white,
      //             fontWeight: FontWeight.w400,
      //             fontSize: 10),
      //       )
      //     ],
      //   ),
      // ),
    ]);
  }

  num getMin() {
    num min = 0;
    if (widget.chartData!.length > 0) {
      min = widget.chartData![0].y1!;
    }
    for (var element in widget.chartData!) {
      if (element.y1! < min) {
        min = element.y1!;
      }
    }
    return min - 10;
  }

  num getMax() {
    num max = 0;
    if (widget.chartData!.length >= 0) {
      max = widget.chartData![0].y1!;
    }
    for (var element in widget.chartData!) {
      if (element.y1! > max) {
        max = element.y1!;
      }
    }
    return max + 10;
  }

  num pass() {
    num min = getMin() * (-1);
    num max = getMax();
    if (max > min) {
      return max;
    } else {
      return min;
    }
  }

  /// Returns the the Cartesian area chart with emptypoints.
  SfCartesianChart _buildEmptyPointAreaChart() {
    return SfCartesianChart(
      plotAreaBorderWidth: 0,
      primaryXAxis: DateTimeAxis(
          interval: 1,
          isVisible: true,
          crossesAt: -200,
          labelRotation: -90,
          dateFormat: DateFormat.Hm(),
          labelStyle: GlobalStyles.normalStyle.copyWith(fontSize: miniSize),
          placeLabelsNearAxisLine: false,
          majorGridLines: const MajorGridLines(width: 0),
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0)),
      primaryYAxis: NumericAxis(
          minimum: -200,
          maximum: 200,
          labelStyle: GlobalStyles.normalStyle.copyWith(fontSize: miniSize),
          majorGridLines: MajorGridLines(
              width: 1,
              color: ColorConstants.grey1MBKED,
              dashArray: <double>[5, 5]),
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0)),
      // primaryYAxis: NumericAxis(
      //     title: AxisTitle(text: 'Rates'),
      //     numberFormat: NumberFormat.compact(),
      //     axisLine: const AxisLine(width: 0),
      //     majorTickLines: const MajorTickLines(size: 0)),
      series: _getEmptyPointAreaSeries(widget.chartData!),
    );
  }

  /// Returns the list of chart series
  /// which need to render on the emptypoints area chart.
  List<SplineAreaSeries<SplineAreaData, DateTime>> _getEmptyPointAreaSeries(
      List<SplineAreaData> chartData) {
    chartData1 = [];
    chartData2 = [];
    for (int i = 0; i < chartData!.length; i++) {
      if (chartData![i].y1! >= 0) {
        if (i != 0) {
          chartData2.add(chartData![i - 1]);
          chartData2.add(chartData![i]);
          chartData1.add(SplineAreaData(year: chartData![i].year));
        } else {
          chartData2.add(chartData![i]);
          chartData1.add(SplineAreaData(year: chartData![i].year));
        }
      } else {
        if (i != 0) {
          chartData1.add(chartData![i - 1]);
          chartData1.add(chartData![i]);
          chartData2.add(SplineAreaData(year: chartData![i].year));
        } else {
          chartData1.add(chartData![i]);
          chartData2.add(SplineAreaData(year: chartData![i].year));
        }
      }
    }
    return <SplineAreaSeries<SplineAreaData, DateTime>>[
      SplineAreaSeries<SplineAreaData, DateTime>(
          dataSource: chartData1,
          color: ColorConstants().red1MBKE.withOpacity(0.2),
          borderColor: ColorConstants().red1MBKE,
          borderWidth: 2,
          xValueMapper: (SplineAreaData sales, _) => sales.year as DateTime,
          yValueMapper: (SplineAreaData sales, _) => sales.y1),
      SplineAreaSeries<SplineAreaData, DateTime>(
          dataSource: chartData2,
          color: ColorConstants().green1MBKE.withOpacity(0.2),
          borderColor: ColorConstants().green1MBKE,
          borderWidth: 2,
          xValueMapper: (SplineAreaData sales, _) => sales.year as DateTime,
          yValueMapper: (SplineAreaData sales, _) => sales.y1),
    ];
  }
}

class SplineAreaData {
  DateTime? year;
  double? y1;
  SplineAreaData({this.year, this.y1});
}
