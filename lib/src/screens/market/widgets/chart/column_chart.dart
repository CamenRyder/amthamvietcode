import 'package:flutter/material.dart';
import 'package:msvn/src/screens/market/model/advances_model.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:msvn/main.dart';

/// Local imports
import '../../../../../model/sample_view.dart';

class ColumnAxisCrossingBaseValue extends StatefulWidget {
  List<AdvancesModel> listAdvances;
  ColumnAxisCrossingBaseValue({super.key, required this.listAdvances});

  @override
  State<ColumnAxisCrossingBaseValue> createState() =>
      _ColumnAxisCrossingBaseValueState();
}

class _ColumnAxisCrossingBaseValueState
    extends State<ColumnAxisCrossingBaseValue> {
  List<String>? _axis;
  //ignore: unused_field
  String? _selectedAxisType;
  double? _crossAt;
  TooltipBehavior? _tooltipBehavior;

  @override
  void initState() {
    // _selectedAxisType = '-2 (modified)';
    // _selectedAxis = '-2 (modified)';
    // _crossAt = -2;
    // _axis = <String>['-2 (modified)', '0 (default)'].toList();
    // _tooltipBehavior =
    //     TooltipBehavior(enable: true, header: '', canShowMarker: false);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return _buildAxisCrossingBaseValueSample();
  }

  /// Returns the spline chart with axis crossing at provided axis value.
  SfCartesianChart _buildAxisCrossingBaseValueSample() {
    return SfCartesianChart(
      plotAreaBorderWidth: 0,
      primaryXAxis: CategoryAxis(
          majorGridLines: const MajorGridLines(width: 0),
          labelIntersectAction: AxisLabelIntersectAction.wrap,
          crossesAt: _crossAt,
          labelStyle: GlobalStyles.boldStyle
              .copyWith(color: ColorConstants.grey1MBKED, fontSize: 8),
          placeLabelsNearAxisLine: false,
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0),),
      primaryYAxis: NumericAxis(
        maximum: 125,
        isVisible: false,
        axisLine: const AxisLine(width: 0),
      ),
      series: _getSeries(),
      tooltipBehavior: _tooltipBehavior,
    );
  }

  /// Returns the list of chart series which need to render on
  /// the bar or column chart with axis crossing.

  List<CartesianSeries> _getSeries() {
    return [
      ColumnSeries<ChartSampleData, String>(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(3), topRight: Radius.circular(3)),
          dataSource: <ChartSampleData>[
            ChartSampleData(
                x: '<=-7%',
                yValue: widget.listAdvances[0].volum,
                pointColor: ColorConstants.red1MBKED),
            ChartSampleData(
                x: '-7~-5%',
                yValue: widget.listAdvances[1].volum,
                pointColor: ColorConstants.red1MBKED),
            ChartSampleData(
                x: '-5~-3%',
                yValue: widget.listAdvances[2].volum,
                pointColor: ColorConstants.red1MBKED),
            ChartSampleData(
                x: '-3~-1%',
                yValue: widget.listAdvances[3].volum,
                pointColor: ColorConstants.red1MBKED),
            ChartSampleData(
                x: '-1~0%',
                yValue: widget.listAdvances[4].volum,
                pointColor: ColorConstants.red1MBKED),
            ChartSampleData(
                x: '0%',
                yValue: widget.listAdvances[5].volum,
                pointColor: ColorConstants.yellow2MBKED),
            ChartSampleData(
                x: '1~3%',
                yValue: widget.listAdvances[6].volum,
                pointColor: ColorConstants.green1MBKED),
            ChartSampleData(
                x: '3~5%',
                yValue: widget.listAdvances[7].volum,
                pointColor: ColorConstants.green1MBKED),
            ChartSampleData(
                x: '0~1%',
                yValue: widget.listAdvances[8].volum,
                pointColor: ColorConstants.green1MBKED),
            ChartSampleData(
                x: '5~7%',
                yValue: widget.listAdvances[9].volum,
                pointColor: ColorConstants.green1MBKED),
            ChartSampleData(
                x: '>=7%',
                yValue: widget.listAdvances[10].volum,
                pointColor: ColorConstants.green1MBKED),
          ],
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.yValue,
          pointColorMapper: (ChartSampleData sales, _) {
            return sales.pointColor;
          },
          dataLabelSettings: DataLabelSettings(
              // textStyle: GlobalStyles.boldStyle.copyWith(color: _color),
              isVisible: true,
              labelAlignment: ChartDataLabelAlignment.outer)),
    ];
  }

  /// Method for updating the axis type on change.
  @override
  void dispose() {
    // _axis!.clear();
    super.dispose();
  }
}
