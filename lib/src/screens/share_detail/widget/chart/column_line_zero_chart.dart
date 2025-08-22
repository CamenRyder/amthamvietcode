import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ColumnLineZeroChart extends StatefulWidget {
  List<ChartSampleData> chartSampleData;
  ColumnLineZeroChart({super.key, required this.chartSampleData});

  @override
  State<ColumnLineZeroChart> createState() => _ColumnLineZeroChartState();
}

class _ColumnLineZeroChartState extends State<ColumnLineZeroChart>
    with SingleTickerProviderStateMixin {
  List<num>? _axis;
  //ignore: unused_field
  num? _selectedAxisType;
  num? _selectedAxis;
  double? _crossAt;
  TooltipBehavior? _tooltipBehavior;

  @override
  void initState() {
    _crossAt = 0;
    _tooltipBehavior =
        TooltipBehavior(enable: true, header: '', canShowMarker: false);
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
      legend: Legend(isVisible: true, position: LegendPosition.top),
      primaryXAxis: CategoryAxis(
          majorGridLines: const MajorGridLines(
            width: 0,
          ),
          labelStyle: GlobalStyles.normalStyle.copyWith(
              fontSize: miniSize,
              fontWeight: FontWeight.w400,
              color: Colors.white),
          labelIntersectAction: AxisLabelIntersectAction.wrap,
          crossesAt: _crossAt,
          placeLabelsNearAxisLine: false),
      primaryYAxis: NumericAxis(
          isVisible: false,
          axisLine: const AxisLine(width: 0),
          minimum: -2,
          maximum: 2,
          majorTickLines: const MajorTickLines(size: 0)),
      axes: <ChartAxis>[
        NumericAxis(
          opposedPosition: true,
          name: 'yAxis1',
          majorGridLines: const MajorGridLines(width: 0),
          // labelFormat: '{value}°F',
          isVisible: false,
        )
      ],
      series: _getSeries(),
      tooltipBehavior: _tooltipBehavior,
    );
  }

  /// Returns the list of chart series which need to render on
  /// the bar or column chart with axis crossing.
  List<CartesianSeries> _getSeries() {
    return [
      ColumnSeries<ChartSampleData, String>(
        dataSource: widget.chartSampleData,
        dataLabelSettings: DataLabelSettings(
          alignment: ChartAlignment.far,
          labelAlignment: ChartDataLabelAlignment.outer,
          textStyle: GlobalStyles.normalStyle.copyWith(
            fontSize: miniSize,
            color: Colors.yellow[600],
          ),
          isVisible: true,
          // offset: Offset(2, -5),
        ),
        name: LocaleKeys.business.tr(), color: Colors.yellow[600],
        xValueMapper: (ChartSampleData sales, _) => sales.x as String,
        yValueMapper: (ChartSampleData sales, _) => sales.yIndex,
        // pointColorMapper: (ChartSampleData sales, _) => sales.pointColor,
      ),
      LineSeries<ChartSampleData, String>(
          dataSource: widget.chartSampleData,
          color: ColorConstants().grey6MBKE,
          width: 0.8,
          markerSettings: MarkerSettings(
              color: ColorConstants().grey6MBKE,
              isVisible: true,
              shape: DataMarkerType.circle,
              borderWidth: 0.5),
          yAxisName: 'yAxis1',
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.yValue,
          name: 'YOY(%)')
    ];
  }

  /// Method for updating the axis type on change.

  @override
  void dispose() {
    super.dispose();
  }
}
