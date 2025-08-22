import 'dart:async';

import 'package:flutter/material.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:msvn/main.dart';

import 'package:msvn/src/screens/market/widgets/chid_market_overview_provider.dart';
import 'package:shared/modules/index_getIndex/model/index_getIndexes.dart';
import 'package:shared/modules/index_resolution/bloc/index_resolution/index_resolution_bloc_public.dart';
import 'package:shared/modules/index_resolution/models/index_resolution_model.dart';
import 'package:shared/modules/market/bloc/market_tab/market_tab_bloc_public.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChildMarketOverview extends StatefulWidget {
  Function()? onTap;
  String title;
  num advance;
  num nochange;
  num deciline;
  double indexValue;
  double change;
  double percent;
  int isUp;
  bool percentChange;
  MarketTabBloc signalBloc;
  ChildMarketOverview(
      {super.key,
      this.onTap,
      required this.title,
      required this.advance,
      required this.deciline,
      required this.nochange,
      required this.percent,
      required this.change,
      required this.indexValue,
      this.isUp = 0,
      this.percentChange = false,
      required this.signalBloc});

  @override
  State<ChildMarketOverview> createState() => _ChildMarketOverviewState();
}

class _ChildMarketOverviewState extends State<ChildMarketOverview> {
  late String codeExchanges;
  double wight1 = 0;
  double wight2 = 0;
  double wight3 = 0;
  late String title;
  late num advance;
  late num nochange;
  late num deciline;
  late num indexValue;
  late num change;
  late num percent;
  late int isUp;
  late bool percentChange;
  late List<IndexResolutionItem> listIndexResolution;
  bool isLoading = false;
  IndexResolutionBloc indexResolutionBloc =
      IndexResolutionBlocController().indexResolutionBloc;
  void initState() {
    // TODO: implement initState
    title = widget.title;
    advance = widget.advance;
    nochange = widget.nochange;
    deciline = widget.deciline;
    indexValue = widget.indexValue;
    change = widget.change;
    percent = widget.percent;
    isUp = 0;
    percentChange = widget.percentChange;
    listIndexResolution = [];
    getCode();
    changeSize();
    print("codeExchanges: " + codeExchanges);
    indexResolutionBloc.add(GetIndexResolution(codeExchanges: codeExchanges));
    // fortmat();
    super.initState();
  }

  ortmat() {
    percent = double.parse(widget.percent.toStringAsFixed(2));
    indexValue = double.parse(widget.indexValue.toStringAsFixed(2));
    change = double.parse(widget.change.toStringAsFixed(2));
  }

  getCode() {
    for (int i = 0; i < listMarketModel.length; i++) {
      if (title == listMarketModel[i].market) {
        codeExchanges = listMarketModel[i].marketCode;
        setState(() {
          codeExchanges;
        });
      }
    }
  }

  changeSize() {
    num total = advance + deciline + nochange;

    wight1 = advance / total;
    wight2 = deciline / total;
    wight3 = nochange / total;
    if (total == 0) {
      wight1 = wight2 = wight3 = 1 / 3;
    }
    setState(() {
      wight1;
      wight2;
      wight3;
    });
  }

  @override
  Widget build(BuildContext context) {
    double totalWight = 110;
    double widthCart = 150;
    return BlocListener<MarketTabBloc, MarketTabState>(
      bloc: widget.signalBloc,
      listener: (context, state) {
        // print("MarketTabState: " + state.toString());
        if (state is ChangeTabLoading) {
          // setState(() {
          setState(() {
            // percentChange = false;
            // isUp = 0;
          });
          // });
        }
        if (state is MessageMI) {
          Stock stock = state.stock;
          if (codeExchanges.trim() == stock.indexCode!.trim()) {
            setState(() {
              isUp = indexValue == stock.indexValue
                  ? 0
                  : indexValue > stock.indexValue!
                      ? -1
                      : 1;
              percentChange = percent != stock.percent;
              indexValue = stock.indexValue!;
              change = stock.change!;
              percent = stock.percent!;
              //  ceiling = stock.ceiling;
              //  upVolume = stock.upVolume;
              //  unchangeVolume = stock.unchangeVolume;
              //  downVolume = stock.downVolume;
              //  floor = stock.floor;
              //  totalShare = stock.totalShare;
              //  totalValue = stock.totalValue;
              //  ptShare = stock.ptShare;
              //  ptValue = stock.ptValue;
              //  tradeDate = stock.tradeDate;
              //  priorIndex = stock.priorIndex;
              //  totalTrade = stock.totalTrade;
              //  foreignBuy = stock.foreignBuy;
              //  foreignSell = stock.foreignSell;
              //  openIndex = stock.openIndex;
              //  highValue = stock.highValue;
              //  lowValue = stock.lowValue;
              //  sequence = stock.sequence;
              //isUp = stock.isUp;
            });
            Timer(Duration(milliseconds: 300), () {
              setState(() {
                isUp = 0;
                percentChange = false;
              });
            });
          }
        }
        widget.signalBloc.emit(ChangeTabLoading());
      },
      child: Container(
        padding: EdgeInsets.only(right: 15),
        // height: GetSize().getHeight(context) / 2,
        width: widthCart,
        child: Card(
          color: Color.fromRGBO(73, 80, 88, 0.48),
          child: Stack(
            children: [
              SizedBox(
                height: GetSize().getHeight(context) / 2,
                width: widthCart,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AutoSizeText(
                            searchName(codeExchanges),
                            minFontSize: 14,
                            maxFontSize: 18,
                            style: GlobalStyles.boldStyle
                                .copyWith(color: Colors.white),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                  color: isUp == 1
                                      ? Colors.green
                                      : isUp == -1
                                          ? Colors.red
                                          : Colors.transparent,
                                  child: Text(
                                    indexValue.toStringAsFixed(2),
                                    style: GlobalStyles.boldStyle.copyWith(
                                        fontSize: 17,
                                        color: isUp == 1
                                            ? Colors.black
                                            : isUp == -1
                                                ? Colors.white
                                                : change > 0
                                                    ? Colors.green
                                                    : Colors.red),
                                  )
                                  // child: AutoSizeText(
                                  //  indexValue.toStringAsFixed(2) +
                                  //       "${widget.change.toStringAsFixed(2)} (${widget.percent.toStringAsFixed(2)}%)",
                                  //   minFontSize: 12,
                                  //   maxFontSize: 18,
                                  //   overflow: TextOverflow.clip,
                                  //   style: GlobalStyles.boldStyle.copyWith(
                                  //       fontWeight: FontWeight.bold,
                                  //       color:change > 0
                                  //           ? Colors.green
                                  //

                                  ),
                              // SizedBox(
                              //   width: (GetSize().getWidth(context) / 2 - 30) / 2,
                              //   child: AutoSizeText(
                              //     " ${widget.change.toStringAsFixed(2)}\n  (${widget.percent.toStringAsFixed(2)}%)",
                              //     minFontSize: 10,
                              //     maxFontSize: 14,
                              //     overflow: TextOverflow.clip,
                              //     style: GlobalStyles.boldStyle.copyWith(
                              //         color:change > 0
                              //             ? Colors.green
                              //             : Colors.red),
                              //   ),
                              // ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                " ${widget.change.toStringAsFixed(2)}(${widget.percent.toStringAsFixed(2)}%)",
                                style: GlobalStyles.boldStyle.copyWith(
                                    fontSize: 14,
                                    color: percentChange
                                        ? Colors.white
                                        : change > 0
                                            ? Colors.green
                                            : Colors.red),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
                        child: BlocListener<IndexResolutionBloc,
                            IndexResolutionState>(
                          bloc: indexResolutionBloc,
                          listener: (BuildContext context,
                              IndexResolutionState state) {
                            print("IndexResolutionState: " + state.toString());

                            // if (state is IndexResolutionInitial) {
                            //   setState(() {
                            //     isLoading = false;
                            //   });
                            // }
                            // else {
                            //   setState(() {
                            //     isLoading = true;
                            //   });
                            // }
                          },
                          child: isLoading
                              ? Center(
                                  child: CircularProgressIndicator(
                                    color: ColorConstants().yellow2MBKE,
                                  ),
                                )
                              : ChildMarketOverviewProvide(
                                  codeExchanges: title,
                                  up: change > 0 ? true : false,
                                  listIndexResolution: listIndexResolution,
                                ),
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 10, left: 10, right: 10),
                      width: widthCart - 10,
                      height: 5,
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              height: 5,
                              width: totalWight * wight1,
                              color: Colors.green,
                            ),
                            Container(
                              height: 5,
                              width: totalWight * wight2,
                              color: Colors.yellow,
                            ),
                            Container(
                              height: 5,
                              width: totalWight * wight3,
                              color: Colors.red,
                            ),
                          ]),
                    )
                  ],
                ),
              ),
              InkWell(
                onTap: widget.onTap,
                child: Container(
                  color: Colors.transparent,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class InfiniteScrolling extends StatefulWidget {
  String codeExchanges;
  List<ChartSampleData> chartData;
  bool up;
  InfiniteScrolling(
      {super.key,
      required this.codeExchanges,
      required this.up,
      required this.chartData});

  @override
  State<InfiniteScrolling> createState() => _InfiniteScrollingState();
}

class _InfiniteScrollingState extends State<InfiniteScrolling> {
  ChartSeriesController? seriesController;
  DateTime dateTimeMin = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day, 9);
  DateTime dateTimeMax = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day, 15);

  late bool isLoadMoreView, isNeedToUpdateView, isDataUpdated;

  double? oldAxisVisibleMin, oldAxisVisibleMax;

  late GlobalKey<State> globalKey;
  String codeExchanges = '';
  @override
  void initState() {
    // getCode();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // print("widget.codeExchanges: " + codeExchanges);

    return _buildInfiniteScrollingChart(widget.chartData);
  }

  /// Returns the cartesian chart with default trackball.
  SfCartesianChart _buildInfiniteScrollingChart(
      List<ChartSampleData> chartData) {
    double getMin() {
      num min = 0;

      try {
        for (int i = 0; i < chartData.length; i++) {
          if (chartData[i].yIndex! < min) {
            min = chartData[i].yIndex!;
          }
        }

        return double.parse(min.toString());
      } catch (e) {
        return 0.0;
      }
    }

    return SfCartesianChart(
      enableSideBySideSeriesPlacement: false,
      // title: ChartTitle(text: 'Inflation rate'),
      plotAreaBorderWidth: 0,
      primaryXAxis: DateTimeAxis(
        isVisible: false,
        // intervalType: DateTimeIntervalType.minutes,
        // interval: 150,
        dateFormat: DateFormat.Hm(),
        // minimum: dateTimeMin,
        // maximum: dateTimeMax,
        majorGridLines: const MajorGridLines(width: 0),
        majorTickLines: const MajorTickLines(size: 0),
      ),
      primaryYAxis: NumericAxis(
          isVisible: false,
          // maximum: ,
          // minimum: getMin(),
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(color: Colors.transparent),
          axisLabelFormatter: (AxisLabelRenderDetails details) {
            return ChartAxisLabel(details.text, null);
          }),
      // tooltipBehavior:

      // loadMoreIndicatorBuilder:
      //     (BuildContext context, ChartSwipeDirection direction) =>
      //         getloadMoreIndicatorBuilder(context, direction),
      series: getSeries(chartData),
    );
    // SfCartesianChart(
    //   borderColor: Colors.red,
    //   // onActualRangeChanged: null,
    //   // onAxisLabelTapped: null,
    //   // onChartTouchInteractionDown: null,
    //   // onChartTouchInteractionMove: null,
    //   // onChartTouchInteractionUp: null, onCrosshairPositionChanging: null,
    //   // onDataLabelRender: null,
    //   // onDataLabelTapped: null,
    //   // onLegendItemRender: null,
    //   // onLegendTapped: null,
    //   // onMarkerRender: null,
    //   // onPlotAreaSwipe: null,
    //   // onSelectionChanged: null,
    //   // onTooltipRender: null,
    //   // onTrackballPositionChanging: null,
    //   // onZoomEnd: null,
    //   // onZoomReset: null,
    //   // onZoomStart: null,
    //   // onZooming: null,
    //   backgroundColor: Colors.blue,
    //   // key: GlobalKey<State>(),
    //   // onActualRangeChanged: (ActualRangeChangedArgs args) {
    //   //   if (args.orientation == AxisOrientation.horizontal) {
    //   //     if (isLoadMoreView) {
    //   //       args.visibleMin = oldAxisVisibleMin;
    //   //       args.visibleMax = oldAxisVisibleMax;
    //   //     }
    //   //     oldAxisVisibleMin = args.visibleMin as double;
    //   //     oldAxisVisibleMax = args.visibleMax as double;
    //   //   }
    //   //   isLoadMoreView = false;
    //   // },
    //   // zoomPanBehavior: _zoomPanBehavior,
    //   plotAreaBorderWidth: 0,
    // primaryXAxis: DateTimeAxis(
    //   isVisible: false,
    //   // intervalType: DateTimeIntervalType.minutes,
    //   // interval: 150,
    //   dateFormat: DateFormat.Hm(),
    //   // minimum: dateTimeMin,
    //   // maximum: dateTimeMax,
    //   majorGridLines: const MajorGridLines(width: 0),
    //   majorTickLines: const MajorTickLines(size: 0),
    // ),
    //   primaryYAxis: NumericAxis(
    //       isVisible: false,
    //       // maximum: ,
    //       // minimum: getMin(),
    //       axisLine: const AxisLine(width: 0),
    //       majorTickLines: const MajorTickLines(color: Colors.transparent),
    //       axisLabelFormatter: (AxisLabelRenderDetails details) {
    //         return ChartAxisLabel(details.text, null);
    //       }),
    //   // tooltipBehavior:
    //   //     TooltipBehavior(enable: true, header: '', canShowMarker: false),
    //   series: getSeries(chartData),
    //   // loadMoreIndicatorBuilder:
    //   //     (BuildContext context, ChartSwipeDirection direction) =>
    //   //         getloadMoreIndicatorBuilder(context, direction),
    // );
  }

  List<CartesianSeries> getSeries(
      List<ChartSampleData> chartData) {
    return [
      SplineAreaSeries<ChartSampleData, DateTime>(
        dataSource: chartData,

        // ignore: always_specify_types
        gradient: const LinearGradient(colors: [
                Color.fromRGBO(252, 34, 34, 0.33),
                Color.fromARGB(0, 252, 34, 34)
              ], begin: Alignment.topCenter, end: Alignment.bottomCenter),//temp always up
        borderColor: Color(0xFF11DE63),//temp always up
        borderWidth: 2,
        xValueMapper: (ChartSampleData sales, _) {
          return sales.xValue as DateTime;
        },
        yValueMapper: (ChartSampleData sales, _) {
          return sales.yIndex;
        },
        // onRendererCreated: (ChartSeriesController controller) {
        //   seriesController = controller;
        // },
      ),
    ];
  }

  @override
  void dispose() {
    seriesController = null;
    super.dispose();
  }
}
