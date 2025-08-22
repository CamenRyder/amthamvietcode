import 'dart:async';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/market_status.dart';
import 'package:msvn/src/enums/text_stock_exchange_type.dart';
import 'package:msvn/src/screens/stock_exchange/stock_exchange_model.dart';
import 'package:msvn/src/screens/stock_exchange/widget/custom_text.dart';
import 'package:msvn/src/screens/stock_exchange/widget/cutoms_button_time.dart';
import 'package:msvn/src/screens/stock_exchange/widget/getChartStock.dart';
import 'package:msvn/src/screens/stock_exchange/widget/swicth_chart.dart';
import 'package:msvn/src/widgets/chart_combine/chart_line_column_ref.dart';
import 'package:msvn/src/widgets/data_grid_row/data_grid_row_stock.dart';
import 'package:shared/modules/index_getIndex/model/index_getIndexes.dart';
import 'package:shared/modules/index_resolution/models/index_resolution_model.dart';
import 'package:shared/modules/market/bloc/chart_data_stock_market/chart_data_stock_market_bloc_public.dart';
import 'package:shared/modules/market/bloc/market_tab/market_tab_bloc_public.dart';
import 'package:shared/modules/market/model/data_chart_stock_model.dart';

import 'model/stock_change_state.dart';

class StockExchangeScreen extends StatefulWidget {
  PageController pagecontroller;
  List<IndexResolutionItem>? resolution;
  MarketTabBloc marketTabBloc;
  Stock? stock;
  MarketModel? market;
  StockExchangeScreen(
      {super.key,
      this.market,
      required this.pagecontroller,
      this.resolution,
      required this.marketTabBloc,
      this.stock});

  @override
  State<StockExchangeScreen> createState() => _StockExchangeScreenState();
}

class _StockExchangeScreenState extends State<StockExchangeScreen> {
  ListDataChartStockModel? listDataChartModel = null;
  late ChartDataStockMarketBloc chartDataStockMarketBloc;
  late StockExchange stockExchange;
  StockChangeState _stockChangeState = StockChangeState();
  MarketTabBloc signalBloc = MarketTabBloc();
  int tabChart = 0;
  int chartIndex = 0;
  @override
  void initState() {
    // TODO: implement initState
    getStockStart();
    chartDataStockMarketBloc =
        MarketTabBlocController().chartDataStockMarketBloc;
    super.initState();
    signalBloc.startSignalStockIndex();
  }

  String formatDateTime(DateTime a) {
    String formattedDate = DateFormat('yyyy-MM-dd').format(a);
    List<String> splitted = formattedDate.split('-');
    String time = splitted[0].trim() + splitted[1].trim() + splitted[2].trim();

    return time;
  }

  getStockStart() {
    try {
      stockExchange = StockExchange(
          name: widget.stock!.indexCode ?? "",
          denominations: (widget.stock!.indexValue ?? 0).toStringAsFixed(2),
          reductionPrice: (widget.stock!.change ?? 0).toStringAsFixed(2),
          reductionRate: (widget.stock!.percent ?? 0).toStringAsFixed(2),
          openPrice: (widget.stock!.openIndex ?? 0),
          highPrice: (widget.stock!.highValue ?? 0),
          lowPrice: (widget.stock!.lowValue ?? 0),
          val: widget.stock!.aomValue!,
          ptVal: widget.stock!.ptValue ?? 0,
          fBuy: widget.stock!.foreignBuy ?? 0,
          vol: widget.stock!.aomShare ?? 0,
          ptVol: widget.stock!.ptShare ?? 0,
          fSell: widget.stock!.foreignSell ?? 0,
          advance: (widget.stock!.advance ?? 0),
          nochange: (widget.stock!.nochange ?? 0),
          decline: (widget.stock!.decline ?? 0),
          ce: widget.stock!.ceiling ?? 0,
          fl: widget.stock!.floor ?? 0);
    } catch (e) {
      stockExchange = StockExchange(
          name: "",
          denominations: 0.toStringAsFixed(2),
          reductionPrice: 0.toStringAsFixed(2),
          reductionRate: 0.toStringAsFixed(2),
          openPrice: 0,
          highPrice: 0,
          lowPrice: 0,
          val: 20456.67,
          ptVal: 34.43,
          fBuy: 40.05,
          vol: 603.45,
          ptVol: 242.40,
          fSell: 40.05,
          advance: (widget.stock!.advance ?? 0),
          nochange: (widget.stock!.nochange ?? 0),
          decline: (widget.stock!.decline ?? 0),
          ce: 0,
          fl: 0);
    }
  }

  TextStockExchangeType getTextStockExchangeType(
      num referencePrice, num price) {
    if (referencePrice > price) {
      return TextStockExchangeType.DOWN;
    } else if (referencePrice == price) {
      return TextStockExchangeType.NORMAL;
    } else if (referencePrice < price) {
      return TextStockExchangeType.UP;
    }
    return TextStockExchangeType.WHITE;
  }

  PriceboardBloc? priceboardBloc = PriceboardBlocController().priceboardBloc;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            padding: EdgeInsets.all(0),
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              size: 20,
            ),
            onPressed: () {
              widget.marketTabBloc
                  .add(ChangeTab(stock: widget.stock!, market: ""));
              widget.pagecontroller.jumpToPage(
                0,
                // duration: const Duration(milliseconds: 800),
                // curve: Curves.easeInOut,
              );
            },
          ),
          title: SizedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AutoSizeText(
                  widget.market == null ? "-" : widget.market!.marketFullName,
                  minFontSize: 20,
                  overflow: TextOverflow.ellipsis,
                  style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().white1MBKE,
                  ),
                ),
                SizedBox(
                  width: 5,
                ),
                Container(
                  padding: EdgeInsets.all(1),
                  color: widget.stock!.isUp == 1
                      ? Colors.green.withOpacity(0.6)
                      : widget.stock!.isUp == -1
                          ? Colors.red
                          : Colors.transparent,
                  child: AutoSizeText(
                    textAlign: TextAlign.end,
                    widget.stock!.change! > 0
                        ? "+" + stockExchange.denominations.toString()
                        : stockExchange.denominations.toString(),
                    maxFontSize: 24,
                    minFontSize: 20,
                    style: GlobalStyles.boldStyle.copyWith(
                      color: widget.stock!.isUp == 1
                          ? Colors.black
                          : widget.stock!.isUp == -1
                              ? Colors.white
                              : widget.stock!.change! > 0
                                  ? Colors.green
                                  : Colors.red,
                    ),
                  ),
                ),
                Spacer(),
                AutoSizeText(
                  widget.stock!.change! > 0
                      ? "+" + stockExchange.reductionPrice.toString()
                      : stockExchange.reductionPrice.toString(),
                  textAlign: TextAlign.end,
                  maxFontSize: 16,
                  minFontSize: 12,
                  style: GlobalStyles.boldStyle.copyWith(
                    color: _stockChangeState.change
                        ? Colors.white
                        : widget.stock!.change! > 0
                            ? Colors.green
                            : Colors.red,
                  ),
                ),
                AutoSizeText(
                  "(" + stockExchange.reductionRate.toString() + "%)",
                  textAlign: TextAlign.end,
                  overflow: TextOverflow.ellipsis,
                  maxFontSize: 16,
                  minFontSize: 12,
                  style: GlobalStyles.boldStyle.copyWith(
                    color: _stockChangeState.percent
                        ? Colors.white
                        : widget.stock!.change! > 0
                            ? Colors.green
                            : Colors.red,
                  ),
                ),
              ],
            ),
          ),
          bottom: TabBar(
            indicatorColor: const Color(0xFFFECF00),
            indicatorSize: TabBarIndicatorSize.label,
            labelPadding: EdgeInsets.all(0),
            padding:
                EdgeInsets.only(right: GetSize().getWidth(context) * 1 / 3),
            labelStyle: GlobalStyles.boldStyle.copyWith(
              fontSize: 14,
            ),
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(width: 3.0, color: Color(0xFFFECF00)),
              insets: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            ),
            labelColor: const Color(0xFFFECF00),
            unselectedLabelColor: ColorConstants.grey6MBKED,
            tabs: <Widget>[
              Tab(
                iconMargin: EdgeInsets.all(0),
                text: LocaleKeys.overview.tr(),
              ),
              Tab(
                iconMargin: EdgeInsets.all(0),
                text: LocaleKeys.constituents.tr(),
              ),
            ],
          ),
          elevation: 0,
        ),
        body: Column(
          children: [
            //
            BlocListener<MarketTabBloc, MarketTabState>(
                bloc: MarketTabBlocController().marketTabBloc,
                listener: (BuildContext context, MarketTabState state) {
                  if (state is ChangeTabDone) {
                    setState(() {
                      widget.stock = state.stock;
                    });
                    getStockStart();
                  }
                },
                child: SizedBox()),
            //
            BlocListener<MarketTabBloc, MarketTabState>(
                bloc: signalBloc,
                listener: (context, state) {
                  if (state is MessageMI) {
                    Stock stock = state.stock;
                    StockChangeState stockState = StockChangeState();
                    if (widget.stock!.indexCode == stock.indexCode) {
                      stockState.indexValue =
                          widget.stock!.indexValue != stock.indexValue;
                      stockState.change = widget.stock!.change != stock.change;
                      stockState.percent =
                          widget.stock!.percent != stock.percent;
                      stockState.ceiling =
                          widget.stock!.ceiling != stock.ceiling;
                      stockState.upVolume =
                          widget.stock!.upVolume != stock.upVolume;
                      stockState.unchangeVolume =
                          widget.stock!.unchangeVolume != stock.unchangeVolume;
                      stockState.downVolume =
                          widget.stock!.downVolume != stock.downVolume;
                      stockState.floor = widget.stock!.floor != stock.floor;
                      stockState.totalShare =
                          widget.stock!.totalShare != stock.totalShare;
                      stockState.totalValue =
                          widget.stock!.totalValue != stock.totalValue;
                      stockState.ptShare =
                          widget.stock!.ptShare != stock.ptShare;
                      stockState.ptValue =
                          widget.stock!.ptValue != stock.ptValue;
                      stockState.tradeDate =
                          widget.stock!.tradeDate != stock.tradeDate;
                      stockState.priorIndex =
                          widget.stock!.priorIndex != stock.priorIndex;
                      stockState.totalTrade =
                          widget.stock!.totalTrade != stock.totalTrade;
                      stockState.foreignBuy =
                          widget.stock!.foreignBuy != stock.foreignBuy;
                      stockState.foreignSell =
                          widget.stock!.foreignSell != stock.foreignSell;
                      stockState.openIndex =
                          widget.stock!.openIndex != stock.openIndex;
                      stockState.highValue =
                          widget.stock!.highValue != stock.highValue;
                      stockState.lowValue =
                          widget.stock!.lowValue != stock.lowValue;
                      stockState.sequence =
                          widget.stock!.sequence != stock.sequence;
                      setState(() {
                        widget.stock!.isUp =
                            widget.stock!.indexValue == stock.indexValue
                                ? 0
                                : widget.stock!.indexValue! > stock.indexValue!
                                    ? -1
                                    : 1;
                        widget.stock!.indexValue = stock.indexValue;
                        widget.stock!.change = stock.change;
                        widget.stock!.percent = stock.percent;
                        widget.stock!.ceiling = stock.ceiling;
                        widget.stock!.upVolume = stock.upVolume;
                        widget.stock!.unchangeVolume = stock.unchangeVolume;
                        widget.stock!.downVolume = stock.downVolume;
                        widget.stock!.floor = stock.floor;
                        widget.stock!.totalShare = stock.totalShare;
                        widget.stock!.totalValue = stock.totalValue;
                        widget.stock!.ptShare = stock.ptShare;
                        widget.stock!.ptValue = stock.ptValue;
                        widget.stock!.tradeDate = stock.tradeDate;
                        widget.stock!.priorIndex = stock.priorIndex;
                        widget.stock!.totalTrade = stock.totalTrade;
                        widget.stock!.foreignBuy = stock.foreignBuy;
                        widget.stock!.foreignSell = stock.foreignSell;
                        widget.stock!.openIndex = stock.openIndex;
                        widget.stock!.highValue = stock.highValue;
                        widget.stock!.lowValue = stock.lowValue;
                        widget.stock!.sequence = stock.sequence;
                        _stockChangeState = stockState;
                      });

                      Timer(Duration(milliseconds: 300), () {
                        setState(() {
                          widget.stock!.isUp = 0;
                          _stockChangeState = StockChangeState();
                        });
                      });
                    }
                    print("had change");

                    getStockStart();

                    // setState(() {
                    //   lstStock;
                    // });
                  }
                },
                child: SizedBox()),
            //
            Expanded(
              child: TabBarView(
                children: <Widget>[
                  ListView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                        child: SizedBox(
                          height: GetSize().getHeight(context) / 10,
                          child: Row(
                            children: [
                              CustomColumnText(
                                title1: LocaleKeys.open.tr(),
                                value1: stockExchange.openPrice.toString(),
                                valueChange1: _stockChangeState.openIndex,
                                title2: LocaleKeys.high.tr(),
                                value2: stockExchange.highPrice.toString(),
                                valueChange2: _stockChangeState.highValue,
                                title3: LocaleKeys.low.tr(),
                                value3: stockExchange.lowPrice.toString(),
                                valueChange3: _stockChangeState.lowValue,
                                typevalue1: getTextStockExchangeType(
                                    widget.stock!.priorIndex!,
                                    stockExchange.openPrice),
                                typevalue2: getTextStockExchangeType(
                                    widget.stock!.priorIndex!,
                                    stockExchange.highPrice),
                                typevalue3: getTextStockExchangeType(
                                    widget.stock!.priorIndex!,
                                    stockExchange.lowPrice),
                              ),
                              Container(
                                  margin: const EdgeInsets.all(10),
                                  width: 1,
                                  height: double.infinity,
                                  color: ColorConstants.grey6MBKED),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomTextStockExchange(
                                          text: LocaleKeys.status.tr(),
                                        ),
                                        CustomTextStockExchange(
                                          text: getTextMarketStatus(
                                              widget.stock!.marketStatus,
                                              widget.stock!.market),
                                          textStockExchangeType:
                                              TextStockExchangeType.WHITE,
                                        )
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.arrow_upward_outlined,
                                              color: Colors.green,
                                              size: 18,
                                            ),
                                            CustomTextStockExchange(
                                              text: stockExchange.advance
                                                  .toString(),
                                              textStockExchangeType:
                                                  TextStockExchangeType.WHITE,
                                            )
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.arrow_downward_rounded,
                                              color: Colors.red,
                                              size: 18,
                                            ),
                                            CustomTextStockExchange(
                                              text: stockExchange.decline
                                                  .toString(),
                                              textStockExchangeType:
                                                  TextStockExchangeType.WHITE,
                                            )
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.horizontal_rule_rounded,
                                              color: Color(0xFFEEC945),
                                              size: 18,
                                            ),
                                            CustomTextStockExchange(
                                              text: stockExchange.nochange
                                                  .toString(),
                                              textStockExchangeType:
                                                  TextStockExchangeType.WHITE,
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            AutoSizeText(
                                              "CE ",
                                              maxFontSize: 16,
                                              minFontSize: 14,
                                              style: GlobalStyles.boldStyle
                                                  .copyWith(
                                                color: const Color(0xFF8214DD),
                                              ),
                                            ),
                                            CustomTextStockExchange(
                                              text: stockExchange.ce.toString(),
                                              textStockExchangeType:
                                                  TextStockExchangeType.WHITE,
                                              isChangeColor:
                                                  _stockChangeState.ceiling,
                                            )
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            AutoSizeText(
                                              "FL ",
                                              maxFontSize: 16,
                                              minFontSize: 14,
                                              style: GlobalStyles.boldStyle
                                                  .copyWith(
                                                color: const Color(0xFF0ACAE4),
                                              ),
                                            ),
                                            CustomTextStockExchange(
                                              text: stockExchange.fl.toString(),
                                              textStockExchangeType:
                                                  TextStockExchangeType.WHITE,
                                              isChangeColor:
                                                  _stockChangeState.floor,
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                        child: SizedBox(
                          height: GetSize().getHeight(context) / 10,
                          child: Row(
                            children: [
                              CustomColumnText(
                                  title1: LocaleKeys.val.tr(),
                                  value1: stockExchange.val.kMBGenerator(),
                                  valueChange1: false,
                                  title2: LocaleKeys.ptVal.tr(),
                                  value2: stockExchange.ptVal.kMBGenerator(),
                                  valueChange2: _stockChangeState.ptValue,
                                  title3: LocaleKeys.fBuy.tr(),
                                  value3: stockExchange.fBuy.kMBGenerator(),
                                  valueChange3: _stockChangeState.foreignBuy,
                                  typevalue1: TextStockExchangeType.WHITE,
                                  typevalue2: TextStockExchangeType.WHITE,
                                  typevalue3: TextStockExchangeType.WHITE),
                              Container(
                                  margin: const EdgeInsets.all(20),
                                  width: 1,
                                  height: double.infinity,
                                  color: ColorConstants.grey6MBKED),
                              CustomColumnText(
                                  title1: LocaleKeys.vol.tr(),
                                  value1: stockExchange.vol.kMBGenerator(),
                                  valueChange1: false,
                                  title2: LocaleKeys.ptVol.tr(),
                                  value2: stockExchange.ptVol.kMBGenerator(),
                                  valueChange2: _stockChangeState.ptShare,
                                  title3: LocaleKeys.fSell.tr(),
                                  value3: stockExchange.fSell.kMBGenerator(),
                                  valueChange3: _stockChangeState.foreignSell,
                                  typevalue1: TextStockExchangeType.WHITE,
                                  typevalue2: TextStockExchangeType.WHITE,
                                  typevalue3: TextStockExchangeType.WHITE),
                            ],
                          ),
                        ),
                      ),

                      CustomButtonTime(onTap: (index) {
                        chartDataStockMarketBloc
                            .emit(ChartDataStockMarketInitial());
                        DateTime now = DateTime.now();

                        // DateTime dt5 =
                        //     DateTime.now().subtract(Duration(days: 90));
                        // //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                        // chartDataStockMarketBloc.add(GetDataChartStock(
                        //     fromDate: formatDateTime(dt5),
                        //     toDate: formatDateTime(now),
                        //     market: widget.market!.market));
                        switch (index) {
                          case 1:
                            {
                              DateTime dt5 =
                                  DateTime.now().subtract(Duration(days: 30));
                              // //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                              chartDataStockMarketBloc.add(GetDataChartStock(
                                  fromDate: formatDateTime(dt5),
                                  toDate: formatDateTime(now),
                                  market: widget.market!.market));
                            }
                            break;

                          case 2:
                            {
                              DateTime dt5 =
                                  DateTime.now().subtract(Duration(days: 90));
                              // //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                              chartDataStockMarketBloc.add(GetDataChartStock(
                                  fromDate: formatDateTime(dt5),
                                  toDate: formatDateTime(now),
                                  market: widget.market!.market));
                            }
                            break;
                          case 3:
                            {
                              DateTime dt5 =
                                  DateTime(now.year, now.month - 6, now.day);
                              //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                              chartDataStockMarketBloc.add(GetDataChartStock(
                                  fromDate: formatDateTime(dt5),
                                  toDate: formatDateTime(now),
                                  market: widget.market!.market));
                            }
                            break;
                          case 4:
                            {
                              {
                                DateTime dt5 =
                                    DateTime(now.year - 1, now.month, now.day);
                                //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                                chartDataStockMarketBloc.add(GetDataChartStock(
                                    fromDate: formatDateTime(dt5),
                                    toDate: formatDateTime(now),
                                    market: widget.market!.market));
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
                              chartDataStockMarketBloc.add(GetDataChartStock(
                                  fromDate: formatDateTime(dt5),
                                  toDate: formatDateTime(now),
                                  market: widget.market!.market));
                            }
                            ;
                            break;
                          default:
                            {
                              DateTime dt5 =
                                  DateTime.now().subtract(Duration(days: 30));
                              //   DateTimeAxis(majorGridLines: const MajorGridLines(width: 0)),
                              chartDataStockMarketBloc.add(GetDataChartStock(
                                  fromDate: formatDateTime(dt5),
                                  toDate: formatDateTime(now),
                                  market: widget.market!.market));
                            }
                        }
                        setState(() {
                          tabChart = index;
                        });
                      }),
                      SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      if (tabChart != 0) ...[
                        SwithcChart(onTap: (index) {
                          chartIndex = index;
                          setState(() {
                            chartIndex;
                          });
                        }),
                      ], // SizedBox(
                      //   height: 30,
                      // ),
                      // ignore: prefer_const_constructors
                      if (tabChart == 0) ...[
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: ChartLineColumnRef(
                            listResolution: widget.resolution ?? [],
                            priorIndex: widget.stock!.priorIndex!,
                          ),
                        ),
                      ],
                      if (tabChart != 0) ...[
                        BlocBuilder<ChartDataStockMarketBloc,
                                ChartDataStockMarketState>(
                            bloc: chartDataStockMarketBloc,
                            builder: (BuildContext context,
                                ChartDataStockMarketState state) {
                              print("abcccc: " + state.toString());
                              if (state is GetDataChartStockError) {
                                print("error: " + state.message.toString());
                              }
                              if (state is GetDataChartStockDone) {
                                return Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: GetChartStockProvider(
                                    listDataChartStockModel:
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
                        // BlocListener<ChartDataSymbolMarketBloc, ChartDataSymbolMarketState>(
                        //   bloc: chartDataMarketBloc,
                        //   listener:
                        //       (BuildContext context, ChartDataSymbolMarketState state) {
                        //     if (state is GetDataChartDone) {
                        //       listDataChartModel = state.listDataChartModel;
                        //       getStockStart();
                        //     }
                        //   },
                        //   child: Padding(
                        //     padding: const EdgeInsets.all(10),
                        //     child: Chartss(
                        //       listDataChartModel: listDataChartModel,
                        //       // listResolution: widget.resolution ?? [],
                        //       // priorIndex: widget.stock!.priorIndex!,
                        //     ),
                        //   ),
                        // ),
                      ],
                    ],
                  ),
                  Center(
                    child: DataGridRowStock(
                      listSymbol: '', priceboardBloc: priceboardBloc,
                      // marketName: stockExchange.name,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  titleAppar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AutoSizeText(
          stockExchange.name,
          maxFontSize: 24,
          minFontSize: 20,
          style: GlobalStyles.boldStyle.copyWith(
            color: Theme.of(context).primaryColorDark,
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            AutoSizeText(
              textAlign: TextAlign.end,
              stockExchange.denominations.toString(),
              maxFontSize: 24,
              minFontSize: 20,
              style: GlobalStyles.boldStyle.copyWith(
                color: Colors.red,
              ),
            ),
            AutoSizeText(
              stockExchange.reductionPrice.toString(),
              textAlign: TextAlign.end,
              maxFontSize: 16,
              minFontSize: 12,
              style: GlobalStyles.boldStyle.copyWith(
                color: Colors.red,
              ),
            ),
            AutoSizeText(
              stockExchange.reductionRate.toString(),
              textAlign: TextAlign.end,
              maxFontSize: 16,
              minFontSize: 12,
              style: GlobalStyles.boldStyle.copyWith(
                color: Colors.red,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
