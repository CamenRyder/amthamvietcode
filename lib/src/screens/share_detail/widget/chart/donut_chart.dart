import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:msvn/main.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DonutChartNote extends StatefulWidget {
  bool isChart2;
  List<ChartSampleData>? dataSource;
  DonutChartNote({super.key, required this.dataSource, required this.isChart2});

  @override
  State<DonutChartNote> createState() => _DonutChartNoteState();
}

class _DonutChartNoteState extends State<DonutChartNote> {
  bool _shouldAlwaysShowScrollbar = false;
  late String _selectedMode;
  List<String>? _modeList;
  late LegendItemOverflowMode _overflowMode;
  late String _selectedPosition;
  List<String>? _positionList;
  late LegendPosition _position;

  @override
  void initState() {
    _selectedMode = 'wrap';
    _modeList = <String>['wrap', 'none', 'scroll'].toList();
    _position = LegendPosition.auto;
    _selectedPosition = 'auto';
    _positionList = <String>['auto', 'bottom', 'left', 'right', 'top'].toList();
    _overflowMode = LegendItemOverflowMode.wrap;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return _buildLegendDefaultChart();
  }

  ///Get the default circular series with legend
  SfCircularChart _buildLegendDefaultChart() {
    return SfCircularChart(
      legend: Legend(
              textStyle: GlobalStyles.boldStyle.copyWith(fontSize: miniSize),
              position: LegendPosition.right,
              isVisible: true,
              overflowMode: LegendItemOverflowMode.wrap,
            ),
      series: _getLegendDefaultSeries(),
      tooltipBehavior: TooltipBehavior(enable: true),
    );
  }

  ///Get the default circular series
  List<DoughnutSeries<ChartSampleData, String>> _getLegendDefaultSeries() {
    return <DoughnutSeries<ChartSampleData, String>>[
      DoughnutSeries<ChartSampleData, String>(
          dataSource: widget.dataSource,
          xValueMapper: (ChartSampleData data, _) => data.x as String,
          yValueMapper: (ChartSampleData data, _) => data.yIndex,
          pointColorMapper: (ChartSampleData data, _) => data.pointColor,
          dataLabelMapper: (ChartSampleData data, _) =>
              data.yIndex!.convertDoubleNumber() + "%",
          explodeAll: widget.isChart2,
          // explode: widget.isChart2,
          radius: "70%",
          dataLabelSettings: const DataLabelSettings(
              margin: EdgeInsets.all(0),
              isVisible: true,
              labelPosition: ChartDataLabelPosition.outside)),
    ];
  }

  ///Change the legend position

  ///Change the legend overflow mode
}
