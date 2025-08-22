import 'package:flutter/material.dart'; 
import 'package:msvn/model/model.dart';
import 'package:msvn/model/sample_view.dart'; 
import 'package:shared/main.dart';
import 'package:msvn/main.dart';
import 'package:shared/modules/stats_by_price/bloc/stats_by_price/stats_by_price_bloc_public.dart';
import 'package:shared/modules/stats_by_price/model/stats_by_price_model.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class MatchingChart extends StatefulWidget {
  String stockSymbol;
  MatchingChart({super.key, required this.stockSymbol});

  @override
  State<MatchingChart> createState() => _MatchingChartState();
}

class _MatchingChartState extends State<MatchingChart> {
  late SampleModel model;
  int i = 0;
  late StatsByPriceBloc statsByPriceBloc;
  @override
  void initState() {
    model = SampleModel.instance;
    statsByPriceBloc = StatsByPriceController().statsByPriceBloc;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    statsByPriceBloc.add(GetStatsByPrice(codeExchanges: widget.stockSymbol));
    return BlocBuilder<StatsByPriceBloc, StatsByPriceState>(
        bloc: statsByPriceBloc,
        builder: (BuildContext context, StatsByPriceState state) {
          if (state is StatsByPriceGetDone) {
            List<ChartSampleData> chartSampleData = [];
            for (int i = 0;
                i < state.statsByPriceResponse.result!.priceList!.length;
                i++) {
              PriceList price =
                  state.statsByPriceResponse.result!.priceList![i];

              chartSampleData.add(
                ChartSampleData(
                    x: (price.price! / 1000),
                    yVol: price.vol,
                    pointColor: price.change! < 0
                        ? ColorConstants().red1MBKE
                        : ColorConstants().green1MBKE),
              );
            }
            // stock = state.stock;
            // resolution = state.resolutiones.result!;
            return _bodyMachingChart(chartSampleData);
          } else {
            return Center(
              child: CircularProgressIndicator(
                color: ColorConstants().yellow2MBKE,
              ),
            );
          }
        });
  }

  Widget _bodyMachingChart(List<ChartSampleData> chartSampleData) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          SfCartesianChart(
            plotAreaBorderWidth: 0,
            primaryXAxis: NumericAxis(

                // interval: model.isWebFullView ? 0.5 : 1,
                majorGridLines: const MajorGridLines(width: 0),
                majorTickLines: const MajorTickLines(size: 0)),
            primaryYAxis: NumericAxis(
                isVisible: false,
                // title: AxisTitle(text: 'Downloads in Billion'),
                minimum: 0,
                // maximum: model.isWebFullView ? 4.5 : 5,
                // interval: model.isWebFullView ? 0.5 : 1,
                majorGridLines: const MajorGridLines(width: 0),
                majorTickLines: const MajorTickLines(size: 0)),
            series: [//<ChartSeries<ChartSampleData, num>>
              BarSeries<ChartSampleData, num>(
                dataLabelSettings: const DataLabelSettings(isVisible: true),
                dataSource: chartSampleData,
                xValueMapper: (ChartSampleData sales, _) => sales.x,
                yValueMapper: (ChartSampleData sales, _) => sales.yVol,
                pointColorMapper: (ChartSampleData sales, _) =>
                    sales.pointColor,
              )
            ],
            // tooltipBehavior: _tooltipBehavior,
          ),
          // Spacer(),
          // DoubleButton()
        ],
      ),
    );
  }
}
