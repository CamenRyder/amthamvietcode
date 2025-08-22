import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/stock_order_type.dart';

import 'package:msvn/src/enums/text_stock_exchange_type.dart';
import 'package:msvn/src/screens/place_order/place_order_provider.dart';
import 'package:msvn/src/screens/share_detail/trading_view_screen.dart';
import 'package:msvn/src/screens/share_detail/widget/best_ba.dart';
import 'package:msvn/src/screens/share_detail/widget/chart/chart_combine.dart';
import 'package:msvn/src/screens/share_detail/widget/doubleButton.dart';
import 'package:msvn/src/screens/share_detail/widget/event_tab.dart';
import 'package:msvn/src/screens/share_detail/widget/matching_chart.dart';
import 'package:msvn/src/screens/share_detail/widget/trade_log.dart';
import 'package:msvn/src/screens/stock_exchange/widget/custom_text.dart';
import 'package:msvn/src/screens/stock_exchange/widget/cutoms_button_time.dart';
import 'package:msvn/src/screens/share_detail/widget/getChart.dart';
import 'package:msvn/src/screens/stock_exchange/widget/swicth_chart.dart';
import 'package:shared/modules/market/bloc/chart_data_symbol_market/chart_data_symbol_market_bloc_public.dart';
import 'package:shared/modules/market/model/data_chart_symbol_model.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';
import 'package:shared/modules/priceboard/resources/priceboard_repository.dart';
import 'package:shared/modules/priceboard/resources/priceboard_repository_controller.dart';
import 'package:shared/modules/stock_resolution/bloc/stock_resolution/stock_resolution_event.dart';
import 'package:shared/modules/stock_resolution/model/stock_resolution_model.dart';
import 'package:shared/modules/stock_resolution/model/stock_static_model.dart';
import 'package:shared/modules/trade_log/bloc/trade_log_socket/trade_log_socket_bloc.dart';
import 'package:shared/modules/trade_log/resources/trade_log_repository.dart';

import '../place_order/widget/textfiel_search.dart';
import 'widget/business_profile.dart';
import 'widget/financial_tab.dart';

class ShareDetailScreen extends StatefulWidget {
  String stockSymbol;
  StockResolutionResponse? resolutiones;
  PriceboardItemModel? priceboardItemModel;
  StockStaticResponse? staticResponse;
  StockResolutionBloc stockResolutionBloc;
  TradeLogSocketBloc tradeLogSocketBloc;
  ShareDetailScreen(
      {super.key,
      required this.stockSymbol,
      this.resolutiones,
      this.priceboardItemModel,
      this.staticResponse,
      required this.tradeLogSocketBloc,
      required this.stockResolutionBloc});

  @override
  State<ShareDetailScreen> createState() => _ShareDetailScreenState();
}

class _ShareDetailScreenState extends State<ShareDetailScreen>
    with TickerProviderStateMixin {
  late TabController tabController;
  TextStockExchangeType comparisonFunction(num num1, num num2) {
    if (num1 == widget.priceboardItemModel!.ceilingPrice!) {
      return TextStockExchangeType.MAX;
    } else if (num1 == widget.priceboardItemModel!.floorPrice!) {
      return TextStockExchangeType.MIN;
    }
    if (num1 > num2) {
      return TextStockExchangeType.UP;
    } else if (num1 < num2) {
      return TextStockExchangeType.DOWN;
    } else {
      return TextStockExchangeType.PLAIN;
    }
  }

  filer(dynamic a) {
    try {} catch (e) {
      return "-";
    }
  }

  ListDataChartSymbolModel? listDataChartModel;
  int tabChart = 0;
  int tabScreen = 0;
  late String stockSymbol;
  int chartIndex = 0;
  late ChartDataSymbolMarketBloc chartDataMarketBloc;
  bool _isLike = true;
  double heightSize = 200;
  bool _pinned = true;
  bool _snap = false;
  bool _floating = true;
  ScrollController scrollController = new ScrollController();

  @override
  void initState() {
    chartDataMarketBloc = MarketTabBlocController().chartDataMarket;
    stockSymbol = widget.stockSymbol;
    tabController = TabController(initialIndex: 0, length: 6, vsync: this);

    // if (countshow == 1) {
    //   _timer = Timer.periodic(Duration(seconds: 5), (timer) {
    //     CustomDialogUtils.banerDialog(
    //       context,
    //     );
    //     countshow = 0;
    //     timer.cancel();
    //   });
    // }
    tabController.addListener(() {
      getSize(tabController.index);
    });
    tabController.addListener(() {
      setState(() {
        tabScreen = tabController.index;
      });
    });
    // TODO: implement initState
    super.initState();
  }

  getSize(int i) {
    if (i == 0) {
      setState(() {
        heightSize = 200;
      });
    }
    if (i == 5 || i == 6 || i == 4) {
      heightSize = 1800;
    } else {
      setState(() {
        heightSize = 400;
      });
    }
  }

  String formatDateTime(DateTime a) {
    String formattedDate = DateFormat('yyyy-MM-dd').format(a);
    List<String> splitted = formattedDate.split('-');
    String time = splitted[0].trim() + splitted[1].trim() + splitted[2].trim();

    return time;
  }

  String _textFilter() {
    // try {
    MarketModel marketModel =
        searchMarketModelWithMarket(widget.priceboardItemModel!.market!)!;

    return marketModel.marketName +
        "/ " +
        widget.staticResponse!.result![0].securityName!;
    // } catch (e) {
    //   return "-";
    // }
  }

  _stockCode() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: TextFieldSearch(
          // disable: stockOrderType == StockOrderType.REPAIRSELL ||
          //         stockOrderType == StockOrderType.REPAIRBUY
          //     ? true
          //     : false,
          // placeOrderBloc: widget.placeOrderBloc,
          stockSymbol: stockSymbol,
          // controller: controller,
          itemSubmitted: (String item, bool status) {
            setState(() {
              stockSymbol = item;
            });

            widget.stockResolutionBloc
                .add(GetStockResolution(codeExchanges: item));
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        HubConnectionCustomController().hubConnectioBloc.unSubTradeLogStock();
        HubConnectionCustomController().hubConnectioBloc.subStockList("");
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              size: 20,
            ),
            onPressed: () {
              HubConnectionCustomController()
                  .hubConnectioBloc
                  .unSubTradeLogStock();
              HubConnectionCustomController().hubConnectioBloc.subStockList("");
              Navigator.pop(context);
            },
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Container(
                  height: 40,
                  child: Center(
                    child: _stockCode(),
                  ),
                  // Center(
                  //     child: Text(widget.stockSymbol,
                  //         style: GlobalStyles.normalStyle
                  //             .copyWith(color: Colors.white))),
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(right: 5),
                  decoration: BoxDecoration(
                    color: Color(0xFF252C36),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              Row(
                children: [
                  AutoSizeText(
                    widget.priceboardItemModel == null
                        ? "0"
                        : double.parse(
                                (widget.priceboardItemModel!.lastSalePrice! /
                                        1000)
                                    .toString())
                            .toStringAsFixed(2),
                    textAlign: TextAlign.end,
                    maxFontSize: 24,
                    minFontSize: 20,
                    style: GlobalStyles.boldStyle.copyWith(
                      color: widget.priceboardItemModel == null
                          ? ColorConstants().yellow2MBKE
                          : widget.priceboardItemModel!.change! > 0
                              ? ColorConstants().green1MBKE
                              : widget.priceboardItemModel!.change! < 0
                                  ? Colors.red
                                  : ColorConstants().yellow2MBKE,
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  AutoSizeText(
                    widget.priceboardItemModel == null
                        ? "0"
                        : double.parse(
                                (widget.priceboardItemModel!.change! / 1000)
                                    .toString())
                            .toStringAsFixed(2),
                    textAlign: TextAlign.end,
                    maxFontSize: 14,
                    minFontSize: 10,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: widget.priceboardItemModel!.change! > 0
                            ? ColorConstants().green1MBKE
                            : widget.priceboardItemModel!.change! < 0
                                ? Colors.red
                                : ColorConstants().yellow2MBKE),
                  ),
                  AutoSizeText(
                    "(" +
                        double.parse(widget.priceboardItemModel!.changePercent
                                .toString())
                            .convertDoubleNumber() +
                        "%)",
                    textAlign: TextAlign.end,
                    maxFontSize: 14,
                    minFontSize: 10,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: widget.priceboardItemModel == null
                            ? ColorConstants().yellow2MBKE
                            : widget.priceboardItemModel!.change! > 0
                                ? ColorConstants().green1MBKE
                                : widget.priceboardItemModel!.change! < 0
                                    ? Colors.red
                                    : ColorConstants().yellow2MBKE),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: _isLike
                  ? Icon(
                      Icons.favorite_outlined,
                      size: 25,
                      color: Color(0xFFFECF00),
                    )
                  : Icon(Icons.favorite_border_sharp,
                      size: 25, color: Color(0xFFFECF00)),
              onPressed: () {
                setState(() {
                  _isLike = !_isLike;
                });
              },
            )
          ],
          elevation: 0,
        ),
        body: CustomScrollView(
          controller: scrollController,
          // physics: NeverScrollableScrollPhysics(),

          slivers: [
            SliverAppBar(
              automaticallyImplyLeading: false,
              leading: null,
              pinned: _pinned,
              snap: _snap,
              floating: _floating,
              expandedHeight: 650.0,
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: EdgeInsets.zero,
                title: _tabAddendum(),
                expandedTitleScale: 1,
                background: SizedBox(
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 10, right: 10),
                        child: Text(
                          _textFilter(),
                          style: GlobalStyles.normalStyle.copyWith(
                            color: ColorConstants().white1MBKE,
                            fontSize: 14,
                          ),
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.only(left: 10, right: 10),
                        child: SizedBox(
                          height: GetSize().getHeight(context) / 10,
                          child: Row(
                            children: [
                              _cellFloorRef(),
                              Container(
                                  margin: const EdgeInsets.all(10),
                                  width: 1,
                                  height: double.infinity,
                                  color: ColorConstants.grey6MBKED),
                              _openHighLow()
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 10, right: 10),
                        child: SizedBox(
                          height: GetSize().getHeight(context) / 10,
                          child: Row(
                            children: [
                              CustomColumnText(
                                title1: "F. buy",
                                value1:
                                    (widget.priceboardItemModel!.foreignBuy! /
                                            1000)
                                        .convertNumber(),
                                title2: "F. room",
                                value2:
                                    (widget.priceboardItemModel!.remainRoom! /
                                            1000)
                                        .convertNumber(),
                                typevalue1: TextStockExchangeType.WHITE,
                                typevalue2: TextStockExchangeType.WHITE,
                              ),
                              Container(
                                  margin: const EdgeInsets.all(10),
                                  width: 1,
                                  height: double.infinity,
                                  color: ColorConstants.grey6MBKED),
                              CustomColumnText(
                                title1: "F. sell",
                                value1:
                                    (widget.priceboardItemModel!.foreignSell! /
                                            1000)
                                        .convertNumber(),
                                title2: "Exchange",
                                value2: "242.40M",
                                typevalue1: TextStockExchangeType.WHITE,
                                typevalue2: TextStockExchangeType.WHITE,
                              ),
                            ],
                          ),
                        ),
                      ),
                      CustomButtonTime(onTap: (stockOrderType) {
                        chartDataMarketBloc
                            .emit(ChartDataSymbolMarketInitial());
                        DateTime now = DateTime.now();

                        // DateTime dt5 =
                        //     DateTime.now().subtract(Duration(days: 90));
                        // //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                        // chartDataMarketBloc.add(GetDataChart(
                        //     fromDate: formatDateTime(dt5),
                        //     toDate: formatDateTime(now),
                        //     symbol: widget.stockSymbol));
                        switch (stockOrderType) {
                          case 1:
                            {
                              DateTime dt5 =
                                  DateTime.now().subtract(Duration(days: 30));
                              // //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                              chartDataMarketBloc.add(GetDataChart(
                                  fromDate: formatDateTime(dt5),
                                  toDate: formatDateTime(now),
                                  symbol: widget.stockSymbol));
                            }
                            break;

                          case 2:
                            {
                              DateTime dt5 =
                                  DateTime.now().subtract(Duration(days: 90));
                              // //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                              chartDataMarketBloc.add(GetDataChart(
                                  fromDate: formatDateTime(dt5),
                                  toDate: formatDateTime(now),
                                  symbol: widget.stockSymbol));
                            }
                            break;
                          case 3:
                            {
                              DateTime dt5 =
                                  DateTime(now.year, now.month - 6, now.day);
                              //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                              chartDataMarketBloc.add(GetDataChart(
                                  fromDate: formatDateTime(dt5),
                                  toDate: formatDateTime(now),
                                  symbol: widget.stockSymbol));
                            }
                            break;
                          case 4:
                            {
                              {
                                DateTime dt5 =
                                    DateTime(now.year - 1, now.month, now.day);
                                //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                                chartDataMarketBloc.add(GetDataChart(
                                    fromDate: formatDateTime(dt5),
                                    toDate: formatDateTime(now),
                                    symbol: widget.stockSymbol));
                              }
                              ;
                            }
                            ;
                            break;
                          case 5:
                            {
                              DateTime dt5 =
                                  DateTime(now.year - 3, now.month, now.day);
                              //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                              chartDataMarketBloc.add(GetDataChart(
                                  fromDate: formatDateTime(dt5),
                                  toDate: formatDateTime(now),
                                  symbol: widget.stockSymbol));
                            }
                            ;
                            break;
                          default:
                            {
                              DateTime dt5 =
                                  DateTime.now().subtract(Duration(days: 30));
                              //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                              chartDataMarketBloc.add(GetDataChart(
                                  fromDate: formatDateTime(dt5),
                                  toDate: formatDateTime(now),
                                  symbol: widget.stockSymbol));
                            }
                        }
                        setState(() {
                          tabChart = stockOrderType;
                        });
                      }),
                      SizedBox(
                        height: 10,
                      ),
                      if (tabChart != 0) ...[
                        SwithcChart(onTap: (stockOrderType) {
                          chartIndex = stockOrderType;
                          setState(() {
                            chartIndex;
                          });
                        }),
                      ] else ...[
                        Align(
                          alignment: Alignment.topRight,
                          child: InkWell(
                            onTap: () {
                              print('go to trading view');
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => MyTradingView()));
                            },
                            child: Container(
                              width: 50,
                              height: 50,
                              child: Center(
                                child: SvgPicture.asset(
                                  "assets/images/svg/line-chart-svgrepo-com.svg",
                                  color: Colors.white,
                                  height: 16,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],

                      // SizedBox(
                      //   height: 30,
                      // ),
                      // ignore: prefer_const_constructors
                      if (tabChart == 0) ...[
                        ChartCombineStock(
                            listResolution: widget.resolutiones!.result!,
                            priorIndex: widget.priceboardItemModel != null
                                ? widget.priceboardItemModel!.priorClose
                                : null),
                      ],
                      if (tabChart != 0) ...[
                        BlocBuilder<ChartDataSymbolMarketBloc,
                                ChartDataSymbolMarketState>(
                            bloc: chartDataMarketBloc,
                            builder: (BuildContext context,
                                ChartDataSymbolMarketState state) {
                              if (state is GetDataChartDone) {
                                return Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: GetChartProvider(
                                    listDataChartModel:
                                        state.listDataChartModel,
                                    chartIndext: chartIndex,
                                    // listResolution: widget.resolution ?? [],
                                    // priorIndex: widget.stock!.priorIndex!,
                                  ),
                                );
                              } else {
                                return Center(
                                  child: CircularProgressIndicator(
                                    color: ColorConstants().yellow2MBKE,
                                  ),
                                );
                              }
                            }),
                      ],
                      // _tabAddendum()
                    ],
                  ),
                ),
              ),
            ),
            // SliverToBoxAdapter(child: _tabAddendum()),
            SliverList(
                delegate: SliverChildListDelegate([
              if (tabScreen == 0) ...[
                Padding(
                  padding: EdgeInsets.only(left: 10, right: 10),
                  child: SizedBox(
                    height: 200,
                    child: BestBA(
                      onTap: (_price, _stockType) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PlaceOrderProvider(
                              stockSymbol: widget.stockSymbol,
                              stockOrderType: _stockType,
                              priorClose: double.parse(_price.toString()),
                              // priceboardItemModel: priceboardItemModel,
                            ),
                          ),
                        );
                      },
                      stockSymbol: widget.stockSymbol,
                      priceboardItemModel: widget.priceboardItemModel,
                    ),
                  ),
                ),
              ] else if (tabScreen == 1) ...[
                SizedBox(
                  height: GetSize().getHeight(context) -
                      -GetSize().getHeight(context) / 10,
                  child: TradeLogTab(
                      // scrollController: scrollController,
                      tradeLogSocketBloc: widget.tradeLogSocketBloc,
                      priceClose: widget.priceboardItemModel!.priorClose!,
                      stockSymbol: widget.stockSymbol),
                ),
              ] else if (tabScreen == 2) ...[
                SizedBox(
                  height: GetSize().getHeight(context) -
                      GetSize().getHeight(context) / 10,
                  child: MatchingChart(
                    stockSymbol: widget.stockSymbol,
                  ),
                ),
              ] else if (tabScreen == 3) ...[
                Container(
                  height: GetSize().getHeight(context) -
                      GetSize().getHeight(context) / 10,
                  child: EventTab(),
                ),
              ] else if (tabScreen == 4) ...[
                FinalcialTab(scrollController: scrollController),
              ] else if (tabScreen == 5) ...[
                Container(
                  child: BusinessProfile(),
                ),
              ]
            ]))
          ],
        ),
        bottomSheet: Container(
          color: Colors.transparent,
          // alignment: Alignment.bottomCenter,
          padding: const EdgeInsets.only(bottom: 50.0),
          child: DoubleButton(
            priceboardItemModel: widget.priceboardItemModel!,
            stockSymbol: widget.stockSymbol,
            price:
                double.parse(widget.priceboardItemModel!.priorClose.toString()),
          ),
        ),
      ),
    );
  }

  _cellFloorRef() {
    return Expanded(
      child:
          Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PlaceOrderProvider(
                  stockSymbol: widget.stockSymbol,
                  stockOrderType: StockOrderType.BUY,
                  priorClose: double.parse(
                      (widget.priceboardItemModel!.ceilingPrice! / 1000)
                          .convertNumber()),
                  // priceboardItemModel: priceboardItemModel,
                ),
              ),
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomTextStockExchange(
                text: LocaleKeys.ceiling.tr(),
              ),
              CustomTextStockExchange(
                text: double.parse(
                        (widget.priceboardItemModel!.ceilingPrice! / 1000)
                            .convertNumber())
                    .toStringAsFixed(2),
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().ceilingColor),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PlaceOrderProvider(
                  stockSymbol: widget.stockSymbol,
                  stockOrderType: StockOrderType.BUY,
                  priorClose: double.parse(
                      (widget.priceboardItemModel!.floorPrice! / 1000)
                          .convertNumber()),
                  // priceboardItemModel: priceboardItemModel,
                ),
              ),
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomTextStockExchange(
                text: LocaleKeys.floor.tr(),
              ),
              CustomTextStockExchange(
                text: double.parse(
                        (widget.priceboardItemModel!.floorPrice! / 1000)
                            .convertNumber())
                    .toStringAsFixed(2),
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().floorColor),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PlaceOrderProvider(
                  stockSymbol: widget.stockSymbol,
                  stockOrderType: StockOrderType.BUY,
                  priorClose: double.parse(
                      (widget.priceboardItemModel!.floorPrice! / 1000)
                          .convertNumber()),
                  // priceboardItemModel: priceboardItemModel,
                ),
              ),
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomTextStockExchange(text: LocaleKeys.ref.tr()),
              CustomTextStockExchange(
                text: double.parse(
                        (widget.priceboardItemModel!.priorClose! / 1000)
                            .convertNumber())
                    .toStringAsFixed(2),
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().yellow2MBKE),
              )
            ],
          ),
        ),
      ]),
    );
  }

  _openHighLow() {
    return CustomColumnText(
      title1: LocaleKeys.open.tr(),
      value1: double.parse(
              (widget.priceboardItemModel!.openPrice! / 1000).toString())
          .toStringAsFixed(2),
      onTap1: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PlaceOrderProvider(
              stockSymbol: widget.stockSymbol,
              stockOrderType: StockOrderType.BUY,
              priorClose: double.parse(
                  (widget.priceboardItemModel!.openPrice! / 1000)
                      .convertNumber()),
              // priceboardItemModel: priceboardItemModel,
            ),
          ),
        );
      },
      title2: LocaleKeys.high.tr(),
      value2: double.parse(
              (widget.priceboardItemModel!.highPrice! / 1000).toString())
          .toStringAsFixed(2),
      onTap2: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PlaceOrderProvider(
              stockSymbol: widget.stockSymbol,
              stockOrderType: StockOrderType.BUY,
              priorClose: double.parse(
                  (widget.priceboardItemModel!.highPrice! / 1000)
                      .convertNumber()),
              // priceboardItemModel: priceboardItemModel,
            ),
          ),
        );
      },
      title3: LocaleKeys.low.tr(),
      value3: double.parse(
              (widget.priceboardItemModel!.lowPrice! / 1000).toString())
          .toStringAsFixed(2),
      onTap3: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PlaceOrderProvider(
              stockSymbol: widget.stockSymbol,
              stockOrderType: StockOrderType.BUY,
              priorClose: double.parse(
                  (widget.priceboardItemModel!.lowPrice! / 1000)
                      .convertNumber()),
              // priceboardItemModel: priceboardItemModel,
            ),
          ),
        );
      },
      typevalue1: comparisonFunction(widget.priceboardItemModel!.openPrice!,
          widget.priceboardItemModel!.lastSalePrice!),
      typevalue2: comparisonFunction(widget.priceboardItemModel!.highPrice!,
          widget.priceboardItemModel!.lastSalePrice!),
      typevalue3: comparisonFunction(widget.priceboardItemModel!.lowPrice!,
          widget.priceboardItemModel!.lastSalePrice!),
    );
  }

  _tabAddendum() {
    // TabController tabcontroller =new TabController(length: 3,vy);
    return Container(
      height: 40,
      child: DefaultTabController(
        length: 6,
        initialIndex: 0,
        child: Container(
          color: ColorConstants().black2MBKE,
          padding: EdgeInsets.only(left: 10, right: 10),
          child: TabBar(
            indicatorColor: Color(0xFFFECF00),
            indicatorSize: TabBarIndicatorSize.label,
            isScrollable: true,
            labelStyle: GlobalStyles.boldStyle.copyWith(
              fontSize: 14,
            ),
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(width: 3.0, color: Color(0xFFFECF00)),
              // insets: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            ),
            labelColor: Color(0xFFFECF00),
            unselectedLabelColor: ColorConstants.grey6MBKED,
            controller: tabController,
            tabs: [
              Tab(
                text: LocaleKeys.best_BA.tr(),
              ),
              Tab(
                text: LocaleKeys.trade_Log.tr(),
              ),
              Tab(
                text: LocaleKeys.matchingChart.tr(),
              ),
              Tab(
                text: LocaleKeys.event.tr(),
              ),
              Tab(
                text: LocaleKeys.financial.tr(),
              ),
              Tab(
                text: LocaleKeys.profile.tr(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
