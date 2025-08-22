
import 'package:flutter/src/widgets/framework.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:msvn/src/widgets/chart_combine/chart_colum_hiloOpenClose.dart';
import 'package:msvn/src/widgets/chart_combine/chart_line_column.dart';
import 'package:msvn/src/widgets/chart_combine/chart_one_month.dart';
import 'package:shared/modules/market/model/data_chart_symbol_model.dart';

class GetChartProvider extends StatefulWidget {
  ListDataChartSymbolModel? listDataChartModel;
  int chartIndext;
  GetChartProvider(
      {super.key, this.listDataChartModel, required this.chartIndext});

  @override
  State<GetChartProvider> createState() => _GetChartProviderState();
}

class _GetChartProviderState extends State<GetChartProvider> {
  List<ChartSampleData> dataChart = [];
  buidData() {
    if (widget.listDataChartModel == null) {
      dataChart = [];
    } else {
      var avtList = widget.listDataChartModel!.result!;
      for (int i = 0; i < avtList.length; i++) {
        var splitted = avtList[i].tradeDateTime!.split('-');

        dataChart.add(ChartSampleData(
            yVol: avtList[i].volume,
            x: DateTime.parse(splitted[0]),
            open: avtList[i].open,
            high: avtList[i].high,
            low: avtList[i].low,
            close: avtList[i].close));
      }
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    buidData();
    super.initState();
  }

  Widget build(BuildContext context) {
    if (widget.chartIndext == 0) {
      return ChartCombineLineColumn(chartData: dataChart.reversed.toList());
    }
    if (widget.chartIndext == 1) {
      return ChartCandle(
        dataChart: dataChart.reversed.toList(),
      );
    } else {
      return ChartColumnHiloOpenClose(
        dataChart: dataChart.reversed.toList(),
      );
    }
  }
}
