/// Package imports
import 'dart:math';
import 'package:msvn/main.dart';
import 'package:flutter/material.dart';

/// Chart import
import 'package:syncfusion_flutter_charts/charts.dart';

/// Local imports
import '../../../../model/sample_view.dart';

class ChartCombie extends StatefulWidget {
  const ChartCombie({super.key});

  @override
  State<ChartCombie> createState() => _ChartCombieState();
}

class _ChartCombieState extends State<ChartCombie> {
  List<ChartSampleData>? chartData;
  var rng = Random();
  @override
  void initState() {
    chartData = <ChartSampleData>[
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 22),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 22,
          yIndex: 7),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 21),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 24,
          yIndex: 7.3),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 20),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 26,
          yIndex: 7.4),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 19),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 27,
          yIndex: 7.6),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 18),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 28,
          yIndex: 7.9),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 17),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 29,
          yIndex: 8.1),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 16),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 32,
          yIndex: 8.4),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 15),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 35,
          yIndex: 8.6),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 14),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 38,
          yIndex: 8.7),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 13),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 41,
          yIndex: 8.8),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 12),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 44,
          yIndex: 9.2),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 11),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 45,
          yIndex: 9.4),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 10),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 46,
          yIndex: 9.5),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 9),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 47,
          yIndex: 9.8),
      ChartSampleData(
        x: DateTime(
            DateTime.now().year, DateTime.now().month, DateTime.now().day - 8),
        yValue: double.parse((rng.nextInt(6) + 5).toString()),
        yVol: 22,
        yIndex: 5,
      ),
      ChartSampleData(
        x: DateTime(
            DateTime.now().year, DateTime.now().month, DateTime.now().day - 7),
        yValue: double.parse((rng.nextInt(6) + 5).toString()),
        yVol: 10,
        yIndex: 3,
      ),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 6),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 12,
          yIndex: 5),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 5),
          yValue: 6,
          yVol: 12,
          yIndex: 5),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 4),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 14,
          yIndex: 6),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 3),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 16,
          yIndex: 6.2),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 2),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 18,
          yIndex: 6.5),
      ChartSampleData(
          x: DateTime(DateTime.now().year, DateTime.now().month,
              DateTime.now().day - 1),
          yValue: double.parse((rng.nextInt(6) + 5).toString()),
          yVol: 20,
          yIndex: 6.8),

      // ChartSampleData(
      //     x: DateTime(2019, 5, 23),
      //     yValue: double.parse((rng.nextInt(6)+5).toString()),
      //     yVol: double.parse((rng.nextInt(6)+5 + 50).toString()),
      //     yIndex: double.parse((rng.nextInt(6)+5 + 50).toString())),
      // ChartSampleData(
      //     x: DateTime(2019, 5, 24),
      //     yValue: double.parse((rng.nextInt(6)+5).toString()),
      //     yVol: double.parse((rng.nextInt(6)+5 + 50).toString()),
      //     yIndex: double.parse((rng.nextInt(6)+5 + 50).toString())),
      // ChartSampleData(
      //     x: DateTime(2019, 5, 25),
      //     yValue: double.parse((rng.nextInt(6)+5).toString()),
      //     yVol: double.parse((rng.nextInt(6)+5 + 50).toString()),
      //     yIndex: double.parse((rng.nextInt(6)+5 + 50).toString())),
      // ChartSampleData(
      //     x: DateTime(2019, 5, 26),
      //     yValue: double.parse((rng.nextInt(6)+5).toString()),
      //     yVol: double.parse((rng.nextInt(6)+5 + 50).toString()),
      //     yIndex: double.parse((rng.nextInt(6)+5 + 50).toString())),
      // ChartSampleData(
      //     x: DateTime(2019, 5, 27),
      //     yValue: double.parse((rng.nextInt(6)+5).toString()),
      //     yVol: double.parse((rng.nextInt(6)+5 + 50).toString()),
      //     yIndex: double.parse((rng.nextInt(6)+5 + 50).toString())),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return _buildMultipleAxisLineChart();
  }

  /// Returns the chart with multiple axes.
  SfCartesianChart _buildMultipleAxisLineChart() {
    return SfCartesianChart(
      plotAreaBorderWidth: 0,
      legend: Legend(
          isVisible: true,
          alignment: ChartAlignment.near,
          position: LegendPosition.bottom),

      /// API for multiple axis. It can returns the various axis to the chart.
      axes: <ChartAxis>[
        NumericAxis(
          opposedPosition: true,
          name: 'yAxis1',
          majorGridLines: const MajorGridLines(width: 0),
          // labelFormat: '{value}°F',
          isVisible: false,
          // minimum: 40,
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          // maximum: 100,
        )
      ],
      primaryXAxis:
          DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
      primaryYAxis: NumericAxis(
        axisLine: const AxisLine(width: 0),
        majorGridLines: const MajorGridLines(width: 0),
        majorTickLines: const MajorTickLines(size: 0),
        opposedPosition: false,
        // minimum: 0,
        maximum: 20,
        // // interval: 25,
        // labelFormat: '{value}%',
      ),
      series: _getMultipleAxisLineSeries(),
      tooltipBehavior: TooltipBehavior(enable: true),
    );
  }

  /// Returns the list of chart series which need to
  /// render on the multiple axes chart.
  List<CartesianSeries> _getMultipleAxisLineSeries() {
    return [
      ColumnSeries<ChartSampleData, DateTime>(
          dataSource: chartData!,
          color: ColorConstants.grey6MBKED,
          xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,
          yValueMapper: (ChartSampleData sales, _) => sales.yValue,
          name: 'Giá trị'),
      SplineSeries<ChartSampleData, DateTime>(
          dataSource: chartData!,
          color: ColorConstants.yellow2MBKED,
          xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,
          yValueMapper: (ChartSampleData sales, _) => sales.yIndex,
          dashArray: const <double>[10, 5],
          name: 'VNINDEX'),
      SplineSeries<ChartSampleData, DateTime>(
          dataSource: chartData!,
          color: ColorConstants.green1MBKED,
          yAxisName: 'yAxis1',
          xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,
          yValueMapper: (ChartSampleData sales, _) => sales.yVol,
          name: 'VOL')
    ];
  }

  @override
  void dispose() {
    chartData!.clear();
    super.dispose();
  }
}
