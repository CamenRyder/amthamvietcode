import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:msvn/src/screens/market/widgets/chid_market_overview.dart'; 
import 'package:shared/modules/index_resolution/models/index_resolution_model.dart'; 

class ChildMarketOverviewProvide extends StatefulWidget {
  String codeExchanges;
  List<IndexResolutionItem> listIndexResolution;
  bool up;
  ChildMarketOverviewProvide(
      {super.key,
      required this.codeExchanges,
      required this.listIndexResolution,
      required this.up});

  @override
  State<ChildMarketOverviewProvide> createState() =>
      _ChildMarketOverviewProvideState();
}

class _ChildMarketOverviewProvideState
    extends State<ChildMarketOverviewProvide> {
  String codeExchanges = "";
  late IndexResolutionBloc indexResolutionBloc;
  List<ChartSampleData> chartData = [];
  @override
  void initState() {
    // _initializeVariables();
    indexResolutionBloc = IndexResolutionBlocController().indexResolutionBloc;
    getCode();
    // getCode();
    for (int i = 0; i < widget.listIndexResolution.length; i++) {
      chartData.add(ChartSampleData(
          xValue: widget.listIndexResolution[i].tradeDateTime,
          yIndex:
              double.parse((widget.listIndexResolution[i].close!).toString())));
    }
    super.initState();
  }

  getCode() {
    for (int i = 0; i < listMarketModel.length; i++) {
      if (widget.codeExchanges == listMarketModel[i].market) {
        codeExchanges = listMarketModel[i].marketCode;
        setState(() {
          codeExchanges;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return InfiniteScrolling(
        codeExchanges: widget.codeExchanges,
        chartData: chartData,
        up: widget.up);
  }
}
