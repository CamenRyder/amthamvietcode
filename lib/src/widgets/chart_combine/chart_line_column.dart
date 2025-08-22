/// Package import
import 'package:flutter/material.dart';

/// Chart import
import 'package:syncfusion_flutter_charts/charts.dart';

/// Local imports
import '../../../../model/sample_view.dart';
import '../../../main.dart';

class ChartCombineLineColumn extends StatefulWidget {
  List<ChartSampleData>? chartData;
  ChartCombineLineColumn({super.key, required this.chartData});

  @override
  State<ChartCombineLineColumn> createState() => _ChartCombineLineColumnState();
}

class _ChartCombineLineColumnState extends State<ChartCombineLineColumn> {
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

      /// API for multiple axis. It can returns the various axis to the chart.
      axes: <ChartAxis>[
        NumericAxis(
          isVisible: true,
          opposedPosition: false,
          name: 'yAxis1',
          majorGridLines: const MajorGridLines(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          axisLine: const AxisLine(width: 0),
        )
      ],
      primaryXAxis: DateTimeAxis(
          majorTickLines: const MajorTickLines(size: 0),
          axisLine: const AxisLine(width: 0),
          majorGridLines: const MajorGridLines(width: 0)),
      primaryYAxis: NumericAxis(
        majorTickLines: const MajorTickLines(size: 0),
        isVisible: false,
        name: 'yAxis2',
        axisLine: const AxisLine(width: 0),
        majorGridLines: const MajorGridLines(width: 0),
        opposedPosition: false,
      ),

      series: _getMultipleAxisLineSeries(),
      tooltipBehavior: TooltipBehavior(
          enable: true,
          shared: true,
          builder: (dynamic data, dynamic point, dynamic series, int pointIndex,
              int seriesIndex) {
            return SizedBox(
              width: 150,
              height: 70,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    child: Text(
                      '${DateFormat('dd/MM/yyyy').format(widget.chartData![pointIndex].x)}',
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().black1MBKE,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                  Container(
                    height: 1,
                    color: ColorConstants().black1MBKE,
                    width: double.infinity,
                    margin: EdgeInsets.fromLTRB(5, 0, 5, 5),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0, bottom: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: ColorConstants().yellow2MBKE),
                        ),
                        Text(
                          LocaleKeys.val.tr() + ": ",
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().black1MBKE,
                              fontWeight: FontWeight.w500),
                        ),
                        Text(
                          widget.chartData![pointIndex].close.toString(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().black1MBKE,
                              fontWeight: FontWeight.w300),
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: ColorConstants().grey6MBKE),
                        ),
                        Text(
                          LocaleKeys.vol.tr() + ": ",
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().black1MBKE,
                              fontWeight: FontWeight.w500),
                        ),
                        Text(
                          nf.format((widget.chartData![pointIndex].yVol)),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().black1MBKE,
                              fontWeight: FontWeight.w300),
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          }),
    );
  }

  /// Returns the list of chart series which need to
  /// render on the multiple axes chart.
  List<CartesianSeries> _getMultipleAxisLineSeries() {
    return [
      ColumnSeries<ChartSampleData, DateTime>(
          dataSource: widget.chartData!,
          yAxisName: 'yAxis2',
          color: ColorConstants().grey8MBKE,
          xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,
          yValueMapper: (ChartSampleData sales, _) => sales.yVol,
          name: LocaleKeys.vol.tr()),
      LineSeries<ChartSampleData, DateTime>(
          dataSource: widget.chartData!,
          color: ColorConstants.yellow2MBKED,
          yAxisName: 'yAxis1',
          xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,
          yValueMapper: (ChartSampleData sales, _) => sales.close,
          name: LocaleKeys.val.tr())
    ];
  }

  @override
  void dispose() {
    super.dispose();
  }
}
