
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:shared/modules/stock_resolution/model/stock_resolution_model.dart';

/// Chart import
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartCombineStock extends StatefulWidget {
  List<StockResolutionItem> listResolution;
  num? priorIndex;
  ChartCombineStock({super.key, required this.listResolution, this.priorIndex});

  @override
  State<ChartCombineStock> createState() => _ChartCombineStockState();
}

class _ChartCombineStockState extends State<ChartCombineStock> {
  List<ChartSampleData>? chartData = [];
  List<ChartSampleData>? chartData1 = [];

  late DateTime dateTimeMin;
  late DateTime dateTimeMax;

  @override
  void initState() {
    print("chartData" + widget.listResolution.length.toString());
    if (widget.listResolution.length > 0) {
      dateTimeMin = DateTime(
          widget.listResolution[0].tradeDateTime!.year,
          widget.listResolution[0].tradeDateTime!.month,
          widget.listResolution[0].tradeDateTime!.day,
          9);
      dateTimeMax = DateTime(
          widget.listResolution[0].tradeDateTime!.year,
          widget.listResolution[0].tradeDateTime!.month,
          widget.listResolution[0].tradeDateTime!.day,
          15);
    } else {
      dateTimeMin = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day, 9);
      dateTimeMax = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day, 15);
    }

    get();

    // print("chartData" + chartData!.length.toString());
    setState(() {
      chartData;
    });
    super.initState();
  }

  get() {
    for (int i = 0; i < widget.listResolution.length; i++) {
      // print("yvol: " +
      //     widget.listResolution[i].vol.toString() +
      //     "  " +
      //     "yIndex: " +
      //     widget.listResolution[i].closePrice.toString());
      chartData!.add(ChartSampleData(
          x: widget.listResolution[i].tradeDateTime,
          yIndex: double.parse(
              double.parse(widget.listResolution[i].closePrice.toString())
                  .toStringAsFixed(1)),
          yVol: widget.listResolution[i].vol));
    }
    if (widget.listResolution.length > 0) {
      chartData1!.add(ChartSampleData(
        x: DateTime(
            widget.listResolution[0].tradeDateTime!.year,
            widget.listResolution[0].tradeDateTime!.month,
            widget.listResolution[0].tradeDateTime!.day,
            9),
        yIndex: widget.priorIndex != null
            ? double.parse((widget.priorIndex! / 1000).toString())
            : 0,
      ));
      chartData1!.add(ChartSampleData(
        x: DateTime(
            widget.listResolution[0].tradeDateTime!.year,
            widget.listResolution[0].tradeDateTime!.month,
            widget.listResolution[0].tradeDateTime!.day,
            15),
        yIndex: widget.priorIndex != null
            ? double.parse((widget.priorIndex! / 1000).toString())
            : 0,
      ));
    } else {
      chartData1!.add(ChartSampleData(
        x: DateTime(
            DateTime.now().year, DateTime.now().month, DateTime.now().day, 9),
        yIndex: widget.priorIndex != null
            ? double.parse((widget.priorIndex! / 1000).toString())
            : 0,
      ));
      chartData1!.add(ChartSampleData(
        x: DateTime(
            DateTime.now().year, DateTime.now().month, DateTime.now().day, 15),
        yIndex: widget.priorIndex != null
            ? double.parse((widget.priorIndex! / 1000).toString())
            : 0,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildMultipleAxisLineChart(),
        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 22),
                child: Text(
                  "9:00",
                  style: GlobalStyles.normalStyle.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 10),
                ),
              ),
              Text(
                "11:30",
                style: GlobalStyles.normalStyle.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                    fontSize: 10),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 22),
                child: Text(
                  "14:30",
                  style: GlobalStyles.normalStyle.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 10),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  /// Returns the chart with multiple axes.
  SfCartesianChart _buildMultipleAxisLineChart() {
    return SfCartesianChart(
        backgroundColor: Colors.transparent,
        plotAreaBorderWidth: 0,

        /// API for multiple axis. It can returns the various axis to the chart.
        axes: <ChartAxis>[
          NumericAxis(
            name: 'yAxis2',
            isVisible: false,
            opposedPosition: false,

            labelFormat: '',
            maximumLabelWidth: 0, axisLine: const AxisLine(width: 0),
            majorGridLines: const MajorGridLines(width: 0),
            majorTickLines: const MajorTickLines(size: 0),
            // minimum: minVol,
            // maximum: maxVol,
          ),
        ],
        primaryXAxis: DateTimeAxis(
          isVisible: false,
          intervalType: DateTimeIntervalType.minutes,
          interval: 150,
          dateFormat: DateFormat.Hm(),
          minimum: dateTimeMin,
          maximum: dateTimeMax,
          axisLine: const AxisLine(width: 0),
          majorGridLines: const MajorGridLines(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
        ),
        primaryYAxis: NumericAxis(
          name: 'yAxis1',
          opposedPosition: false,
          numberFormat:nf,
          axisLine: const AxisLine(width: 0),
          majorGridLines: const MajorGridLines(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          // minimum: minIndex,
          // maximum: maxIndex,
          // labelFormat: '{value}.00',
        ),
        series: _getMultipleAxisLineSeries(),
        tooltipBehavior: TooltipBehavior(enable: true, shared: true));
  }

  /// Returns the list of chart series which need to
  /// render on the multiple axes chart.
  List<CartesianSeries> _getMultipleAxisLineSeries() {
    return [
      LineSeries<ChartSampleData, DateTime>(
          dataSource: chartData!,
          yAxisName: 'yAxis1',
          color: Color(0xFFF7D149),
          xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,
          yValueMapper: (ChartSampleData sales, _) => sales.yIndex,
          name: 'Value'),
      ColumnSeries<ChartSampleData, DateTime>(
          color: Color.fromRGBO(6, 255, 6, 1),
          dataSource: chartData!,
          yAxisName: 'yAxis2',
          xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,
          yValueMapper: (ChartSampleData sales, _) => sales.yVol,
          name: 'Volumn'),
      LineSeries<ChartSampleData, DateTime>(
          dataSource: chartData1!,
          color: Colors.red,
          yAxisName: 'yAxis1',
          xValueMapper: (ChartSampleData sales, _) => sales.x as DateTime,
          yValueMapper: (ChartSampleData sales, _) => sales.yIndex,
          name: 'red line'),
    ];
  }

  @override
  void dispose() {
    chartData!.clear();
    super.dispose();
  }
}
