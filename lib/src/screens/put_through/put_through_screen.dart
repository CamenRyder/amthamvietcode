import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinbox/flutter_spinbox.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/screens/put_through/widget/custom_swicth.dart';
import 'package:msvn/src/screens/put_through/widget/textfiel_search.dart';
import 'package:msvn/src/screens/share_detail/widget/best_ba.dart';
import 'package:msvn/src/screens/share_detail/widget/doubleButton.dart';
import 'package:msvn/src/screens/stock_exchange/widget/custom_text.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/modules/index_getIndex/bloc/index_getIndexes/index_getIndexes_event.dart';
import 'package:shared/modules/order_book/bloc/order_book/order_book_bloc_public.dart';
import 'package:shared/modules/place_order/bloc/place_order/place_order_bloc_public.dart';
import 'package:shared/modules/place_order/model/cash_balance_model.dart';
import 'package:shared/modules/place_order/model/stock_ballance_model.dart';
import 'package:shared/modules/place_order/model/stock_information_model.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';

// ignore: must_be_immutable
class PutThroughScreen extends StatefulWidget {
  String stockSymbol;
  PriceboardItemModel? priceboardItemModel;
  StockOrderType? index;
  PlaceOrderBloc placeOrderBloc;
  double? volumn;
  double? price;
  String? market;
  CashBalanceRespone? cashBalanceRespone;
  StockInformationResponse? stockInformationResponse;
  int? id;

  PutThroughScreen(
      {super.key,
      required this.stockSymbol,
      required this.placeOrderBloc,
      this.priceboardItemModel,
      this.volumn,
      this.price,
      this.cashBalanceRespone,
      this.stockInformationResponse,
      this.id,
      this.market,
      this.index});

  @override
  State<PutThroughScreen> createState() {
    return _PutThroughScreenState(stockSymbol: stockSymbol);
  }
}

class _PutThroughScreenState extends State<PutThroughScreen> {
  String stockSymbol;
  _PutThroughScreenState({required this.stockSymbol});
  double price = 0;
  double volum = 0;
  double min = 0;
  double max = 0;
  double total = 0;
  String market = "";
  int indexStock = 0;
  bool? active;
  int select = 0;
  int selectPerice = 0;
  bool iShow = false;
  final CarouselSliderController _controller = CarouselSliderController();
  int _current = 0;
  TextEditingController? textEditingController = new TextEditingController();
  late OrderBookBloc orderBookBloc;
  late IndexGetIndexesBloc indexesBloc;
  StockBalanceResponse? stockBalanceResponse;
  List<PullDownMenuItem> listConPrice = [];

  List<PullDownMenuItem> listPriceText = [];
  @override
  void initState() {
    // TODO: implement initStatef
    super.initState();
    getOrderType();
    getPriceText();
    indexesBloc = IndexGetIndexesController().indexesBloc;
    if (widget.index == StockOrderType.REPAIR) {
      volum = widget.volumn!;
      price = widget.price!;
    }

    orderBookBloc = OrderBookController().oderBookBloc;
    // print("priorClose: " +
    //     widget.stockInformationResponse!.result!.priorClose.toString());
  }

  getPrice(StockInformationResponse? stockInformationResponse) {
    try {
      price =
          double.parse(stockInformationResponse!.result!.priorClose.toString());
      min =
          double.parse(stockInformationResponse.result!.floorPrice.toString());
      max = double.parse(
          stockInformationResponse.result!.ceilingPrice.toString());
    } catch (e) {
      price = 0;
      min = 0;
      max = 0;
    }
  }

  getOrderType() {
    listConPrice.clear();
    listConPrice = [
      PullDownMenuItem.selectable(
        title: "Inside MSVN",
        selected: select == 0 ? true : false,
        onTap: () async {
          setState(() {
            select = 0;
          });

          getOrderType();
        },
      ),
      PullDownMenuItem.selectable(
        title: "Outside MSVN",
        selected: select == 1 ? true : false,
        onTap: () async {
          setState(() {
            select = 1;
          });

          getOrderType();
        },
      ),
      PullDownMenuItem.selectable(
        title: "Advertisement",
        selected: select == 2 ? true : false,
        onTap: () async {
          setState(() {
            select = 2;
          });

          getOrderType();
        },
      ),
    ];
  }

  getPriceText() {
    listPriceText.clear();
    listPriceText = [
      PullDownMenuItem.selectable(
        title: "From ref to ceiling",
        selected: selectPerice == 0 ? true : false,
        onTap: () async {
          setState(() {
            selectPerice = 0;
          });

          getPriceText();
        },
      ),
      PullDownMenuItem.selectable(
        title: "From floor to ref",
        selected: selectPerice == 1 ? true : false,
        onTap: () async {
          setState(() {
            selectPerice = 1;
          });

          getPriceText();
        },
      ),
      PullDownMenuItem.selectable(
        title: "From floor to ceiling",
        selected: selectPerice == 2 ? true : false,
        onTap: () async {
          setState(() {
            selectPerice = 2;
          });

          getPriceText();
        },
      ),
      PullDownMenuItem.selectable(
        title: "Fix price",
        selected: selectPerice == 3 ? true : false,
        onTap: () async {
          setState(() {
            selectPerice = 3;
          });

          getPriceText();
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PlaceOrderBloc, PlaceOrderState>(
      bloc: widget.placeOrderBloc,
      listener: (context, state) {
        if (state is GetStarted) {
          // cashBalanceRespone=null;stockInformationResponse=null;priceboardItemModel=null;
        } else if (state is GetAllDone) {
          market = state.stockInformationResponse == null
              ? ""
              : state.stockInformationResponse!.result == null
                  ? ""
                  : state.stockInformationResponse!.result!.market ?? "";
          getOrderType();
          widget.placeOrderBloc.add(GetIndexStock(indexList: [
            listMarketModel[getStockWithName(market)].marketCode
          ]));
          getPrice(state.stockInformationResponse);
          // print("state11: " +
          //     state.cashBalanceRespone!.result!.purchasePower.toString());
          indexesBloc.add(GetIndexGetIndexes(indexList: [
            listMarketModel[getStockWithName(market)].marketCode
          ]));
        } else if (state is GetStockInformationDone) {
          /*widget.placeOrderBloc.add(GetIndexStock(indexList: [
            listMarketModel[getStockWithName(market)].marketCode
          ]));
          market = state.stockInformationResponse == null
              ? ""
              : state.stockInformationResponse!.result == null
                  ? ""
                  : state.stockInformationResponse!.result!.market ?? "";
          indexStock = getStockWithName(market);
          getOrderType();

          getPrice(state.stockInformationResponse);*/ //Hien commented: 22/Aug/2025
        } else if (state is GetCashBalanceDone) {
          widget.placeOrderBloc.add(GetIndexStock(indexList: [
            listMarketModel[getStockWithName(market)].marketCode
          ]));
          setState(() {
            widget.cashBalanceRespone = state.cashBalanceRespone;
          });

          widget.placeOrderBloc.emit(GetStarted());
        } else if (state is GetStockBalanceDone) {
          widget.placeOrderBloc.add(GetIndexStock(indexList: [
            listMarketModel[getStockWithName(market)].marketCode
          ]));
          stockBalanceResponse = state.stockBalanceResponce;
        }
        if (state is IndexGetStockDone) {
          for (int i = 0; i < state.indexeses.stockes!.length; i++) {
            print(state.indexeses.stockes![i].webTradingStatus);
            if (state.indexeses.stockes![i].webTradingStatus == "N") {
              active = false;
            } else {
              active = true;
            }
          }
        } else {
          print("duyyyy: " + state.toString());
        }
        print("GetIndex_GetIndexes11" +
            listMarketModel[getStockWithName(market)].marketCode);
      },
      child: Scaffold(
        appBar: AppBar(
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_rounded,
                size: 20,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            title: AutoSizeText(LocaleKeys.put_through.tr(),
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().white1MBKE, fontSize: bigSize)),
            actions: widget.index != StockOrderType.REPAIR
                ? [
                    Padding(
                      padding: EdgeInsets.all(10.0),
                      child: CustomSwicth(
                        index: widget.index,
                        onTap: () {
                          if (widget.index == StockOrderType.BUY) {
                            widget.index = StockOrderType.SELL;
                            widget.placeOrderBloc.add(PlaceOrderGetStockBalance(
                                accountNo:
                                    subAccoutList[selectPartTime].accountNo!,
                                symbol: stockSymbol));
                          } else {
                            widget.index = StockOrderType.BUY;
                          }

                          setState(() {
                            widget.index;
                          });
                        },
                      ),
                    )
                  ]
                : null),
        body: CustomScrollView(
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  SizedBox(
                    height: 10,
                  ),
                  _accountNumber(),
                  _stockCode(),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                  height: GetSize().getHeight(context) * 1 / 6,
                  width: GetSize().getWidth(context),
                  child: Column(
                    children: [
                      Container(
                        height: GetSize().getHeight(context) * 1 / 6 - 6,
                        width: GetSize().getWidth(context),
                        padding: EdgeInsets.fromLTRB(15, 0, 15, 0),
                        child: _pageCarousel([
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                width: GetSize().getWidth(context) / 3,
                                padding: const EdgeInsets.only(right: 10.0),
                                child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          CustomTextStockExchange(
                                            text: LocaleKeys.ceiling.tr(),
                                          ),
                                          CustomTextStockExchange(
                                            text: widget.stockInformationResponse ==
                                                        null ||
                                                    widget.stockInformationResponse!
                                                            .result ==
                                                        null
                                                ? "-"
                                                : widget
                                                    .stockInformationResponse!
                                                    .result!
                                                    .ceilingPrice
                                                    .toString(),
                                            style: GlobalStyles.boldStyle
                                                .copyWith(
                                                    color: ColorConstants()
                                                        .floorColor),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          CustomTextStockExchange(
                                              text: LocaleKeys.floor.tr()),
                                          CustomTextStockExchange(
                                            text: widget.stockInformationResponse ==
                                                        null ||
                                                    widget.stockInformationResponse!
                                                            .result ==
                                                        null
                                                ? "-"
                                                : widget
                                                    .stockInformationResponse!
                                                    .result!
                                                    .floorPrice
                                                    .toString(),
                                            style: GlobalStyles.boldStyle
                                                .copyWith(
                                                    color: ColorConstants()
                                                        .ceilingColor),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          CustomTextStockExchange(
                                              text: LocaleKeys.ref.tr()),
                                          CustomTextStockExchange(
                                            text: widget.priceboardItemModel ==
                                                        null ||
                                                    widget.priceboardItemModel!
                                                            .floorPrice ==
                                                        null
                                                ? "-"
                                                : double.parse((widget
                                                                .priceboardItemModel!
                                                                .floorPrice! /
                                                            1000)
                                                        .toString())
                                                    .toStringAsFixed(2),
                                            style: GlobalStyles.boldStyle
                                                .copyWith(
                                                    color: ColorConstants()
                                                        .yellow1MBKE),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          CustomTextStockExchange(
                                              text: LocaleKeys.last.tr()),
                                          CustomTextStockExchange(
                                            text: widget.stockInformationResponse ==
                                                        null ||
                                                    widget.stockInformationResponse!
                                                            .result ==
                                                        null
                                                ? "-"
                                                : widget
                                                    .stockInformationResponse!
                                                    .result!
                                                    .priorClose
                                                    .toString(),
                                            style: GlobalStyles.boldStyle
                                                .copyWith(
                                                    color: ColorConstants()
                                                        .yellow1MBKE),
                                          ),
                                        ],
                                      ),
                                    ]),
                              ),
                              Expanded(
                                child: Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: widget.index != StockOrderType.SELL
                                        ? Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    CustomTextStockExchange(
                                                      text: LocaleKeys
                                                          .buy_Credit
                                                          .tr(),
                                                    ),
                                                    CustomTextStockExchange(
                                                      text: widget.cashBalanceRespone ==
                                                                  null ||
                                                              widget.cashBalanceRespone!
                                                                      .result ==
                                                                  null
                                                          ? "-"
                                                          : nf.format((widget
                                                              .cashBalanceRespone!
                                                              .result!
                                                              .purchasePower)),
                                                      style: GlobalStyles
                                                          .boldStyle
                                                          .copyWith(
                                                              color: ColorConstants()
                                                                  .floorColor),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    CustomTextStockExchange(
                                                        text: LocaleKeys.limited
                                                            .tr()),
                                                    CustomTextStockExchange(
                                                      text: widget.cashBalanceRespone ==
                                                                  null ||
                                                              widget.cashBalanceRespone!
                                                                      .result ==
                                                                  null
                                                          ? "-"
                                                          : widget
                                                              .cashBalanceRespone!
                                                              .result!
                                                              .creditLimit
                                                              .toString(),
                                                      style: GlobalStyles
                                                          .boldStyle
                                                          .copyWith(
                                                              color: ColorConstants()
                                                                  .ceilingColor),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    CustomTextStockExchange(
                                                        text: LocaleKeys
                                                                .marginRatio
                                                                .tr() +
                                                            " ${widget.stockSymbol}"),
                                                    CustomTextStockExchange(
                                                      text: widget.cashBalanceRespone ==
                                                                  null ||
                                                              widget.cashBalanceRespone!
                                                                      .result ==
                                                                  null
                                                          ? ""
                                                          : widget
                                                              .cashBalanceRespone!
                                                              .result!
                                                              .marginRatio
                                                              .toString(),
                                                      style: GlobalStyles
                                                          .boldStyle
                                                          .copyWith(
                                                              color: ColorConstants()
                                                                  .yellow1MBKE),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    CustomTextStockExchange(
                                                        text: LocaleKeys
                                                            .volume_Can_Buy
                                                            .tr()),
                                                    CustomTextStockExchange(
                                                      text: widget.cashBalanceRespone ==
                                                                  null ||
                                                              widget.cashBalanceRespone!
                                                                      .result ==
                                                                  null
                                                          ? "-"
                                                          : widget
                                                              .cashBalanceRespone!
                                                              .result!
                                                              .avaiVolume
                                                              .toString(),
                                                      style: GlobalStyles
                                                          .boldStyle
                                                          .copyWith(
                                                              color: ColorConstants()
                                                                  .yellow1MBKE),
                                                    ),
                                                  ],
                                                ),
                                              ])
                                        : Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    CustomTextStockExchange(
                                                      text: "CK".tr(),
                                                    ),
                                                    CustomTextStockExchange(
                                                      text: widget.cashBalanceRespone ==
                                                                  null ||
                                                              widget.cashBalanceRespone!
                                                                      .result ==
                                                                  null
                                                          ? "-"
                                                          : nf.format((widget
                                                              .cashBalanceRespone!
                                                              .result!
                                                              .purchasePower)),
                                                      style: GlobalStyles
                                                          .boldStyle
                                                          .copyWith(
                                                              color: ColorConstants()
                                                                  .floorColor),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    CustomTextStockExchange(
                                                        text: ''),
                                                    CustomTextStockExchange(
                                                      text: '',
                                                      style: GlobalStyles
                                                          .boldStyle
                                                          .copyWith(
                                                              color: ColorConstants()
                                                                  .ceilingColor),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    CustomTextStockExchange(
                                                        text: ''),
                                                    CustomTextStockExchange(
                                                      text: '',
                                                      style: GlobalStyles
                                                          .boldStyle
                                                          .copyWith(
                                                              color: ColorConstants()
                                                                  .yellow1MBKE),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    CustomTextStockExchange(
                                                        text: ''),
                                                    CustomTextStockExchange(
                                                      text: '',
                                                      style: GlobalStyles
                                                          .boldStyle
                                                          .copyWith(
                                                              color: ColorConstants()
                                                                  .yellow1MBKE),
                                                    ),
                                                  ],
                                                ),
                                              ])),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: GetSize().getHeight(context) * 1 / 6,
                            width: GetSize().getWidth(context),
                            child: Center(
                              child: BestBA(
                                onTap: (_price, _stockType) {},
                                priceboardItemModel: widget.priceboardItemModel,
                                placeOrderBloc: widget.placeOrderBloc,
                                stockSymbol: widget.stockSymbol,
                              ),
                            ),
                          ),
                        ]),
                      ),
                      _indexCarousel([
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 10.0),
                              child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomTextStockExchange(
                                          text: LocaleKeys.ceiling.tr(),
                                        ),
                                        CustomTextStockExchange(
                                          text: widget.stockInformationResponse ==
                                                      null ||
                                                  widget.stockInformationResponse!
                                                          .result ==
                                                      null
                                              ? "-"
                                              : widget.stockInformationResponse!
                                                  .result!.ceilingPrice
                                                  .toString(),
                                          style: GlobalStyles.boldStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .floorColor),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomTextStockExchange(
                                            text: LocaleKeys.floor.tr()),
                                        CustomTextStockExchange(
                                          text: widget.stockInformationResponse ==
                                                      null ||
                                                  widget.stockInformationResponse!
                                                          .result ==
                                                      null
                                              ? "-"
                                              : widget.stockInformationResponse!
                                                  .result!.floorPrice
                                                  .toString(),
                                          style: GlobalStyles.boldStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .ceilingColor),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomTextStockExchange(
                                            text: LocaleKeys.ref.tr()),
                                        CustomTextStockExchange(
                                          text: widget.priceboardItemModel ==
                                                      null ||
                                                  widget.priceboardItemModel! ==
                                                      null
                                              ? "-"
                                              : double.parse(
                                                      (widget.priceboardItemModel!
                                                                  .floorPrice! /
                                                              1000)
                                                          .toString())
                                                  .toStringAsFixed(2),
                                          style: GlobalStyles.boldStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .yellow1MBKE),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomTextStockExchange(
                                            text: LocaleKeys.last.tr()),
                                        CustomTextStockExchange(
                                          text: widget.stockInformationResponse ==
                                                      null ||
                                                  widget.stockInformationResponse!
                                                          .result ==
                                                      null
                                              ? "-"
                                              : widget.stockInformationResponse!
                                                  .result!.priorClose
                                                  .toString(),
                                          style: GlobalStyles.boldStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .yellow1MBKE),
                                        ),
                                      ],
                                    ),
                                  ]),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomTextStockExchange(
                                          text: "CK khả dụng",
                                        ),
                                        CustomTextStockExchange(
                                          text: stockBalanceResponse != null
                                              ? stockBalanceResponse!.result !=
                                                      null
                                                  ? stockBalanceResponse!
                                                      .result!.volCanSell!
                                                      .toString()
                                                  : "-"
                                              : "-",
                                          style: GlobalStyles.boldStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .floorColor),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomTextStockExchange(
                                            text: LocaleKeys.limited.tr()),
                                        CustomTextStockExchange(
                                          text: widget.cashBalanceRespone ==
                                                      null ||
                                                  widget.cashBalanceRespone!
                                                          .result ==
                                                      null
                                              ? "-"
                                              : widget.cashBalanceRespone!
                                                  .result!.creditLimit
                                                  .toString(),
                                          style: GlobalStyles.boldStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .ceilingColor),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomTextStockExchange(
                                            text: LocaleKeys.marginRatio.tr() +
                                                " ${widget.stockSymbol}"),
                                        CustomTextStockExchange(
                                          text: widget.cashBalanceRespone ==
                                                      null ||
                                                  widget.cashBalanceRespone!
                                                          .result ==
                                                      null
                                              ? ""
                                              : widget.cashBalanceRespone!
                                                  .result!.marginRatio
                                                  .toString(),
                                          style: GlobalStyles.boldStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .yellow1MBKE),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomTextStockExchange(
                                            text:
                                                LocaleKeys.volume_Can_Buy.tr()),
                                        CustomTextStockExchange(
                                          text: widget.cashBalanceRespone ==
                                                      null ||
                                                  widget.cashBalanceRespone!
                                                          .result ==
                                                      null
                                              ? "-"
                                              : widget.cashBalanceRespone!
                                                  .result!.avaiVolume
                                                  .toString(),
                                          style: GlobalStyles.boldStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .yellow1MBKE),
                                        ),
                                      ],
                                    ),
                                  ]),
                            ),
                          ],
                        ),
                        Center(
                          child: BestBA(
                            onTap: (_price, _stockType) {},
                            stockSymbol: widget.stockSymbol,
                            priceboardItemModel: widget.priceboardItemModel,
                            placeOrderBloc: widget.placeOrderBloc,
                          ),
                        ),
                      ])
                    ],
                  )),
            ),
            SliverList(
              delegate: SliverChildListDelegate([
                _orderType(),
                if (select == 0) ...[
                  _price(),
                  _volume(),
                  _partnerAccount(),
                  _note(),
                ] else if (select == 1) ...[
                  _price(),
                  _volume(),
                  _companyCode(),
                  _note()
                ] else if (select == 2) ...[
                  _priceAdvertisement(),
                  _note()
                ],

                _total(),
                // Padding(
                //     padding: EdgeInsets.all(15),
                //     child: AutoSizeText(
                //       LocaleKeys.group_Order.tr(),
                //       maxFontSize: 18,
                //       minFontSize: 14,
                //       style: GlobalStyles.boldStyle
                //           .copyWith(color: ColorConstants().white1MBKE),
                //     )),
                // Padding(
                //   padding: EdgeInsets.all(15),
                //   child: AutoSizeText(
                //     active != null
                //         ? active!
                //             ? "• HNX, ready to receive night order: Buy"
                //             : "• HNX, ready to receive night order: Night"
                //         : "null",
                //     maxFontSize: 18,
                //     minFontSize: 14,
                //     style: GlobalStyles.boldStyle
                //         .copyWith(color: ColorConstants().yellow2MBKE),
                //   ),
                // ),

                _buttonEvent()
              ]),
            )
          ],
        ),
      ),
    );
  }

  _accountNumber() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: GetSize().getWidth(context) / 3,
            child: AutoSizeText("Số tài khoản",
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE)),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(left: 5, right: 5),
              height: 35,
              width: 200,
              decoration: BoxDecoration(
                color: ColorConstants.grey1MBKED.withOpacity(0.2),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: ChangeAccout(
                onChange: (int i) {
                  selectPartTime = i;
                  widget.placeOrderBloc.add(PlaceOrderGetCashBalance(
                      symbol: widget.stockSymbol,
                      accountNo: subAccoutList[i].accountNo!,
                      price: price));
                },
                placeOrderBloc: widget.placeOrderBloc,
                sympo: widget.stockSymbol,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _stockCode() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: GetSize().getWidth(context) / 3,
            child: AutoSizeText("Mã chứng khoán",
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE)),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(left: 5, right: 5),
              height: 35,
              width: 200,
              decoration: BoxDecoration(
                color: ColorConstants.grey1MBKED.withOpacity(0.2),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: TextFieldSearch(
                placeOrderBloc: widget.placeOrderBloc,
                stockSymbol: stockSymbol,
                itemSubmitted: (String item) {
                  setState(() {
                    stockSymbol = item;
                  });
                  widget.placeOrderBloc.add(PlaceOrderGetAll(
                      symbol: item,
                      accountNo: subAccoutList[selectPartTime].accountNo!,
                      price: price));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _indexCarousel(List<Widget> _listCarousel) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _listCarousel.asMap().entries.map((entry) {
        return GestureDetector(
          onTap: () => _controller.animateToPage(entry.key),
          child: Container(
            width: 6.0,
            height: 6.0,
            margin: EdgeInsets.symmetric(vertical: 0.0, horizontal: 4.0),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black)
                    .withOpacity(_current == entry.key ? 0.9 : 0.4)),
          ),
        );
      }).toList(),
    );
  }

  Widget _pageCarousel(List<Widget> _listCarousel) {
    return CarouselSlider(
        carouselController: _controller,
        options: CarouselOptions(
            // height: height,
            viewportFraction: 1.0,
            enlargeCenterPage: false,
            // autoPlay: false,
            onPageChanged: (index, reason) {
              setState(() {
                _current = index;
              });
            }),
        items: _listCarousel);
  }

  _orderType() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: GetSize().getWidth(context) / 3,
            child: AutoSizeText("Order type",
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey2MBKE)),
          ),
          Expanded(
            child: Container(
                padding: EdgeInsets.only(left: 5, right: 5),
                height: 35,
                // width: 200,
                decoration: BoxDecoration(
                  color: ColorConstants.grey1MBKED.withOpacity(0.2),
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                child: PullDownButton(
                  // widthConfiguration: PullDownMenuWidthConfiguration(
                  //     GetSize().getWidth(context) * 2 / 3 - 30),
                  itemBuilder: (context) => listConPrice,
                  position: PullDownMenuPosition.automatic,
                  buttonBuilder: (context, showMenu) => CupertinoButton(
                      onPressed: showMenu,
                      padding: EdgeInsets.zero,
                      child: Text(
                        listConPrice[select].title,
                        style: GlobalStyles.boldStyle
                            .copyWith(color: Colors.white),
                      )),
                )),
          ),
        ],
      ),
    );
  }

  _price() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: GetSize().getWidth(context) / 3,
            child: AutoSizeText("Price (x1000)",
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey2MBKE)),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(left: 5, right: 5),
              height: 35,
              width: 200,
              decoration: BoxDecoration(
                color: ColorConstants.grey1MBKED.withOpacity(0.2),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: SpinBox(
                decoration: InputDecoration(border: InputBorder.none),
                onChanged: (value) {
                  price = value;
                  widget.placeOrderBloc.add(PlaceOrderGetCashBalance(
                      symbol: stockSymbol,
                      accountNo: subAccoutList[selectPartTime].accountNo!,
                      price: value));
                },
                min: min,
                value: price,
                max: max,
                decimals: 2,
                step: 0.05,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _volume() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: GetSize().getWidth(context) / 3,
            child: AutoSizeText("Volume",
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey2MBKE)),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(left: 5, right: 5),
              height: 35,
              width: 200,
              decoration: BoxDecoration(
                color: ColorConstants.grey1MBKED.withOpacity(0.2),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: SpinBox(
                readOnly: stockSymbol == "" ? true : false,
                showButtons: stockSymbol == "" ? false : true,
                decoration: InputDecoration(border: InputBorder.none),
                onChanged: stockSymbol == ""
                    ? null
                    : (value) {
                        volum = value;
                        setState(() {
                          volum;
                        });
                      },
                // canChange: (value) {
                //   volum = value;
                //   setState(() {
                //     volum;
                //   });

                //   // print(volum);
                //   return true;
                // },
                max: double.infinity,
                min: 0,
                value: volum,
                decimals: 0,
                step: 100,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _partnerAccount() {
    return Container(
      padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: GetSize().getWidth(context) / 3,
            child: AutoSizeText("Partner account",
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey2MBKE)),
          ),
          Expanded(
              child: SizedBox(
            height: 40,
            child: TextFormField(
              // controller: textController,
              obscureText: false,
              decoration: InputDecoration(
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    style: BorderStyle.none,
                    color: Color(0x00FFFFFF),
                    width: 0,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    style: BorderStyle.none,
                    color: Color(0x00FFFFFF),
                    width: 0,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                errorBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    style: BorderStyle.none,
                    color: Color(0x00FFFFFF),
                    width: 0,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                focusedErrorBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    style: BorderStyle.none,
                    color: Color(0x00FFFFFF),
                    width: 0,
                  ),
                ),
                border: UnderlineInputBorder(
                  borderSide: BorderSide(
                    style: BorderStyle.none,
                    color: Color(0x00FFFFFF),
                    width: 0,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                filled: true,
                fillColor: ColorConstants.grey1MBKED.withOpacity(0.2),
              ),
              // style: FlutterFlowTheme.of(context).bodyText1,
              maxLines: null,
            ),
          )),
        ],
      ),
    );
  }

  _note() {
    return Container(
      padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: GetSize().getWidth(context) / 3,
            child: AutoSizeText("Note",
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey2MBKE)),
          ),
          Expanded(
              child: TextFormField(
            // controller: textController,
            obscureText: false,
            decoration: InputDecoration(
              // hintText: '[Some hint text...]',
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  style: BorderStyle.none,
                  color: Color(0x00FFFFFF),
                  width: 0,
                ),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  style: BorderStyle.none,
                  color: Color(0x00FFFFFF),
                  width: 0,
                ),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              errorBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  style: BorderStyle.none,
                  color: Color(0x00FFFFFF),
                  width: 0,
                ),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              focusedErrorBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  style: BorderStyle.none,
                  color: Color(0x00FFFFFF),
                  width: 0,
                ),
              ),
              border: UnderlineInputBorder(
                borderSide: BorderSide(
                  style: BorderStyle.none,
                  color: Color(0x00FFFFFF),
                  width: 0,
                ),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              // border: OutlineInputBorder(
              //   borderSide: BorderSide(
              //     color: Color(0x00FFFFFF),
              //     width: 1,
              //   ),
              //   borderRadius: BorderRadius.all(Radius.circular(5)),
              // ),
              // // hintStyle: FlutterFlowTheme.of(context).bodyText2,
              filled: true,
              fillColor: ColorConstants.grey1MBKED.withOpacity(0.2),
            ),
            // style: FlutterFlowTheme.of(context).bodyText1,
            maxLines: null,
            minLines: 4,
          )),
        ],
      ),
    );
  }

  _companyCode() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: GetSize().getWidth(context) / 3,
            child: AutoSizeText("Securities comapny’s member code",
                maxFontSize: 18,
                minFontSize: 14,
                overflow: TextOverflow.clip,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey2MBKE)),
          ),
          Expanded(
            child: Container(
                padding: EdgeInsets.only(left: 5, right: 5),
                constraints: BoxConstraints(
                  minHeight: 30,
                  maxHeight: 100,
                ),
                // width: 200,
                decoration: BoxDecoration(
                  color: ColorConstants.grey1MBKED.withOpacity(0.2),
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                child: PullDownButton(
                  // widthConfiguration: PullDownMenuWidthConfiguration(
                  //     GetSize().getWidth(context) * 2 / 3 - 30),
                  itemBuilder: (context) => [
                    PullDownMenuItem.selectable(
                      title: "001- CTCP chứng khoán Bảo Việt",
                      selected: select == 2 ? true : false,
                      onTap: () async {},
                    ),
                  ],
                  position: PullDownMenuPosition.automatic,
                  buttonBuilder: (context, showMenu) => CupertinoButton(
                      onPressed: showMenu,
                      padding: EdgeInsets.zero,
                      child: Text(
                        "001- CTCP chứng khoán Bảo Việt",
                        style: GlobalStyles.boldStyle
                            .copyWith(color: Colors.white),
                        overflow: TextOverflow.clip,
                        textAlign: TextAlign.center,
                      )),
                )),
          ),
        ],
      ),
    );
  }

  _priceAdvertisement() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: GetSize().getWidth(context) / 3,
            child: AutoSizeText("Securities comapny’s member code",
                maxFontSize: 18,
                minFontSize: 14,
                overflow: TextOverflow.clip,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey2MBKE)),
          ),
          Expanded(
            child: Container(
                padding: EdgeInsets.only(left: 5, right: 5),
                constraints: BoxConstraints(
                  minHeight: 30,
                  maxHeight: 100,
                ),
                // width: 200,
                decoration: BoxDecoration(
                  color: ColorConstants.grey1MBKED.withOpacity(0.2),
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                child: PullDownButton(
                  // widthConfiguration: PullDownMenuWidthConfiguration(
                  //     GetSize().getWidth(context) * 2 / 3 - 30),
                  itemBuilder: (context) => listPriceText,
                  position: PullDownMenuPosition.automatic,
                  buttonBuilder: (context, showMenu) => CupertinoButton(
                      onPressed: showMenu,
                      padding: EdgeInsets.zero,
                      child: Text(
                        listPriceText[selectPerice].title,
                        style: GlobalStyles.boldStyle
                            .copyWith(color: Colors.white),
                        overflow: TextOverflow.clip,
                        textAlign: TextAlign.center,
                      )),
                )),
          ),
        ],
      ),
    );
  }

  _total() {
    return Padding(
      padding: EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: GetSize().getWidth(context) / 3,
            child: AutoSizeText(LocaleKeys.TOTAL.tr(),
                maxFontSize: 24,
                minFontSize: 18,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey6MBKE)),
          ),
          Expanded(
            child: AutoSizeText(nf.format((price * volum * 1000)),
                textAlign: TextAlign.end,
                maxFontSize: 24,
                minFontSize: 18,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE)),
          ),
        ],
      ),
    );
  }

  _buttonEvent() {
    return BlocListener<OrderBookBloc, OrderBookState>(
      bloc: orderBookBloc,
      listener: (BuildContext context, OrderBookState state) {
        // if (state is NewOrderDone) {
        //   ShowToarCustom().showDone("Đã hoàn thành");
        //   showDoneDialog(
        //       context, subAccoutList[selectPartTime], stockSymbol, price, volum,
        //       () {
        //     Navigator.pop(context);
        //   });
        //   orderBookBloc.emit(NewOrderInitial());
        // } else if (state is NewOrderExpiredSessionId) {
        //   CustomDialogUtils.customDialog(
        //       context, "Lỗi!!!", "Đã quá hạn đăng nhập", () {});
        //   orderBookBloc.emit(NewOrderInitial());
        //   // ShowToarCustom().showError("Đã quá hạn đăng nhập");
        // } else if (state is NewOrderError) {
        //   ShowToarCustom()
        //       .showError("Error: " + getCodeECS(int.parse(state.message)));
        //   orderBookBloc.emit(NewOrderInitial());
        // } else if (state is ChangeOrderBookError) {
        //   ShowToarCustom()
        //       .showError("Error: " + getCodeECS(int.parse(state.message)));
        //   orderBookBloc.emit(OrderBookInitial());
        // } else if (state is ChangeOrderBookDone) {
        //   ShowToarCustom().showDone("Đã sửa thành công");
        // }
      },
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Opacity(
          opacity: volum == 0 ? 0.3 : 1,
          child: InkWell(
            onTap:
                //  volum == 0
                //     ? null
                //     :
                widget.index == StockOrderType.REPAIR
                    ? () {
                        // orderBookBloc.add(ChangeOrder(
                        //     accountNo: subAccoutList[selectPartTime].accountNo!,
                        //     side: 'B',
                        //     pin: "123456789",
                        //     id: widget.id.toString(),
                        //     newPrice: price.toString(),
                        //     newVolume: volum,
                        //     newSymbol: stockSymbol.toString()));
                      }
                    : () {
                        // orderBookBloc.add(ToDayNewOrder(
                        //   market: market,
                        //   accountNo: subAccoutList[selectPartTime].accountNo!,
                        //   price: price.toString(),
                        //   publishVol: volum.toString(),
                        //   secSymbol: stockSymbol.toString(),
                        //   side: 'B',
                        //   volume: volum.toStringAsFixed(0),
                        // ));
                        if (active == true) {
                          showDialogImportPin(
                              context,
                              widget.index,
                              subAccoutList[selectPartTime]
                                  .accountNo
                                  .toString(),
                              stockSymbol,
                              price,
                              volum,
                              "", (pin, savePin) {
                            placeOrderDoneDialog(
                                context,
                                subAccoutList[selectPartTime].toString(),
                                stockSymbol,
                                price,
                                volum,
                                widget.index, () {
                              Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  '/home',
                                  arguments: [2, 0],
                                  (route) => false);
                            }, () {
                              // placeOrderBloc.add(PlaceOrderGetAll(
                              // symbol: stockSymbol,
                              // accountNo: accountNo ?? selectAccout,
                              // price: price));
                              Navigator.pop(context);
                            }, () {
                              // controller.text = "";
                              price = 0;
                              volum = 0;
                              // placeOrderBloc.add(
                              //     PlaceOrderGetAll(symbol: "", accountNo: accountNo, price: 0));
                              Navigator.pop(context);
                              Navigator.pop(context);
                              // Navigator.push(
                              //     context,
                              //     MaterialPageRoute(
                              //       builder: (context) => PlaceOrderProvider(
                              //           // stockSymbol: "BID",

                              //           priorClose: 0.0,
                              //           // priceboardItemModel: priceboardItemModel,
                              //           stockOrderType: StockOrderType.BUY),
                              //     ));
                            });
                          });
                          // showMyDialog(context, subAccoutList[selectPartTime],
                          //     stockSymbol, price, volum, (pin) {
                          //   Navigator.pop(context);
                          //   placeOrderDoneDialog(
                          //       context,
                          //       subAccoutList[selectPartTime].toString(),
                          //       stockSymbol,
                          //       price,
                          //       volum,
                          //       widget.index, () {
                          //     Navigator.pushNamedAndRemoveUntil(
                          //         context,
                          //         '/home',
                          //         arguments: [2, 0],
                          //         (route) => false);
                          //   }, () {
                          //     // placeOrderBloc.add(PlaceOrderGetAll(
                          //     // symbol: stockSymbol,
                          //     // accountNo: accountNo ?? selectAccout,
                          //     // price: price));
                          //     Navigator.pop(context);
                          //   }, () {
                          //     // controller.text = "";
                          //     price = 0;
                          //     volum = 0;
                          //     // placeOrderBloc.add(
                          //     //     PlaceOrderGetAll(symbol: "", accountNo: accountNo, price: 0));
                          //     Navigator.pop(context);
                          //     Navigator.pop(context);
                          //     // Navigator.push(
                          //     //     context,
                          //     //     MaterialPageRoute(
                          //     //       builder: (context) => PlaceOrderProvider(
                          //     //           // stockSymbol: "BID",

                          //     //           priorClose: 0.0,
                          //     //           // priceboardItemModel: priceboardItemModel,
                          //     //           stockOrderType: StockOrderType.BUY),
                          //     //     ));
                          //   });
                          // });
                        } else {
                          showDialogImportPin(
                              context,
                              widget.index,
                              subAccoutList[selectPartTime]
                                  .accountNo
                                  .toString(),
                              stockSymbol,
                              price,
                              volum,
                              "", (pin, savePin) {
                            placeOrderDoneDialog(
                                context,
                                subAccoutList[selectPartTime].toString(),
                                stockSymbol,
                                price,
                                volum,
                                widget.index, () {
                              Navigator.pushNamedAndRemoveUntil(
                                  context,
                                  '/home',
                                  arguments: [2, 0],
                                  (route) => false);
                            }, () {
                              // placeOrderBloc.add(PlaceOrderGetAll(
                              // symbol: stockSymbol,
                              // accountNo: accountNo ?? selectAccout,
                              // price: price));
                              Navigator.pop(context);
                            }, () {
                              // controller.text = "";
                              price = 0;
                              volum = 0;
                              // placeOrderBloc.add(
                              //     PlaceOrderGetAll(symbol: "", accountNo: accountNo, price: 0));
                              Navigator.pop(context);
                              Navigator.pop(context);
                              // Navigator.push(
                              //     context,
                              //     MaterialPageRoute(
                              //       builder: (context) => PlaceOrderProvider(
                              //           // stockSymbol: "BID",

                              //           priorClose: 0.0,
                              //           // priceboardItemModel: priceboardItemModel,
                              //           stockOrderType: StockOrderType.BUY),
                              //     ));
                            });
                          });

                          // showMyDialog(context, subAccoutList[selectPartTime],
                          //     stockSymbol, price, volum, (pin) {
                          //   Navigator.pop(context);
                          //   placeOrderDoneDialog(
                          //       context,
                          //       subAccoutList[selectPartTime].toString(),
                          //       stockSymbol,
                          //       price,
                          //       volum,
                          //       widget.index, () {
                          //     Navigator.pushNamedAndRemoveUntil(
                          //         context,
                          //         '/home',
                          //         arguments: [2, 0],
                          //         (route) => false);
                          //   }, () {
                          //     // placeOrderBloc.add(PlaceOrderGetAll(
                          //     // symbol: stockSymbol,
                          //     // accountNo: accountNo ?? selectAccout,
                          //     // price: price));
                          //     Navigator.pop(context);
                          //   }, () {
                          //     // controller.text = "";
                          //     price = 0;
                          //     volum = 0;
                          //     // placeOrderBloc.add(
                          //     //     PlaceOrderGetAll(symbol: "", accountNo: accountNo, price: 0));
                          //     Navigator.pop(context);
                          //     Navigator.pop(context);
                          //     // Navigator.push(
                          //     //     context,
                          //     //     MaterialPageRoute(
                          //     //       builder: (context) => PlaceOrderProvider(
                          //     //           // stockSymbol: "BID",

                          //     //           priorClose: 0.0,
                          //     //           // priceboardItemModel: priceboardItemModel,
                          //     //           stockOrderType: StockOrderType.BUY),
                          //     //     ));
                          //   });
                          // });
                        }
                      },
            child: ButtonCustom(
              stockOrderType: widget.index,
              width: double.infinity,
            ),
          ),
        ),
      ),
    );
  }

  // onTappp(pin) {
  //   print(pin);
  //   // Navigator.pop(context);
  //   // orderBookBloc.add(ToDayNewOrder(
  //   //     market: market,
  //   //     accountNo: subAccoutList[selectPartTime].accountNo!,
  //   //     price: price.toString(),
  //   //     publishVol: volum.toString(),
  //   //     secSymbol: stockSymbol.toString(),
  //   //     side: 'B',
  //   //     volume: volum.toStringAsFixed(0),
  //   //     pin: pin));
  // }

  @override
  void dispose() {
    // TODO: implement dispose
    orderBookBloc.emit(NewOrderInitial());
    super.dispose();
  }
}
