import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class LineColumnChart extends StatefulWidget {
  List<ChartSampleData> chartData;
  LineColumnChart({super.key, required this.chartData});

  @override
  State<LineColumnChart> createState() => _LineColumnChartState();
}

class _LineColumnChartState extends State<LineColumnChart> {
  @override
  void initState() {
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
      legend: Legend(isVisible: true, position: LegendPosition.top),

      /// API for multiple axis. It can returns the various axis to the chart.
      axes: <ChartAxis>[
        NumericAxis(
          opposedPosition: true,
          name: 'yAxis1',
          majorGridLines: const MajorGridLines(width: 0),
          // labelFormat: '{value}°F',
          isVisible: false,
        )
      ],
      primaryXAxis: CategoryAxis(
          majorGridLines: const MajorGridLines(
            width: 0,
          ),
          labelStyle: GlobalStyles.normalStyle.copyWith(
              fontSize: miniSize,
              fontWeight: FontWeight.w400,
              color: Colors.white)),
      primaryYAxis: NumericAxis(
        majorGridLines: const MajorGridLines(width: 0),
        opposedPosition: false,
        isVisible: false,

        // labelStyle: GlobalStyles.normalStyle
        //     .copyWith(fontSize: smallSize, color: ColorConstants().blue3MBKE),
        labelFormat: '{value}%',
      ),
      series: _getMultipleAxisLineSeries(),
    );
  }

  /// Returns the list of chart series which need to
  /// render on the multiple axes chart.
  List<CartesianSeries> _getMultipleAxisLineSeries() {
    return [
      ColumnSeries<ChartSampleData, String>(
          dataSource: widget.chartData,
          color: Colors.yellow[600],
          dataLabelSettings: DataLabelSettings(
            isVisible: true,
            textStyle: GlobalStyles.normalStyle
                .copyWith(fontSize: miniSize, color: Colors.yellow[600]),
            offset: Offset(-2, -5),
          ),
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.yIndex,
          name: 'ROE'),
      LineSeries<ChartSampleData, String>(
          dataSource: widget.chartData!,
          color: ColorConstants().grey6MBKE,
          width: 1,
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

  @override
  void dispose() {
    widget.chartData.clear();
    super.dispose();
  }
}
