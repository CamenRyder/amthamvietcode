// import 'dart:math';

// import 'package:charts_flutter/flutter.dart' as charts; 
// import 'package:flutter/material.dart';
// import 'package:msvn/main.dart'; 
// import 'package:syncfusion_flutter_charts/charts.dart';

// class SegmentsLineChart extends StatefulWidget {List<_SplineAreaData>? chartData;
//   final List<charts.Series> seriesList;
//   final bool animate;

//   SegmentsLineChart(this.seriesList, {this.animate = true});

//   @override
//   State<SegmentsLineChart> createState() => _SegmentsLineChartState();
// }

// class _SegmentsLineChartState extends State<SegmentsLineChart> {
//   TooltipBehavior? _tooltipBehavior;

//   List<_SplineAreaData>? chartData;
//   List<_SplineAreaData> chartData1 = [];
//   List<_SplineAreaData> chartData2 = [];

//   @override
//   void initState() {
//     chartData = <_SplineAreaData>[
//       _SplineAreaData(
//         year: 2010,
//         y1: Random().nextDouble() * 200 - Random().nextDouble() * 200,
//       ),
//       _SplineAreaData(
//           year: 2011,
//           y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
//       _SplineAreaData(
//           year: 2012,
//           y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
//       _SplineAreaData(
//           year: 2013,
//           y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
//       _SplineAreaData(
//           year: 2014,
//           y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
//       _SplineAreaData(
//           year: 2015,
//           y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
//       _SplineAreaData(
//           year: 2016,
//           y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
//       _SplineAreaData(
//           year: 2017,
//           y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
//       _SplineAreaData(
//           year: 2018,
//           y1: Random().nextDouble() * 200 - Random().nextDouble() * 200),
//     ];
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return _buildEmptyPointAreaChart();
//   }

//   /// Returns the the Cartesian area chart with emptypoints.
//   SfCartesianChart _buildEmptyPointAreaChart() {
//     return SfCartesianChart(
//       plotAreaBorderWidth: 0,
//       title: ChartTitle(text: 'Inflation rate of US'),
//       primaryXAxis: NumericAxis(
//           interval: 1,
//           crossesAt: -200,
//           labelRotation: -90,
//           placeLabelsNearAxisLine: false,
//           majorGridLines: const MajorGridLines(width: 0),
//           axisLine: const AxisLine(width: 0),
//           majorTickLines: const MajorTickLines(size: 0)),
//       primaryYAxis: NumericAxis(
//           minimum: -200,
//           majorGridLines: MajorGridLines(
//               width: 1,
//               color: ColorConstants.grey1MBKED,
//               dashArray: <double>[5, 5]),
//           labelFormat: '{value}%',
//           axisLine: const AxisLine(width: 0),
//           majorTickLines: const MajorTickLines(size: 0)),
//       // primaryYAxis: NumericAxis(
//       //     title: AxisTitle(text: 'Rates'),
//       //     numberFormat: NumberFormat.compact(),
//       //     axisLine: const AxisLine(width: 0),
//       //     majorTickLines: const MajorTickLines(size: 0)),
//       series: _getEmptyPointAreaSeries(),
//       tooltipBehavior: _tooltipBehavior,
//     );
//   }

//   /// Returns the list of chart series
//   /// which need to render on the emptypoints area chart.
//   List<SplineAreaSeries<_SplineAreaData, num>> _getEmptyPointAreaSeries() {
//     for (int i = 0; i < chartData!.length; i++) {
//       if (chartData![i].y1! >= 0) {
//         if (i != 0) {
//           chartData2.add(chartData![i - 1]);
//           chartData2.add(chartData![i]);
//           chartData1.add(_SplineAreaData(year: chartData![i].year));
//         } else {
//           chartData2.add(chartData![i]);
//           chartData1.add(_SplineAreaData(year: chartData![i].year));
//         }
//       } else {
//         if (i != 0) {
//           chartData1.add(chartData![i - 1]);
//           chartData1.add(chartData![i]);
//           chartData2.add(_SplineAreaData(year: chartData![i].year));
//         } else {
//           chartData1.add(chartData![i]);
//           chartData2.add(_SplineAreaData(year: chartData![i].year));
//         }
//       }
//     }
//     return <SplineAreaSeries<_SplineAreaData, num>>[
//       SplineAreaSeries<_SplineAreaData, num>(
//           dataSource: chartData1,
//           color: ColorConstants().red1MBKE.withOpacity(0.2),
//           borderColor: ColorConstants().red1MBKE,
//           borderWidth: 2,
//           xValueMapper: (_SplineAreaData sales, _) => sales.year as num,
//           yValueMapper: (_SplineAreaData sales, _) => sales.y1),
//       SplineAreaSeries<_SplineAreaData, num>(
//           dataSource: chartData2,
//           color: ColorConstants().green1MBKE.withOpacity(0.2),
//           borderColor: ColorConstants().green1MBKE,
//           borderWidth: 2,
//           xValueMapper: (_SplineAreaData sales, _) => sales.year as num,
//           yValueMapper: (_SplineAreaData sales, _) => sales.y1),
//     ];
//   }
// }

// class _SplineAreaData {
//   double? year;
//   double? y1;
//   _SplineAreaData({this.year, this.y1});
// }
