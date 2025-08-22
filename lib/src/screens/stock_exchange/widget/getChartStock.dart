import 'package:flutter/material.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:msvn/src/widgets/chart_combine/chart_colum_hiloOpenClose.dart';
import 'package:msvn/src/widgets/chart_combine/chart_line_column.dart';
import 'package:msvn/src/widgets/chart_combine/chart_one_month.dart';
import 'package:shared/modules/market/model/data_chart_stock_model.dart';

class GetChartStockProvider extends StatefulWidget {
  ListDataChartStockModel? listDataChartStockModel;
  int chartIndext;
  GetChartStockProvider(
      {super.key, this.listDataChartStockModel, required this.chartIndext});

  @override
  State<GetChartStockProvider> createState() => _GetChartStockProviderState();
}

class _GetChartStockProviderState extends State<GetChartStockProvider> {
  List<ChartSampleData> dataChart = [];
  buidData() {
    if (widget.listDataChartStockModel == null) {
      dataChart = [];
    } else {
      var avtList = widget.listDataChartStockModel!.result!;
      for (int i = 0; i < avtList.length; i++) {
        var splitted = avtList[i].tradeDate!.split('-');

        dataChart.add(ChartSampleData(
            yVol: avtList[i].totalshare,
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
    print(dataChart.length);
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
