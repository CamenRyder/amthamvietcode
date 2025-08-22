import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../main.dart';

class ChartCandle extends StatefulWidget {
  List<ChartSampleData> dataChart;
  ChartCandle({super.key, required this.dataChart});

  @override
  State<ChartCandle> createState() => _ChartCandleState();
}

class _ChartCandleState extends State<ChartCandle> {
  @override
  late bool _enableSolidCandle;
  late bool _toggleVisibility;
  TrackballBehavior? _trackballBehavior;
  @override
  @override
  Widget build(BuildContext context) {
    return _buildCandle();
  }

  ///Get the cartesian chart with candle series
  SfCartesianChart _buildCandle() {
    return SfCartesianChart(
      zoomPanBehavior: ZoomPanBehavior(

          /// To enable the pinch zooming as true.
          enablePinching: true,
          zoomMode: ZoomMode.xy,
          enablePanning: true,
          enableMouseWheelZooming: true),
      plotAreaBorderWidth: 0,
      primaryXAxis:
          DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
      primaryYAxis: NumericAxis(axisLine: const AxisLine(width: 0)),
      series: _getCandleSeries(),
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
                      '${DateFormat('dd/MM/yyyy').format(widget.dataChart[pointIndex].x)}',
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
                          widget.dataChart[pointIndex].close.toString(),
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
                          nf.format((widget.dataChart[pointIndex].yVol)),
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
      axes: [
        NumericAxis(
            name: "yAxis2",
            isVisible: false,
            opposedPosition: false,
            majorGridLines: const MajorGridLines(width: 0),
            axisLine: const AxisLine(width: 0)),
      ],
      trackballBehavior: _trackballBehavior,
    );
  }

  /// It returns the candle series to the chart.
  List<CartesianSeries> _getCandleSeries() {
    return [
      CandleSeries<ChartSampleData, DateTime>(
          enableSolidCandles: _enableSolidCandle,
          dataSource: widget.dataChart,
          // name: 'AAPL',
          showIndicationForSameValues: true,
          xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,

          /// High, low, open and close values used to render the candle series.
          lowValueMapper: (ChartSampleData sales, _) => sales.low,
          highValueMapper: (ChartSampleData sales, _) => sales.high,
          openValueMapper: (ChartSampleData sales, _) => sales.open,
          closeValueMapper: (ChartSampleData sales, _) => sales.close),
      ColumnSeries<ChartSampleData, DateTime>(
          color: Color(0xFF353E48),
          dataSource: widget.dataChart,
          yAxisName: 'yAxis2',
          xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,
          yValueMapper: (ChartSampleData sales, _) => sales.yVol,
          name: 'Volumn'),
    ];
  }

  @override
  void initState() {
    _enableSolidCandle = true;
    _toggleVisibility = true;
    _trackballBehavior = TrackballBehavior(
        enable: true, activationMode: ActivationMode.singleTap);
    super.initState();
  }
}
