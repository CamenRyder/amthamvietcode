import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartColumnHiloOpenClose extends StatefulWidget {
  List<ChartSampleData> dataChart;
  ChartColumnHiloOpenClose({super.key, required this.dataChart});

  @override
  State<ChartColumnHiloOpenClose> createState() =>
      _ChartColumnHiloOpenCloseState();
}

class _ChartColumnHiloOpenCloseState extends State<ChartColumnHiloOpenClose> {
  @override
  late double _period;
  TrackballBehavior? _trackballBehavior;
  TooltipBehavior? _tooltipBehavior;

  @override
  void initState() {
    super.initState();
    _period = 14;
    _trackballBehavior = TrackballBehavior(
      enable: true,
      activationMode: ActivationMode.singleTap,
      tooltipDisplayMode: TrackballDisplayMode.groupAllPoints,
    );
    _tooltipBehavior = TooltipBehavior(enable: false);
  }

  @override
  Widget build(BuildContext context) {
    return _buildDefaulEMAIndicator();
  }

  @override
  // Widget buildSettings(BuildContext context) {
  //   return Row(
  //     children: <Widget>[
  //       Text(
  //         'Period',
  //         style: TextStyle(),
  //       ),
  //         Container(
  //         padding: const EdgeInsets.fromLTRB(50, 0, 0, 0),
  //         child: CustomDirectionalButtons(
  //           maxValue: 50,
  //           initialValue: _period,
  //           onChanged: (double val) => setState(() {
  //             _period = val;
  //           }),
  //           loop: true,
  //           iconColor: model.textColor,
  //           style: TextStyle(fontSize: 16.0, color: model.textColor),
  //         ),
  //       )
  //     ],
  //   );
  // }

  /// Returns the the OHLC chart with Exponential moving average indicator.
  SfCartesianChart _buildDefaulEMAIndicator() {
    return SfCartesianChart(
      zoomPanBehavior: ZoomPanBehavior(

          /// To enable the pinch zooming as true.
          enablePinching: true,
          zoomMode: ZoomMode.xy,
          enablePanning: true,
          enableMouseWheelZooming: true),
      legend: Legend(isVisible: false),
      plotAreaBorderWidth: 0,
      primaryXAxis: DateTimeAxis(
        majorGridLines: const MajorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
          multiLevelLabelFormatter: (multiLevelLabelRenderDetails) {
            print("multiLevelLabelRenderDetails: " +
                multiLevelLabelRenderDetails.text);
            return ChartAxisLabel(
                multiLevelLabelRenderDetails.text, TextStyle());
          },
          axisLine: const AxisLine(width: 0)),
      trackballBehavior: _trackballBehavior,
      tooltipBehavior: TooltipBehavior(
        enable: true,
        shared: false,
        canShowMarker: false,
        shouldAlwaysShow: false,
        builder: (dynamic data, dynamic point, dynamic series, int pointIndex,
            int seriesIndex) {
          print("builder: ");
          return SizedBox(
            width: 120,
            height: 130,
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
                            color: ColorConstants.yellow2MBKED),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Text(
                        LocaleKeys.val.tr() + ": ",
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().black1MBKE,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                Padding(
                    padding: EdgeInsets.only(left: 25, right: 5),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "High",
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().black1MBKE,
                                  fontWeight: FontWeight.w300),
                            ),
                            Text(
                              widget.dataChart[pointIndex].high.toString(),
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().black1MBKE,
                                  fontWeight: FontWeight.w300),
                            )
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Low",
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().black1MBKE,
                                  fontWeight: FontWeight.w300),
                            ),
                            Text(
                              widget.dataChart[pointIndex].low.toString(),
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().black1MBKE,
                                  fontWeight: FontWeight.w300),
                            )
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Open",
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().black1MBKE,
                                  fontWeight: FontWeight.w300),
                            ),
                            Text(
                              widget.dataChart[pointIndex].open.toString(),
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().black1MBKE,
                                  fontWeight: FontWeight.w300),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Close",
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().black1MBKE,
                                  fontWeight: FontWeight.w300),
                            ),
                            Text(
                              widget.dataChart[pointIndex].close.toString(),
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().black1MBKE,
                                  fontWeight: FontWeight.w300),
                            )
                          ],
                        )
                      ],
                    )),
                Spacer(),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 10.0, right: 5, bottom: 10),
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
                      SizedBox(
                        width: 5,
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
        },
      ),
      onTooltipRender: (tooltipArgs) {
        print("onTooltipRender: " + tooltipArgs.dataPoints.toString());
      },
  
      axes: [
        NumericAxis(
            name: "vol", axisLine: const AxisLine(width: 0), isVisible: false),
      ],
      /*indicators: <TechnicalIndicators<ChartSampleData, DateTime>>[
        /// EMA indicator mentioned here.
        EmaIndicator<ChartSampleData, DateTime>(
            seriesName: LocaleKeys.price.tr(), period: 0),
      ],*/
      // title: ChartTitle(text: 'AAPL - 2016'),
      series: <CartesianSeries>[
        HiloOpenCloseSeries<ChartSampleData, DateTime>(
            emptyPointSettings: EmptyPointSettings(mode: EmptyPointMode.zero),
            dataSource: widget.dataChart,
            opacity: 0.7,
            xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,
            lowValueMapper: (ChartSampleData sales, _) => sales.low,
            highValueMapper: (ChartSampleData sales, _) => sales.high,
            openValueMapper: (ChartSampleData sales, _) => sales.open,
            closeValueMapper: (ChartSampleData sales, _) => sales.close,
            name: LocaleKeys.val.tr()),
        ColumnSeries<ChartSampleData, DateTime>(
            color: ColorConstants().grey8MBKE,
            yAxisName: "vol",
            dataSource: widget.dataChart,
            xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,
            yValueMapper: (ChartSampleData sales, _) => sales.yVol,
            name: LocaleKeys.vol.tr()),
      ],
    );
  }
}
