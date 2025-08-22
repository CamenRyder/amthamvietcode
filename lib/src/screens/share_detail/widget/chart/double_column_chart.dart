import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DoubleColumnChart extends StatefulWidget {
  List<ChartSampleData>? chartData;
  DoubleColumnChart({super.key, required this.chartData});

  @override
  State<DoubleColumnChart> createState() => _DoubleColumnChartState();
}

class _DoubleColumnChartState extends State<DoubleColumnChart> {
  TooltipBehavior? _tooltipBehavior;
  @override
  void initState() {
    _tooltipBehavior = TooltipBehavior(
        enable: true, format: 'Score: point.y', canShowMarker: false);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return _buildChart();
  }

  /// Returns the Cartesian chart with default numeric x and y axis.
  SfCartesianChart _buildChart() {
    return SfCartesianChart(
      plotAreaBorderWidth: 0,
      legend: Legend(isVisible: true, position: LegendPosition.top),

      /// X axis as numeric axis placed here.
      primaryXAxis: CategoryAxis(
        majorGridLines: const MajorGridLines(width: 0),
        majorTickLines: const MajorTickLines(size: 0),
      ),
      primaryYAxis: NumericAxis(
          isVisible: false,
          labelFormat: '{value}B',
          title: AxisTitle(text: 'Score'),
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0)),
      series: getDefaultNumericSeries(),
      tooltipBehavior: _tooltipBehavior,
    );
  }

  /// Returns the list of Chart series
  /// which need to render on the default numeric axis.
  List<ColumnSeries<ChartSampleData, String>> getDefaultNumericSeries() {
    return <ColumnSeries<ChartSampleData, String>>[
      ///first series named "Australia".
      ColumnSeries<ChartSampleData, String>(
          dataSource: widget.chartData!,
          color: Colors.yellow[600],
          name: LocaleKeys.total_assets.tr(),
          spacing: 0.1,
          dataLabelSettings: DataLabelSettings(
            labelAlignment: ChartDataLabelAlignment.outer,
            isVisible: true,
            textStyle: GlobalStyles.normalStyle
                .copyWith(fontSize: miniSize, color: Colors.yellow[600]),
            offset: Offset(-5, -5),
          ),
          xValueMapper: (ChartSampleData sales, _) => sales.xValue.toString(),
          yValueMapper: (ChartSampleData sales, _) => sales.yIndex),

      ///second series named "India".
      ColumnSeries<ChartSampleData, String>(
          dataSource: widget.chartData!,
          spacing: 0.1,
          dataLabelSettings: DataLabelSettings(
            textStyle: GlobalStyles.normalStyle.copyWith(
                fontSize: miniSize, color: ColorConstants().grey6MBKE),
            isVisible: true,
            offset: Offset(2, -5),
          ),
          color: ColorConstants().grey6MBKE,
          xValueMapper: (ChartSampleData sales, _) => sales.xValue.toString(),
          yValueMapper: (ChartSampleData sales, _) => sales.yValue,
          name: LocaleKeys.liabilities_must_pay.tr()),
    ];
  }

  @override
  void dispose() {
    widget.chartData!.clear();
    super.dispose();
  }
}
