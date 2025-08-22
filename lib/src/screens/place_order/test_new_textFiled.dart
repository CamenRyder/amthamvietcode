import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:msvn/main.dart';
import 'package:flutter_spinbox/flutter_spinbox.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/config/is_number.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/enums/text_stock_exchange_type.dart';
import 'package:msvn/src/enums/webTrandingStatus.dart';
import 'package:msvn/src/screens/place_order/model/group_order_model.dart';
import 'package:msvn/src/screens/place_order/place_order_provider.dart';
import 'package:msvn/src/screens/place_order/sub_screen/statiscal_group_provider.dart';
import 'package:msvn/src/screens/place_order/widget/custom_swicth.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/screens/place_order/widget/scroll_text.dart';
import 'package:msvn/src/screens/place_order/widget/textfiel_search.dart';
import 'package:msvn/src/screens/share_detail/widget/best_ba.dart';
import 'package:msvn/src/screens/share_detail/widget/doubleButton.dart';
import 'package:msvn/src/screens/stock_exchange/widget/custom_text.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/custom_dialog.dart';
import 'package:msvn/src/widgets/dialog/dialog_noti_close.dart';
import 'package:msvn/src/widgets/keyboar_custom/content.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/modules/order_book/bloc/order_book/order_book_bloc_public.dart';
import 'package:shared/modules/order_book/model/to_day_new_list_order_moldel.dart';
import 'package:shared/modules/place_order/bloc/place_order/place_order_bloc_public.dart';
import 'package:shared/modules/place_order/model/cash_balance_model.dart';
import 'package:shared/modules/place_order/model/price_step_range_model.dart';
import 'package:shared/modules/place_order/model/stock_ballance_model.dart';
import 'package:shared/modules/place_order/model/stock_information_model.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';

import 'sub_screen/group_order_screen.dart';

// ignore: must_be_immutable
class PlaceOrderScreenTest extends StatefulWidget {
  int? id;
  String stockSymbol;
  String? accountNo;
  String? orderType;
  StockOrderType? stockOrderType;
  PlaceOrderBloc placeOrderBloc;
  double? volumn;
  double? price;
  String? market;
  int? select;
  CashBalanceRespone? cashBalanceRespone;
  PriceboardItemModel? priceboardItemModel;
  StockBalanceResponse? stockBalanceResponse;
  StockInformationResponse? stockInformationResponse;

  PlaceOrderScreenTest(
      {super.key,
      required this.stockSymbol,
      required this.placeOrderBloc,
      this.priceboardItemModel,
      this.volumn,
      this.price,
      this.cashBalanceRespone,
      this.stockInformationResponse,
      this.id,
      this.select,
      this.market,
      this.accountNo,
      this.stockOrderType,
      this.stockBalanceResponse,
      this.orderType});

  @override
  State<PlaceOrderScreenTest> createState() {
    return _PlaceOrderScreenTestState();
  }
}

class _PlaceOrderScreenTestState extends State<PlaceOrderScreenTest> {
  TextEditingController controller = new TextEditingController();
  int? id;
  late double volum;
  late String stockSymbol;
  late String price;
  late String accountNo;
  num maxVol = 0;
  double total = 0;
  String market = "";
  int indexStock = 0;
  MARKET_STATUS? marketStatus;
  int select = 0;
  bool iShow = false;
  int _current = 0;
  late PlaceOrderBloc placeOrderBloc;
  late StockOrderType stockOrderType;
  PriceboardItemModel? priceboardItemModel;
  List<PullDownMenuItem> listConPrice = [];
  final CarouselSliderController _controller = CarouselSliderController();
  PriceStepRangeResponse? priceStepRangeResponse;
  TextEditingController? textEditingController = new TextEditingController();
  late OrderBookBloc orderBookBloc;
  late IndexGetIndexesBloc indexesBloc;
  CashBalanceRespone? cashBalanceRespone;
  StockInformationResponse? stockInformationResponse;
  // StockBalanceResponse? stockBalanceResponse;
  StockBalanceResponse? stockBalanceResponse;

  num ceiling = 0;
  num floor = 0;
  num ref = 0;
  num last = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    callScreen();
    placeOrderBloc = widget.placeOrderBloc;

    indexesBloc = IndexGetIndexesController().indexesBloc;
    // if (stockOrderType == StockOrderType.REPAIRSELL ||
    //                 stockOrderType == StockOrderType.REPAIRBUY) {
    //   volum = widget.volumn!;
    //   price = widget.price!;
    //   accountNo = widget.accountNo ?? selectAccout;
    //   // maxVol = widget.cashBalanceRespone!.result!.avaiVolume!;
    // }
    print("widget.market: " + widget.market.toString());
    print("widget.orderType: " + widget.orderType.toString());
    setState(() {});
    // getOrderType(market);
    orderBookBloc = OrderBookController().oderBookBloc;
    // print("priorClose: " +
    //     widget.stockInformationResponse!.result!.priorClose.convertNumber());
  }

  Color getColor(num ceiling, num floor, num ref, num last) {
    if (last == ref || last == 0) {
      return ColorConstants().yellow1MBKE;
    } else if (last == ceiling) {
      return ColorConstants().ceilingColor;
    } else if (last == floor) {
      return ColorConstants().floorColor;
    } else if (last > ref) {
      return ColorConstants().green1MBKE;
    } else {
      return ColorConstants().red1MBKE;
    }
  }

  getDetial(PriceboardItemModel? priceboardItemModel) {
    if (priceboardItemModel != null) {
      ceiling = priceboardItemModel.ceilingPrice ?? 0;
      floor = priceboardItemModel.floorPrice ?? 0;
      ref = priceboardItemModel.priorClose ?? 0;
      last = priceboardItemModel.lastSalePrice ?? 0;
    } else {
      ceiling = 0;
      floor = 0;
      ref = 0;
      last = 0;
    }
    setState(() {
      ceiling;
      floor;
      ref;
      last;
    });
  }

  getIndexOrderType(String orderType) {
    for (int i = 0; i < listMarketModel[indexStock].orderType.length; i++) {
      if (orderType == listMarketModel[indexStock].orderType[i].name) {
        setState(() {
          select = i;
        });
      }
    }
  }

// khởi tạo giá trị ban đầu
  callScreen() {
    print("_getPrice: " + widget.select.toString());
    id = widget.id ?? 0;
    accountNo = widget.accountNo ?? selectAccout;
    price = widget.price == null ? widget.price.toString() : "0";
    volum = widget.volumn ?? 0;
    select = widget.select ?? 0;
    stockSymbol = widget.stockSymbol ?? "";
    stockOrderType = widget.stockOrderType ?? StockOrderType.BUY;
    stockInformationResponse = widget.stockInformationResponse;
    priceboardItemModel = widget.priceboardItemModel;
    cashBalanceRespone = widget.cashBalanceRespone;
    stockBalanceResponse = widget.stockBalanceResponse;
    priceboardItemModel = widget.priceboardItemModel;

    if (widget.market !=
        () {
          Navigator.pop(context);
        }) {
      print("có chạy bước 1");
      indexStock = getStockWithName(widget.market ?? "");
      if (widget.orderType !=
          () {
            Navigator.pop(context);
          }) {
        print("có chạy");
        getIndexOrderType(widget.orderType ?? "");
      }
    } else {
      print("có chạy bước 1 khong6");
    }
  }

// lấy giá trần, giá sàn, giá trị người dùng
  getPrice(PriceboardItemModel? priceboardItemModel) {
    try {
      if (widget.price != 0) {
        print("bé hơn 0");
        // min = double.parse(
        //     stockInformationResponse!.result!.floorPrice!.convertNumber());
        // max = double.parse(
        //     stockInformationResponse.result!.ceilingPrice!.convertNumber());
        price = widget.price == null ? widget.price.toString() : "0";
        widget.price = 0;
      } else {
        print("khác 0");
        price = (priceboardItemModel!.priorClose! / 1000).toString();

        // min = double.parse(
        //     stockInformationResponse.result!.floorPrice!.convertNumber());
        // max = double.parse(
        //     stockInformationResponse.result!.ceilingPrice!.convertNumber());
      }

      // if (stockOrderType == StockOrderType.SELL) {
      //   maxVol = cashBalanceRespone!.result!.avaiVolume!;
      // }
    } catch (e) {
      price = '0';
    }
    setState(() {
      price;
    });
  }

//lấy trạng thái lệnh
  getOrderType(String market) {
    listConPrice.clear();

    for (int i = 0; i < listMarketModel[indexStock].orderType.length; i++) {
      listConPrice.add(
        PullDownMenuItem.selectable(
          title: listMarketModel[indexStock].orderType[i].name,
          selected: select == i ? true : false,
          onTap: () async {
            setState(() {
              select = i;
            });

            // print("ggg" +
            //     listMarketModel[indexStock].orderType[select].name);
            getOrderType(market);
          },
        ),
      );
    }
  }

//lấy màu của giá cuối
  Color colorLast(dynamic last, dynamic ceiling, dynamic floor) {
    if (last == null || ceiling == null || floor == null) {
      return ColorConstants().yellow1MBKE;
    }
    if (last == ceiling) {
      return ColorConstants().floorColor;
    }
    if (last == floor) {
      return ColorConstants().ceilingColor;
    }
    return ColorConstants().yellow1MBKE;
  }

  TextStockExchangeType getTextStockExchangeType(
      PriceboardItemModel? priceboardItemMode) {
    if (priceboardItemMode != null) {
      print("So sánh " +
          (priceboardItemMode.lowPrice.toString() +
              " ::: " +
              priceboardItemMode.priorClose.toString()));
      if (priceboardItemMode.lowPrice! > priceboardItemMode.priorClose!) {
        return TextStockExchangeType.DOWN;
      } else if (priceboardItemMode.lowPrice == priceboardItemMode.priorClose) {
        return TextStockExchangeType.NORMAL;
      } else if (priceboardItemMode.lowPrice! <
          priceboardItemMode.priorClose!) {
        return TextStockExchangeType.UP;
      }
      return TextStockExchangeType.WHITE;
    }
    return TextStockExchangeType.WHITE;
  }

  Color getColorTC(TextStockExchangeType textStockExchangeType) {
    if (textStockExchangeType == TextStockExchangeType.NORMAL) {
      return ColorConstants.grey6MBKED;
    } else if (textStockExchangeType == TextStockExchangeType.UP) {
      return ColorConstants.greenMBKED;
    } else if (textStockExchangeType == TextStockExchangeType.DOWN) {
      ColorConstants.red1MBKED;
    } else if (textStockExchangeType == TextStockExchangeType.PLAIN) {
      return ColorConstants.yellow3MBKED;
    }
    return ColorConstants.white1MBKED;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PlaceOrderBloc, PlaceOrderState>(
      bloc: placeOrderBloc,
      listener: (context, state) {
        print("state12344: " + state.toString());
        if (state is GetAllFailure) {
          if (state.retcode == null) {
            ShowToarCustom()
                .showError("GetAllFailure: " + state.message.toString() ?? "");
          } else {
            ShowToarCustom()
                .showError("Error: " + getCodeECS(int.parse(state.retcode!)));
          }
        } else if (state is GetStarted) {
          // cashBalanceRespone=null;stockInformationResponse=null;priceboardItemModel=null;
        } else if (state is GetAllDone) {
          market = state.stockInformationResponse == null
              ? ""
              : state.stockInformationResponse!.result == null
                  ? ""
                  : state.stockInformationResponse!.result!.market ?? "";

          indexStock = getStockWithName(market);
          setState(() {
            priceboardItemModel = state.priceboardItemModel;
            cashBalanceRespone = state.cashBalanceRespone;
            stockBalanceResponse = state.stockBalanceResponse;
            stockInformationResponse = state.stockInformationResponse;
          });

          // print("market111: " + market.convertNumber());
          // print("indexStock: " + indexStock.convertNumber());
          getOrderType(market);
          getPrice(state.priceboardItemModel);
          getDetial(state.priceboardItemModel);
          // print("state11: " +
          //     state.cashBalanceRespone!.result!.purchasePower.convertNumber());
          placeOrderBloc.add(PlaceOrderGetStockBalance(
              accountNo: subAccoutList[selectPartTime].accountNo!,
              symbol: stockSymbol));
          // indexesBloc.add(GetIndexGetIndexes(indexList: [
          //   listMarketModel[getStockWithName(market)].code
          // ])
          // );
          placeOrderBloc.emit(GetStarted());
          placeOrderBloc.add(GetPriceStepRange(market: market));
        } else if (state is GetStockInformationDone) {
          /*placeOrderBloc.add(GetIndexStock(indexList: [
            listMarketModel[getStockWithName(market)].marketCode
          ]));
          market = state.stockInformationResponse == null
              ? ""
              : state.stockInformationResponse!.result == null
                  ? ""
                  : state.stockInformationResponse!.result!.market ?? "";

          indexStock = getStockWithName(market);

          // print("indexStock: " + market.convertNumber());

          getOrderType(market);

          getPrice(state.priceboardItemModel!);
          getDetial(state.priceboardItemModel);*/ //Hien commented: 22/Aug/2025
        } else if (state is GetCashBalanceDone) {
          print("GetCashBalanceDone");
          setState(() {
            cashBalanceRespone = state.cashBalanceRespone;
          });
          placeOrderBloc.add(GetIndexStock(indexList: [
            listMarketModel[getStockWithName(market)].marketCode
          ]));

          placeOrderBloc.emit(GetStarted());
        } else if (state is GetStockBalanceDone) {
          placeOrderBloc.add(GetIndexStock(indexList: [
            listMarketModel[getStockWithName(market)].marketCode
          ]));
          stockBalanceResponse = state.stockBalanceResponce;
        }
        if (state is IndexGetStockDone) {
          for (int i = 0; i < state.indexeses.stockes!.length; i++) {
            print("webTradingStatus: " +
                state.indexeses.stockes![i].webTradingStatus.toString());
            marketStatus =
                getMarketStatus(state.indexeses.stockes![i].webTradingStatus!);
            print("webTradingStatus: " + marketStatus.toString());
          }
        }
        if (state is PlaceOrderError) {
          if (state.retcode == null) {
            ShowToarCustom()
                .showError("PlaceOrderError" + state.message.toString() ?? "");
          } else {
            ShowToarCustom()
                .showError("Error: " + getCodeECS(int.parse(state.retcode!)));
          }
        }
        if (state is PriceStepRangeDone) {
          priceStepRangeResponse = state.priceStepRangeResponse;
        }
        print("GetIndex_GetIndexes11" +
            listMarketModel[getStockWithName(market)].marketCode);
      },
      child: Stack(
        children: [
          Scaffold(
            appBar: AppBar(
                elevation: 0,
                leading: IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    Icons.arrow_back_ios_rounded,
                    size: 20,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                title: AutoSizeText(
                    stockOrderType == StockOrderType.REPAIRBUY
                        ? LocaleKeys.edit_order_buy.tr()
                        : stockOrderType == StockOrderType.REPAIRSELL
                            ? LocaleKeys.edit_order_sell.tr()
                            : LocaleKeys.place_Order.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 24)),
                actions: stockOrderType == StockOrderType.REPAIRSELL ||
                        stockOrderType == StockOrderType.REPAIRBUY
                    ? null
                    : [
                        Padding(
                          padding: EdgeInsets.all(10.0),
                          child: CustomSwicth(
                            stockOrderType: stockOrderType,
                            onTap: () {
                              if (stockOrderType == StockOrderType.BUY) {
                                stockOrderType = StockOrderType.SELL;

                                placeOrderBloc.add(PlaceOrderGetStockBalance(
                                    accountNo: subAccoutList[selectPartTime]
                                        .accountNo!,
                                    symbol: stockSymbol));
                              } else {
                                stockOrderType = StockOrderType.BUY;
                              }
                              setState(() {
                                stockOrderType;
                              });
                            },
                          ),
                        )
                      ]),
            body: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: CustomScrollView(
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(
                                      width: GetSize().getWidth(context) / 3,
                                      padding:
                                          const EdgeInsets.only(right: 10.0),
                                      child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                price = priceboardItemModel!
                                                    .ceilingPrice!
                                                    .convertNumber();

                                                placeOrderBloc.add(
                                                    PlaceOrderGetCashBalance(
                                                        symbol: stockSymbol,
                                                        accountNo: accountNo,
                                                        price: double.parse(
                                                            price.toString())));
                                              },
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  CustomTextStockExchange(
                                                    text:
                                                        LocaleKeys.ceiling.tr(),
                                                  ),
                                                  CustomTextStockExchange(
                                                    text: (ceiling / 1000)
                                                        .convertDoubleNumber(),
                                                    style: GlobalStyles.boldStyle.copyWith(
                                                        decoration: marketStatus !=
                                                                    MARKET_STATUS
                                                                        .NIGHT ||
                                                                priceboardItemModel ==
                                                                    null
                                                            ? null
                                                            : TextDecoration
                                                                .underline,
                                                        color: ColorConstants()
                                                            .ceilingColor),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            InkWell(
                                              onTap: () {
                                                price = (priceboardItemModel!
                                                            .floorPrice! /
                                                        1000)
                                                    .toString();

                                                placeOrderBloc.add(
                                                    PlaceOrderGetCashBalance(
                                                        symbol: stockSymbol,
                                                        accountNo: accountNo,
                                                        price: double.parse(
                                                            price.toString())));
                                              },
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  CustomTextStockExchange(
                                                      text: LocaleKeys.floor
                                                          .tr()),
                                                  CustomTextStockExchange(
                                                    text: (floor / 1000)
                                                        .convertDoubleNumber(),
                                                    style: GlobalStyles.boldStyle.copyWith(
                                                        decoration: marketStatus !=
                                                                    MARKET_STATUS
                                                                        .NIGHT ||
                                                                stockInformationResponse ==
                                                                    null ||
                                                                stockInformationResponse!
                                                                        .result ==
                                                                    null
                                                            ? null
                                                            : TextDecoration
                                                                .underline,
                                                        color: ColorConstants()
                                                            .floorColor),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            InkWell(
                                              onTap: () {
                                                price = (priceboardItemModel!
                                                            .priorClose! /
                                                        1000)
                                                    .toString();

                                                placeOrderBloc.add(
                                                    PlaceOrderGetCashBalance(
                                                        symbol: stockSymbol,
                                                        accountNo: accountNo,
                                                        price: double.parse(
                                                            price.toString())));
                                              },
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  CustomTextStockExchange(
                                                      text:
                                                          LocaleKeys.ref.tr()),
                                                  CustomTextStockExchange(
                                                    text: (ref / 1000)
                                                        .convertDoubleNumber(),
                                                    style: GlobalStyles
                                                        .boldStyle
                                                        .copyWith(
                                                      decoration: marketStatus !=
                                                                  MARKET_STATUS
                                                                      .NIGHT ||
                                                              stockInformationResponse ==
                                                                  null ||
                                                              stockInformationResponse!
                                                                      .result ==
                                                                  null
                                                          ? null
                                                          : TextDecoration
                                                              .underline,
                                                      color: ColorConstants()
                                                          .yellow1MBKE,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            InkWell(
                                              onTap: () {
                                                setState(() {
                                                  price = (priceboardItemModel!
                                                              .lastSalePrice! /
                                                          1000)
                                                      .toString();
                                                });

                                                placeOrderBloc.add(
                                                    PlaceOrderGetCashBalance(
                                                        symbol: stockSymbol,
                                                        accountNo: accountNo,
                                                        price: double.parse(
                                                            price.toString())));
                                              },
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  CustomTextStockExchange(
                                                      text:
                                                          LocaleKeys.last.tr()),
                                                  CustomTextStockExchange(
                                                    text: (last / 1000)
                                                        .convertDoubleNumber(),
                                                    style: GlobalStyles.boldStyle.copyWith(
                                                        decoration: marketStatus !=
                                                                    MARKET_STATUS
                                                                        .NIGHT ||
                                                                priceboardItemModel ==
                                                                    null
                                                            ? null
                                                            : TextDecoration
                                                                .underline,
                                                        color: getColor(ceiling,
                                                            floor, ref, last)),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ]),
                                    ),
                                    Expanded(
                                      child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 8.0,
                                          ),
                                          child:
                                              stockOrderType !=
                                                          StockOrderType.SELL &&
                                                      stockOrderType !=
                                                          StockOrderType
                                                              .REPAIRSELL
                                                  ? Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceEvenly,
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
                                                                text: cashBalanceRespone ==
                                                                            null ||
                                                                        cashBalanceRespone!.result ==
                                                                            null
                                                                    ? "-"
                                                                    : cashBalanceRespone!
                                                                        .result!
                                                                        .purchasePower!
                                                                        .convertNumber(),
                                                                style: GlobalStyles
                                                                    .boldStyle
                                                                    .copyWith(
                                                                        color: ColorConstants()
                                                                            .floorColor),
                                                              ),
                                                            ],
                                                          ),
                                                          if (accountNo[accountNo
                                                                      .length -
                                                                  1] ==
                                                              "6") ...[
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
                                                                        .limited
                                                                        .tr()),
                                                                CustomTextStockExchange(
                                                                  text: cashBalanceRespone ==
                                                                              null ||
                                                                          cashBalanceRespone!.result ==
                                                                              null
                                                                      ? "-"
                                                                      : cashBalanceRespone!
                                                                          .result!
                                                                          .eER!
                                                                          .convertNumber(),
                                                                  style: GlobalStyles
                                                                      .boldStyle
                                                                      .copyWith(
                                                                          color:
                                                                              ColorConstants().ceilingColor),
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
                                                                      .tr(),
                                                                  stockName:
                                                                      stockSymbol,
                                                                ),
                                                                CustomTextStockExchange(
                                                                  text: cashBalanceRespone ==
                                                                              null ||
                                                                          cashBalanceRespone!.result ==
                                                                              null
                                                                      ? ""
                                                                      : cashBalanceRespone!
                                                                              .result!
                                                                              .marginRatio!
                                                                              .convertNumber() +
                                                                          "%",
                                                                  style: GlobalStyles
                                                                      .boldStyle
                                                                      .copyWith(
                                                                          color:
                                                                              ColorConstants().yellow1MBKE),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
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
                                                                text: cashBalanceRespone ==
                                                                            null ||
                                                                        cashBalanceRespone!.result ==
                                                                            null
                                                                    ? "-"
                                                                    : cashBalanceRespone!
                                                                        .result!
                                                                        .avaiVolume!
                                                                        .convertNumber(),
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
                                                          MainAxisAlignment
                                                              .spaceEvenly,
                                                      children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              CustomTextStockExchange(
                                                                text: LocaleKeys
                                                                    .available_of
                                                                    .tr(),
                                                                stockName:
                                                                    stockSymbol,
                                                                text2:
                                                                    LocaleKeys
                                                                        .stock
                                                                        .tr(),
                                                              ),
                                                              CustomTextStockExchange(
                                                                text: stockBalanceResponse ==
                                                                            null ||
                                                                        stockBalanceResponse!.result ==
                                                                            null
                                                                    ? "-"
                                                                    : (stockBalanceResponse!
                                                                            .result!
                                                                            .volCanSell)!
                                                                        .convertNumber(),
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
                                      onTap: (_price, _stockType) {
                                        setState(() {
                                          price = _price.toString();
                                          stockOrderType = _stockType;
                                        });
                                        placeOrderBloc.add(
                                            PlaceOrderGetCashBalance(
                                                symbol: stockSymbol,
                                                accountNo: accountNo,
                                                price: double.parse(
                                                    _price.toString())));
                                      },
                                      stockSymbol: stockSymbol,
                                      priceboardItemModel: priceboardItemModel,
                                      placeOrderBloc: placeOrderBloc,
                                    ),
                                  ),
                                ),
                              ]),
                            ),
                          ],
                        )),
                  ),
                  SliverList(
                    delegate: SliverChildListDelegate([
                      // _orderType(),
                      _price(),
                      _volume(),
                      _total(),
                      if (stockOrderType != StockOrderType.REPAIRBUY ||
                          stockOrderType != StockOrderType.REPAIRSELL) ...[
                        _groupOrder(),
                      ],

                      Container(
                          height: 40,
                          padding: EdgeInsets.all(10),
                          child: ScollText(
                            placeOrderBloc: placeOrderBloc,
                          )),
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
          ),
          // if (placeOrderBloc.state is PlaceOrderLoading) ...[
          //   BlocBuilder<PlaceOrderBloc, PlaceOrderState>(
          //       bloc: placeOrderBloc,
          //       builder: (BuildContext context, PlaceOrderState state) {
          //         if (state is PlaceOrderLoading) {
          //           print("state12344 aaaaa");
          //           return Scaffold(
          //             backgroundColor:
          //                 ColorConstants().black2MBKE.withOpacity(0.5),
          //             body: Center(
          //               child: CircularProgressIndicator(
          //                 color: ColorConstants().yellow2MBKE,
          //               ),
          //             ),
          //           );
          //         } else {
          //           return SizedBox();
          //         }
          //       })
          // ]
        ],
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
            child: AutoSizeText(LocaleKeys.account_No.tr(),
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE)),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(left: 5, right: 5),
              width: 200,
              height: 35,
              decoration: BoxDecoration(
                color: ColorConstants.grey1MBKED.withOpacity(0.2),
                borderRadius: BorderRadius.circular(5),
              ),
              child: ChangeAccout(
                onChange: stockOrderType == StockOrderType.REPAIRSELL ||
                        stockOrderType == StockOrderType.REPAIRBUY
                    ? null
                    : (int i) {
                        accountNo = subAccoutList[i].accountNo!;
                        widget.placeOrderBloc.add(
                          PlaceOrderGetCashBalance(
                            symbol: stockSymbol,
                            accountNo: subAccoutList[i].accountNo!,
                            price: double.parse(price),
                          ),
                        );
                      },
                placeOrderBloc: widget.placeOrderBloc,
                sympo: stockSymbol,
                accountNo: accountNo,
                disable: stockOrderType == StockOrderType.REPAIRSELL ||
                        stockOrderType == StockOrderType.REPAIRBUY
                    ? true
                    : false,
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
            child: AutoSizeText(LocaleKeys.stock_Symbol.tr(),
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE)),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(left: 5, right: 5),
              decoration: BoxDecoration(
                color: ColorConstants.grey1MBKED.withOpacity(0.2),
                borderRadius: BorderRadius.circular(5),
              ),
              child: TextFieldSearch(
                disable: stockOrderType == StockOrderType.REPAIRSELL ||
                        stockOrderType == StockOrderType.REPAIRBUY
                    ? true
                    : false,
                placeOrderBloc: widget.placeOrderBloc,
                stockSymbol: stockSymbol,
                // controller: controller,
                itemSubmitted: stockOrderType == StockOrderType.REPAIRSELL ||
                        stockOrderType == StockOrderType.REPAIRBUY
                    ? null
                    : (String item, bool status) {
                        if (status == false) {
                          setState(() {
                            widget.cashBalanceRespone = null;
                            widget.stockInformationResponse = null;
                            stockSymbol = item;
                          });
                          print("object " + stockSymbol);
                        } else {
                          setState(() {
                            stockSymbol = item;
                          });
                        }

                        widget.placeOrderBloc.add(
                          PlaceOrderGetAll(
                            symbol: item,
                            accountNo: accountNo,
                            price: double.parse(price),
                          ),
                        );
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
          //onTap: () => _controller.animateToPage(entry.key),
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
            onPageChanged: (stockOrderType, reason) {
              setState(() {
                _current = stockOrderType;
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
            child: AutoSizeText(LocaleKeys.order_Type.tr(),
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey2MBKE)),
          ),
          Expanded(
            child: Container(
                padding: EdgeInsets.only(left: 5, right: 5),

                // width: 200,
                decoration: BoxDecoration(
                  color: ColorConstants.grey1MBKED.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: PullDownButton(
                  itemBuilder: (context) => listConPrice,
                  position: PullDownMenuPosition.automatic,
                  buttonBuilder: (context, showMenu) => CupertinoButton(
                      minSize: 30,
                      onPressed: stockSymbol == ""
                          ? null
                          : stockOrderType == StockOrderType.REPAIRSELL ||
                                  stockOrderType == StockOrderType.REPAIRBUY
                              ? null
                              : showMenu,
                      padding: EdgeInsets.zero,
                      child: Text(
                        listMarketModel[indexStock].orderType[select].name,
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
            child: AutoSizeText(LocaleKeys.price.tr() + " (x1000)",
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey2MBKE)),
          ),
          Expanded(
              child: Content(
            newValue: true,
            minPrce: floor / 1000,
            maxPrice: ceiling / 1000,
            initValue: price,
            stepValue: 0.1,
            priceEnd: last / 1000,
            marketName: listMarketModel[indexStock].marketName,
            onTap: (value) {
              if (isNumberic(value)) {
                if (num.parse(value) < floor / 1000) {
                  price = (floor / 1000).toString();
                } else if (num.parse(value) > ceiling / 1000) {
                  price = (ceiling / 1000).toString();
                } else {
                  price = value;
                }
              } else {
                price = value;
              }

              print("value Content: " + value);
            },
            enabled: stockSymbol == "" ? false : true,
          )
              // Container(
              //   padding: EdgeInsets.only(left: 5, right: 5),
              //   decoration: BoxDecoration(
              //     color: ColorConstants.grey1MBKED.withOpacity(0.2),
              //     borderRadius: BorderRadius.circular(5),
              //   ),
              //   child:
              //    SpinBox(
              //     enableInteractiveSelection: true,
              //     // validator: (val) {
              //     //   print("SpinBox validator");
              //     // },
              //     beforeChange: () {
              //       print("SpinBox beforeChange");
              //     },
              //     // afterChange: () {
              //     //   print("SpinBox afterChange");
              //     // },
              //     canChange: (value) {
              //       print("SpinBox canChange");
              //       return true;
              //     },
              //     enabled: stockSymbol == "" ||
              //             listMarketModel[indexStock].orderType[select].name !=
              //                 "LO"
              //         ? false
              //         : true,
              //     //  stockSymbol != ""
              //     //     ? listMarketModel[indexStock]
              //     //                 .orderType[select]
              //     //                 .name !=
              //     //             "LO"
              //     //         ? true
              //     //         : false
              //     //     : false,
              //     // readOnly: stockSymbol != ""
              //     //     ? listMarketModel[indexStock]
              //     //                 .orderType[select]
              //     //                 .name !=
              //     //             "LO"
              //     //         ? true
              //     //         : false
              //     //     : false,
              //     // showButtons: stockSymbol != ""
              //     //     ? listMarketModel[indexStock]
              //     //                 .orderType[select]
              //     //                 .name ==
              //     //             "LO"
              //     //         ? true
              //     //         : false
              //     //     : false,
              //     //  stockSymbol != ""
              //     //     ? listMarketModel[indexStock].orderType[select] != "LO"
              //     //         ? false
              //     //         : true
              //     //     : false,
              //     decoration: InputDecoration(
              //       border: InputBorder.none, isDense: true,
              //       // isCollapsed: true,
              //     ),
              //     iconColor: MaterialStateProperty.resolveWith((states) {
              //       // If the button is pressed, return green, otherwise blue

              //       return ColorConstants().white1MBKE;
              //     }),

              //     onChanged: (value) {
              //       print("GetCashBalance onChanged");
              //       price = value;
              //       print(price);
              //       placeOrderBloc.add(PlaceOrderGetCashBalance(
              //           symbol: stockSymbol,
              //           accountNo: accountNo,
              //           price: double.parse(price.toString())));
              //     },

              //     //min: min,
              //     value: price,
              //     // max: max,
              //     decimals: 2,
              //     step: 0.1,
              //     textStyle: GlobalStyles.normalStyle.copyWith(
              //         color: listMarketModel[indexStock].orderType[select].name !=
              //                 "LO"
              //             ? ColorConstants().grey8MBKE
              //             : ColorConstants().white1MBKE,
              //         fontWeight: FontWeight.normal),
              //   ),

              // ),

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
            child: AutoSizeText(LocaleKeys.volume.tr(),
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey2MBKE)),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(left: 5, right: 5),
              // height: 40,
              // width: 200,
              decoration: BoxDecoration(
                color: ColorConstants.grey1MBKED.withOpacity(0.2),
                borderRadius: BorderRadius.circular(5),
              ),
              child: SpinBox(
                iconColor: MaterialStateProperty.resolveWith((states) {
                  // If the button is pressed, return green, otherwise blue

                  return ColorConstants().white1MBKE;
                }),
                decoration: InputDecoration(
                  border: InputBorder.none, isDense: true,
                  // isCollapsed: true,
                ),
                max: double.infinity,
                readOnly: stockSymbol == "" ? true : false,
                showButtons: stockSymbol == "" ? false : true,
                textInputAction: TextInputAction.done,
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

                min: 0,
                value: volum,
                decimals: 0,
                step: 100,
                textStyle: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().white1MBKE,
                    fontWeight: FontWeight.normal),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // num _getPrice() {
  //   if (stockOrderType == StockOrderType.BUY) {
  //     if (listMarketModel[indexStock].orderType[select].name !=
  //         "LO") {
  //       return 0;
  //       // LocaleKeys.VND.tr();
  //     } else {
  //       return price;
  //     }
  //   } else {
  //     if (listMarketModel[indexStock].orderType[select].name !=
  //         "LO") {
  //       return 0;
  //     } else {
  //       return price;
  //     }
  //   }
  // }

  String totalString() {
    try {
      if (stockOrderType == StockOrderType.BUY) {
        if (listMarketModel[indexStock].orderType[select].name != "LO") {
          return nf.format(stockInformationResponse!.result!.ceilingPrice! *
                  volum *
                  1000) +
              " " +
              LocaleKeys.VND.tr();
        } else {
          return nf.format(double.parse(price) * volum * 1000) +
              " " +
              LocaleKeys.VND.tr();
        }
      } else {
        if (listMarketModel[indexStock].orderType[select].name != "LO") {
          return nf.format(stockInformationResponse!.result!.floorPrice! *
                  volum *
                  1000) +
              " " +
              LocaleKeys.VND.tr();
        } else {
          return nf.format(double.parse(price) * volum * 1000) +
              " " +
              LocaleKeys.VND.tr();
        }
      }
    } catch (e) {
      return "0";
    }
  }

  num totalNum() {
    try {
      if (stockOrderType == StockOrderType.BUY) {
        if (listMarketModel[indexStock].orderType[select].name != "LO") {
          return (stockInformationResponse!.result!.ceilingPrice! *
              volum *
              1000);
        } else {
          return (double.parse(price) * volum * 1000);
        }
      } else {
        if (listMarketModel[indexStock].orderType[select].name != "LO") {
          return (stockInformationResponse!.result!.floorPrice! * volum * 1000);
        } else {
          return (double.parse(price) * volum * 1000);
        }
      }
    } catch (e) {
      return 0;
    }
  }

  ToDayNewListOrderResponse? toDayNewListOrderResponse = null;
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
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().grey6MBKE,
                    fontWeight: FontWeight.w700)),
          ),
          Expanded(
            child: AutoSizeText(totalString(),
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

  bool checkGroupOrder = false;
  _groupOrder() {
    return Padding(
        padding: EdgeInsets.fromLTRB(15, 0, 15, 10),
        child: Row(
          children: [
            AutoSizeText(
              LocaleKeys.group_Order.tr(),
              maxFontSize: 18,
              minFontSize: 14,
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().white1MBKE),
            ),
            Spacer(),
            SizedBox(
              // width: GetSize().getWidth(context) / 2,
              child: FlutterSwitch(
                toggleColor: ColorConstants().white1MBKE,
                activeColor: ColorConstants().yellow1MBKE,
                inactiveColor: ColorConstants().grey4MBKE,
                width: 55.0,
                height: 25.0,
                valueFontSize: 25.0,
                toggleSize: 20.0,
                value: checkGroupOrder,
                borderRadius: 30.0,
                // padding: 8.0,
                showOnOff: false,
                onToggle: (val) {
                  setState(() {
                    checkGroupOrder = val;
                  });
                },
              ),
            ),
          ],
        ));
  }

  _buttonEvent() {
    return BlocListener<OrderBookBloc, OrderBookState>(
      bloc: orderBookBloc,
      listener: (BuildContext context, OrderBookState state) {
        // if (state is NO_NewOrderListDone) {
        //   Navigator.pop(context);
        //   // ShowToarCustom().showDone("Đã hoàn thành");
        //   placeOrderDoneDialog(
        //       context, accountNo, stockSymbol, price, volum, stockOrderType,
        //       () {
        //     Navigator.pushNamedAndRemoveUntil(
        //         context, '/home', arguments: [2, 1], (route) => false);
        //   }, () {
        //     placeOrderBloc.add(PlaceOrderGetAll(
        //         symbol: stockSymbol,
        //         accountNo: accountNo ?? selectAccout,
        //         price: price));
        //     Navigator.pop(context);
        //   }, () {
        //     controller.text = "";
        //     price = 0;
        //     volum = 0;
        //     // placeOrderBloc.add(
        //     //     PlaceOrderGetAll(symbol: "", accountNo: accountNo, price: 0));
        //     Navigator.pop(context);
        //     Navigator.pop(context);
        //     Navigator.push(
        //         context,
        //         MaterialPageRoute(
        //           builder: (context) => PlaceOrderProvider(
        //               // stockSymbol: "BID",

        //               priorClose: 0.0,
        //               // priceboardItemModel: priceboardItemModel,
        //               stockOrderType: StockOrderType.BUY),
        //         ));
        //   });
        //   orderBookBloc.emit(NewOrderInitial());
        // } else if (state is NewOrderListDone) {
        //   Navigator.pop(context);
        //   // ShowToarCustom().showDone("Đã hoàn thành");
        //   placeOrderDoneDialog(
        //       context, accountNo, stockSymbol, price, volum, stockOrderType,
        //       () {
        //     Navigator.pushNamedAndRemoveUntil(
        //         context, '/home', arguments: [2, 0], (route) => false);
        //   }, () {
        //     placeOrderBloc.add(PlaceOrderGetAll(
        //         symbol: stockSymbol,
        //         accountNo: accountNo ?? selectAccout,
        //         price: price));
        //     Navigator.pop(context);
        //   }, () {
        //     controller.text = "";
        //     price = 0;
        //     volum = 0;
        //     // placeOrderBloc.add(
        //     //     PlaceOrderGetAll(symbol: "", accountNo: accountNo, price: 0));
        //     Navigator.pop(context);
        //     Navigator.pop(context);
        //     Navigator.push(
        //         context,
        //         MaterialPageRoute(
        //           builder: (context) => PlaceOrderProvider(
        //               // stockSymbol: "BID",

        //               priorClose: 0.0,
        //               // priceboardItemModel: priceboardItemModel,
        //               stockOrderType: StockOrderType.BUY),
        //         ));
        //   });
        //   toDayNewListOrderResponse = state.toDayNewListOrderResponse;
        //   orderBookBloc.emit(NewOrderInitial());
        // } else
        if (state is NewOrderDone) {
          Navigator.pop(context);
          // ShowToarCustom().showDone("Đã hoàn thành");
          placeOrderDoneDialog(context, accountNo, stockSymbol,
              double.parse(price), volum, stockOrderType, () {
            Navigator.pushNamedAndRemoveUntil(
                context, '/home', arguments: [2, 0], (route) => false);
          }, () {
            placeOrderBloc.add(PlaceOrderGetAll(
                symbol: stockSymbol,
                accountNo: accountNo ?? selectAccout,
                price: double.parse(price)));
            Navigator.pop(context);
          }, () {
            controller.text = "";
            price = "0";
            volum = 0;
            // placeOrderBloc.add(
            //     PlaceOrderGetAll(symbol: "", accountNo: accountNo, price: 0));
            Navigator.pop(context);
            Navigator.pop(context);
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PlaceOrderProvider(
                      // stockSymbol: "BID",

                      priorClose: 0.0,
                      // priceboardItemModel: priceboardItemModel,
                      stockOrderType: StockOrderType.BUY),
                ));
          });
          orderBookBloc.emit(NewOrderInitial());
        } else if (state is NewOrderBeforeDayDone) {
          Navigator.pop(context);
          if (isNumberic(price)) {
            placeOrderDoneDialog(context, accountNo, stockSymbol,
                double.parse(price), volum, stockOrderType, () {
              Navigator.pushNamedAndRemoveUntil(
                  context, '/home', arguments: [2, 1], (route) => false);
            }, () {
              Navigator.pop(context);
            }, () {
              controller.text = "";
              price = "0";
              volum = 0;
              placeOrderBloc.add(
                  PlaceOrderGetAll(symbol: "", accountNo: accountNo, price: 0));
              Navigator.pop(context);
            });
          } else {
            placeOrderDoneDialog(
                context, accountNo, stockSymbol, 0, volum, stockOrderType, () {
              Navigator.pushNamedAndRemoveUntil(
                  context, '/home', arguments: [2, 1], (route) => false);
            }, () {
              Navigator.pop(context);
            }, () {
              controller.text = "";
              price = "0";
              volum = 0;
              placeOrderBloc.add(
                  PlaceOrderGetAll(symbol: "", accountNo: accountNo, price: 0));
              Navigator.pop(context);
            });
          }
          orderBookBloc.emit(NewOrderInitial());
        } else if (state is NewOrderExpiredSessionId) {
          CustomDialogUtils.customDialog(
              context, "Lỗi!!!", "Đã quá hạn đăng nhập", null);
          orderBookBloc.emit(NewOrderInitial());
          // ShowToarCustom().showError("Đã quá hạn đăng nhập");
        } else if (state is OrderBookError) {
          // if (state.codeError == null) {
          //   if (state.codeError == null) {
          //     ShowToarCustom().showError("Error: " + state.message!);
          //   } else {
          //     ShowToarCustom().showError(
          //         "Error: " + getCodeECS(int.parse(state.codeError!)));
          //   }
          // } else {
          //   ShowToarCustom().showError(
          //       "Error: " + getCodeECS(int.parse(state.codeError!)));
          // }
          print("OrderBookError retcode: " + state.codeError.toString());
          showErrorDialog(
              context, getCodeECS(int.parse(state.codeError ?? "2")), () {
            Navigator.pop(context);
          });
          orderBookBloc.emit(NewOrderInitial());
        } else if (state is ChangeOrderBookError) {
          if (state.codeError == null) {
            showErrorDialog(context, state.message ?? "", () {
              Navigator.pop(context);
            });
          } else {
            showErrorDialog(
                context, getCodeECS(int.parse(state.codeError ?? "2")), () {
              Navigator.pop(context);
            });
          }

          orderBookBloc.emit(OrderBookInitial());
        } else if (state is ChangeOrderBookDone) {
          Navigator.pop(context);
          placeOrderDoneDialog(context, accountNo, stockSymbol,
              double.parse(price), volum, stockOrderType, () {
            Navigator.pushNamedAndRemoveUntil(
                context, '/home', arguments: [2, 0], (route) => false);
          }, () {
            Navigator.pop(context);
          }, () {
            Navigator.pop(context);
            // controller.text = "";
            // price = 0;
            // volum = 0;
            // widget.placeOrderBloc.add(
            //     PlaceOrderGetAll(symbol: "", accountNo: accountNo, price: 0));
            // Navigator.pop(context);
          });
          // Navigator.pushNamedAndRemoveUntil(
          //     context, '/home', arguments: 2, (route) => false);
          ShowToarCustom().showDone("Đã sửa thành công");
        } else if (state is ChangeOrderBeforeDayBookDone) {
          Navigator.pop(context);
          ShowToarCustom().showDone("Đã sửa thành công");
          placeOrderDoneDialog(context, accountNo, stockSymbol,
              double.parse(price), volum, stockOrderType, () {
            Navigator.pushNamedAndRemoveUntil(
                context, '/home', arguments: [2, 1], (route) => false);
          }, () {
            Navigator.pop(context);
          }, () {
            Navigator.pop(context);
            // controller.text = "";
            // price = 0;
            // volum = 0;
            // widget.placeOrderBloc.add(
            //     PlaceOrderGetAll(symbol: "", accountNo: accountNo, price: 0));
            // Navigator.pop(context);
          });
        }
      },
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Opacity(
          opacity: 1,
          child: InkWell(
            onTap: _eventClickButton,

            //  _eventClickButton,
            child: ButtonCustom(
              stockOrderType: stockOrderType,
              width: double.infinity,
            ),
          ),
        ),
      ),
    );
  }

  _eventClickButton() {
    print("marketStatus: " + marketStatus.toString());
    if (isNumberic(price) == false) {
      if (volum == 0) {
        showErrorDialog(context, LocaleKeys.ECI003.tr(), () {
          Navigator.pop(context);
        });
      } else if (price == '0') {
        showErrorDialog(context, LocaleKeys.ECI414.tr(), () {
          Navigator.pop(context);
        });
      } else if (volum % 100 != 0) {
        showErrorDialog(context, LocaleKeys.ECI013.tr(), () {
          Navigator.pop(context);
        });
      } else if (marketStatus == MARKET_STATUS.READY && price == "MTL") {
        showErrorDialog(context, LocaleKeys.ECI414.tr(), () {
          Navigator.pop(context);
        });
      } else if (marketStatus == MARKET_STATUS.READY && price == "MOK") {
        showErrorDialog(context, LocaleKeys.ECI412.tr(), () {
          Navigator.pop(context);
        });
      } else if (marketStatus == MARKET_STATUS.READY && price == "MAK") {
        showErrorDialog(context, LocaleKeys.ECI413.tr(), () {
          Navigator.pop(context);
        });
      } else if (marketStatus == MARKET_STATUS.READY && price == "MP") {
        showErrorDialog(context, LocaleKeys.ECI231.tr(), () {
          Navigator.pop(context);
        });
      } else {
        if (marketStatus != MARKET_STATUS.NIGHT) {
          if (stockOrderType == StockOrderType.SELL) {
            if (volum > stockBalanceResponse!.result!.volCanSell!) {
              showErrorDialog(context, LocaleKeys.ECI017.tr(), () {
                Navigator.pop(context);
              });
            } else {
              _eventToDayNewOrder(price, orderBookBloc);
            }
          } else if (stockOrderType == StockOrderType.BUY) {
            if (volum > cashBalanceRespone!.result!.purchasePower!) {
              showErrorDialog(context, LocaleKeys.ECI345.tr(), () {
                Navigator.pop(context);
              });
            } else {
              _eventToDayNewOrder(price, orderBookBloc);
            }
          } else if (stockOrderType == StockOrderType.REPAIRSELL) {
            if (volum > stockBalanceResponse!.result!.volCanSell!) {
              showErrorDialog(context, LocaleKeys.ECI017.tr(), () {
                Navigator.pop(context);
              });
            } else {
              _eventEdit(double.parse(price), price, orderBookBloc);
            }
          } else if (stockOrderType == StockOrderType.REPAIRBUY) {
            if (volum > cashBalanceRespone!.result!.purchasePower!) {
              showErrorDialog(context, LocaleKeys.ECI345.tr(), () {
                Navigator.pop(context);
              });
            } else {
              _eventEdit(double.parse(price), price, orderBookBloc);
            }
          } else {
            _eventEdit(double.parse(price), price, orderBookBloc);
          }
        } else {
          if (stockOrderType == StockOrderType.BUY) {
            if (volum > cashBalanceRespone!.result!.purchasePower!) {
              showErrorDialog(context, LocaleKeys.ECI345.tr(), () {
                Navigator.pop(context);
              });
            } else
              switch (price) {
                case "MTL":
                  showErrorDialog(context, LocaleKeys.ECI414.tr(), () {
                    Navigator.pop(context);
                  });
                  break;
                case "MOK":
                  showErrorDialog(context, LocaleKeys.ECI412.tr(), () {
                    Navigator.pop(context);
                  });
                  break;
                case "MAK":
                  showErrorDialog(context, LocaleKeys.ECI413.tr(), () {
                    Navigator.pop(context);
                  });
                  break;
                case "MP":
                  showErrorDialog(context, LocaleKeys.ECI231.tr(), () {
                    Navigator.pop(context);
                  });
                  break;

                default:
                  _eventNightDayNewOrder(price, orderBookBloc);
                  break;
              }
          } else if (stockOrderType == StockOrderType.SELL) {
            if (volum > stockBalanceResponse!.result!.volCanSell!) {
              showErrorDialog(context, LocaleKeys.ECI017.tr(), () {
                Navigator.pop(context);
              });
            } else {
              switch (listMarketModel[indexStock].orderType[select].name) {
                case "MTL":
                  showErrorDialog(context, LocaleKeys.ECI414.tr(), () {
                    Navigator.pop(context);
                  });
                  break;
                case "MOK":
                  showErrorDialog(context, LocaleKeys.ECI412.tr(), () {
                    Navigator.pop(context);
                  });
                  break;
                case "MAK":
                  showErrorDialog(context, LocaleKeys.ECI413.tr(), () {
                    Navigator.pop(context);
                  });
                  break;
                case "MP":
                  showErrorDialog(context, LocaleKeys.ECI231.tr(), () {
                    Navigator.pop(context);
                  });
                  break;

                default:
                  _eventNightDayNewOrder(price, orderBookBloc);
                  break;
              }
            }
          } else {
            if (stockOrderType == StockOrderType.REPAIRBUY) {
              if (volum > cashBalanceRespone!.result!.purchasePower!) {
                showErrorDialog(context, LocaleKeys.ECI345.tr(), () {
                  Navigator.pop(context);
                });
              } else {
                switch (listMarketModel[indexStock].orderType[select].name) {
                  case "MTL":
                    showErrorDialog(context, LocaleKeys.ECI414.tr(), () {
                      Navigator.pop(context);
                    });
                    break;
                  case "MOK":
                    showErrorDialog(context, LocaleKeys.ECI412.tr(), () {
                      Navigator.pop(context);
                    });
                    break;
                  case "MAK":
                    showErrorDialog(context, LocaleKeys.ECI413.tr(), () {
                      Navigator.pop(context);
                    });
                    break;
                  case "MP":
                    showErrorDialog(context, LocaleKeys.ECI231.tr(), () {
                      Navigator.pop(context);
                    });
                    break;

                  default:
                    _eventEditNO(
                        listMarketModel[indexStock].orderType[select].name,
                        orderBookBloc);
                    break;
                }
              }
            } else {
              if (volum > cashBalanceRespone!.result!.volCanSell!) {
                showErrorDialog(context, LocaleKeys.ECI017.tr(), () {
                  Navigator.pop(context);
                });
              } else {
                switch (listMarketModel[indexStock].orderType[select].name) {
                  case "MTL":
                    showErrorDialog(context, LocaleKeys.ECI414.tr(), () {
                      Navigator.pop(context);
                    });
                    break;
                  case "MOK":
                    showErrorDialog(context, LocaleKeys.ECI412.tr(), () {
                      Navigator.pop(context);
                    });
                    break;
                  case "MAK":
                    showErrorDialog(context, LocaleKeys.ECI413.tr(), () {
                      Navigator.pop(context);
                    });
                    break;
                  case "MP":
                    showErrorDialog(context, LocaleKeys.ECI231.tr(), () {
                      Navigator.pop(context);
                    });
                    break;

                  default:
                    _eventEditNO(
                        listMarketModel[indexStock].orderType[select].name,
                        orderBookBloc);
                    break;
                }
              }
            }
          }
        }
      }
    } else {
      if (volum == 0) {
        showErrorDialog(context, LocaleKeys.ECI003.tr(), () {
          Navigator.pop(context);
        });
      } else if (price == '0') {
        showErrorDialog(context, LocaleKeys.ECI414.tr(), () {
          Navigator.pop(context);
        });
      } else if (volum % 100 != 0) {
        showErrorDialog(context, LocaleKeys.ECI013.tr(), () {
          Navigator.pop(context);
        });
      } else if (double.parse(price) > ceiling / 1000) {
        //báo lỗi nếu giá lớn hơn giá trần
        showErrorDialog(context, LocaleKeys.ECI008.tr(), () {
          Navigator.pop(context);
        });
      } else if (double.parse(price) < floor / 1000) {
        print(price.toString() + " vs " + floor.toString());
        // print("price < min");
        //báo lỗi nếu giá thấp hơn giá sàn
        showErrorDialog(context, LocaleKeys.ECI009.tr(), () {
          Navigator.pop(context);
        });
      } else {
        if (marketStatus != MARKET_STATUS.NIGHT) {
          if (stockOrderType == StockOrderType.SELL) {
            if (volum > stockBalanceResponse!.result!.volCanSell!) {
              showErrorDialog(context, LocaleKeys.ECI017.tr(), () {
                Navigator.pop(context);
              });
            } else {
              _eventToDayNewOrder(price, orderBookBloc);
            }
          } else if (stockOrderType == StockOrderType.BUY) {
            if (volum > cashBalanceRespone!.result!.purchasePower!) {
              showErrorDialog(context, LocaleKeys.ECI345.tr(), () {
                Navigator.pop(context);
              });
            } else {
              _eventToDayNewOrder(price, orderBookBloc);
            }
          } else if (stockOrderType == StockOrderType.REPAIRSELL) {
            if (volum > stockBalanceResponse!.result!.volCanSell!) {
              showErrorDialog(context, LocaleKeys.ECI017.tr(), () {
                Navigator.pop(context);
              });
            } else {
              _eventEdit(double.parse(price), price, orderBookBloc);
            }
          } else if (stockOrderType == StockOrderType.REPAIRBUY) {
            if (volum > cashBalanceRespone!.result!.purchasePower!) {
              showErrorDialog(context, LocaleKeys.ECI345.tr(), () {
                Navigator.pop(context);
              });
            } else {
              _eventEdit(double.parse(price), price, orderBookBloc);
            }
          } else {
            _eventEdit(double.parse(price), price, orderBookBloc);
          }
        } else {
          if (stockOrderType == StockOrderType.BUY) {
            if (volum > cashBalanceRespone!.result!.purchasePower!) {
              showErrorDialog(context, LocaleKeys.ECI345.tr(), () {
                Navigator.pop(context);
              });
            } else
              _eventNightDayNewOrder(price, orderBookBloc);
          } else if (stockOrderType == StockOrderType.SELL) {
            if (volum > stockBalanceResponse!.result!.volCanSell!) {
              showErrorDialog(context, LocaleKeys.ECI017.tr(), () {
                Navigator.pop(context);
              });
            } else {
              _eventNightDayNewOrder(price, orderBookBloc);
            }
          } else {
            if (stockOrderType == StockOrderType.REPAIRBUY) {
              if (volum > cashBalanceRespone!.result!.purchasePower!) {
                showErrorDialog(context, LocaleKeys.ECI345.tr(), () {
                  Navigator.pop(context);
                });
              } else {
                _eventEditNO(listMarketModel[indexStock].orderType[select].name,
                    orderBookBloc);
              }
            } else {
              if (volum > cashBalanceRespone!.result!.volCanSell!) {
                showErrorDialog(context, LocaleKeys.ECI017.tr(), () {
                  Navigator.pop(context);
                });
              } else {
                _eventEditNO(listMarketModel[indexStock].orderType[select].name,
                    orderBookBloc);
              }
            }
          }
        }
      }
    }
  }

  Future<void> _eventToDayNewOrder(String price, OrderBookBloc orderBookBloc) {
    print("price: " + price.toString());
    if (checkGroupOrder) {
      return Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => GroupOrderScreen(
                  toDayNewListOrderResponse: toDayNewListOrderResponse,
                  orderBookBloc: orderBookBloc,
                  stockSymbol: stockSymbol,
                  marketStatus: marketStatus!,
                  stockOrderType: stockOrderType,
                  accountNo: accountNo,
                  market: market,
                  orderTypes: listMarketModel[indexStock],
                  indexType: select,
                  price: double.parse(price),
                  volume: volum,
                  celling: ceiling,
                  floor: floor,
                )),
      );
    } else {
      print("duyyyyyyyy0: " + priceStepRangeResponse!.item!.length.toString());
      for (int i = 0; i < priceStepRangeResponse!.item!.length; i++) {
        print("duyyyyyyyy1");
        if (priceStepRangeResponse!.item![i].stockType ==
            stockInformationResponse!.result!.stockType) {
          print("duyyyyyyyy");
          if (volum >= priceStepRangeResponse!.item![i].maxVol!) {
            List<GroupOrderModel> listGroupOrderModel = getlistGroupOrder(volum,
                priceStepRangeResponse!.item![i].maxVol ?? 0, num.parse(price));
            return Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => StatiscalGroupProvider(
                    // toDayNewListOrderResponse: toDayNewListOrderResponse,
                    orderBookBloc: orderBookBloc,
                    marketStatus: marketStatus!,
                    stockSymbol: stockSymbol,
                    stockOrderType: stockOrderType,
                    accountNo: accountNo,
                    market: market,
                    orderTypes: listMarketModel[indexStock],
                    indexType: select,
                    price: num.parse(price),
                    volume: volum,
                    totalVolume: volum,
                    value: totalNum(),
                    volumeOrder: listGroupOrderModel.length,
                    listGroupOrderModel: listGroupOrderModel),
              ),
            );
          }
          ;
        }
      }
      if (isNumberic(price) == true) {
        return showDialogImportPin(
            context,
            stockOrderType,
            accountNo,
            stockSymbol,
            double.parse(price),
            volum,
            //marketStatus!,
            "LO", (pin, savePin) {
          print("pin: " + pin);

          orderBookBloc.add(
            ToDayNewOrder(
                market: market,
                accountNo: accountNo,
                price:
                    price.toString(), //xét điều kiện để lấy giá trị của price,
                publishVol: volum.convertNumber(),
                secSymbol: stockSymbol.toString(),
                side: stockOrderType == StockOrderType.BUY ? "B" : "S",
                volume: volum.toStringAsFixed(0),
                conPrice: "",
                pin: pin,
                savePin: savePin),
          );
        });
      } else {
        return showDialogImportPin(
            context,
            stockOrderType,
            accountNo,
            stockSymbol,
            0,
            volum,
            //marketStatus!,
            price, (pin, savePin) {
          print("pin: " + pin);
          // Navigator.pop(context);
          orderBookBloc.add(
            ToDayNewOrder(
                market: market,
                accountNo: accountNo,
                price: '0', //xét điều kiện để lấy giá trị của price,
                publishVol: volum.convertNumber(),
                secSymbol: stockSymbol.toString(),
                side: stockOrderType == StockOrderType.BUY ? "B" : "S",
                volume: volum.toStringAsFixed(0),
                conPrice: searchConPrice(price).code,
                pin: pin,
                savePin: savePin),
          );
        });
      }
    }
  }

  Future<void> _eventEdit(
      double _price, String orderType, OrderBookBloc orderBookBloc) {
    print("price: " + _price.toString());
    if (checkGroupOrder) {
      return Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => GroupOrderScreen(
                  toDayNewListOrderResponse: toDayNewListOrderResponse,
                  orderBookBloc: orderBookBloc,
                  marketStatus: marketStatus!,
                  stockSymbol: stockSymbol,
                  stockOrderType: stockOrderType,
                  accountNo: accountNo,
                  market: market,
                  orderTypes: listMarketModel[indexStock],
                  indexType: select,
                  price: double.parse(price),
                  volume: volum,
                  celling: ceiling,
                  floor: floor,
                )),
      );
    } else {
      if (orderType == "LO") {
        return showDialogImportPin(
            context,
            stockOrderType,
            accountNo,
            stockSymbol,
            _price,
            volum,
            //marketStatus!,
            listMarketModel[indexStock].orderType[select].name, (pin, savePin) {
          print("pin: " + pin);
          // Navigator.pop(context);
          orderBookBloc.add(ChangeOrder(
              accountNo: accountNo,
              side: stockOrderType == StockOrderType.REPAIRSELL ? "S" : "B",
              pin: pin,
              savePin: savePin,
              id: id.toString(),
              newPrice:
                  price.toString(), //xét điều kiện để lấy giá trị của price,
              newVolume: volum,
              newSymbol: stockSymbol.toString()));
        });
      } else {
        return showDialogImportPin(
            context,
            stockOrderType,
            accountNo,
            stockSymbol,
            double.parse(
                stockInformationResponse!.result!.ceilingPrice.toString()),
            volum,
            //marketStatus!,
            listMarketModel[indexStock].orderType[select].name, (pin, savePin) {
          print("pin: " + pin);
          // Navigator.pop(context);
          orderBookBloc.add(ChangeOrder(
              accountNo: accountNo,
              side: stockOrderType == StockOrderType.REPAIRSELL ? "S" : "B",
              pin: pin,
              savePin: savePin,
              id: id.toString(),
              newPrice: '0', //xét điều kiện để lấy giá trị của price,
              newVolume: volum,
              newSymbol: stockSymbol.toString()));
        });
      }
    }
  }

  Future<void> _eventEditNO(String orderType, OrderBookBloc orderBookBloc) {
    if (checkGroupOrder) {
      return Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => GroupOrderScreen(
                  toDayNewListOrderResponse: toDayNewListOrderResponse,
                  orderBookBloc: orderBookBloc,
                  stockSymbol: stockSymbol,
                  marketStatus: marketStatus!,
                  stockOrderType: stockOrderType,
                  accountNo: accountNo,
                  market: market,
                  orderTypes: listMarketModel[indexStock],
                  indexType: select,
                  price: double.parse(price),
                  volume: volum,
                  celling: ceiling,
                  floor: floor,
                )),
      );
    } else {
      if (orderType == "LO") {
        return showDialogImportPin(
            context,
            stockOrderType,
            accountNo,
            stockSymbol,
            double.parse(
                stockInformationResponse!.result!.ceilingPrice.toString()),
            volum,
            //marketStatus!,
            listMarketModel[indexStock].orderType[select].name, (pin, savePin) {
          print("pin: " + pin);
          // Navigator.pop(context);
          orderBookBloc.add(ChangeOrderBeforeDay(
              market: market,
              accountNo: accountNo,
              side: stockOrderType == StockOrderType.REPAIRSELL ? "S" : "B",
              pin: pin,
              savePin: savePin,
              id: id.toString(),
              newPrice:
                  price.toString(), //xét điều kiện để lấy giá trị của price,
              newVolume: volum.convertNumber(),
              newSymbol: stockSymbol.toString()));
        });
      } else {
        return showDialogImportPin(
            context,
            stockOrderType,
            accountNo,
            stockSymbol,
            double.parse(
                stockInformationResponse!.result!.ceilingPrice.toString()),
            volum,
            //marketStatus!,
            listMarketModel[indexStock].orderType[select].name, (pin, savePin) {
          print("pin: " + pin);
          // Navigator.pop(context);
          orderBookBloc.add(ChangeOrderBeforeDay(
              market: market,
              accountNo: accountNo,
              side: stockOrderType == StockOrderType.REPAIRSELL ? "S" : "B",
              pin: pin,
              savePin: savePin,
              id: id.toString(),
              newPrice: "0", //xét điều kiện để lấy giá trị của price,
              newVolume: volum.convertNumber(),
              newSymbol: stockSymbol.toString()));
        });
      }
    }
  }

  List<GroupOrderModel> getlistGroupOrder(
    num vol,
    num max,
    num price,
  ) {
    num hieuso = 0;
    List<GroupOrderModel> listGroupOrderModel = [];
    print("vol/max= " + ((vol / max).toInt()).toString());
    for (int i = 0; i < vol / max - 1; i++) {
      listGroupOrderModel.add(GroupOrderModel(
          id: i + 1,
          vol: max.toInt(),
          price: price,
          check: true,
          status: "-1"));
    }

    if (vol % max != 0) {
      listGroupOrderModel.add(GroupOrderModel(
          id: listGroupOrderModel.length + 1,
          vol: int.parse(
              (vol - (max * (listGroupOrderModel.length))).toStringAsFixed(0)),
          price: price,
          check: true,
          status: "-1"));
    }
    return listGroupOrderModel;
  }

  Future<void> _eventNightDayNewOrder(
      String price, OrderBookBloc orderBookBloc) {
    if (checkGroupOrder) {
      return Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => GroupOrderScreen(
                  toDayNewListOrderResponse: toDayNewListOrderResponse,
                  orderBookBloc: orderBookBloc,
                  stockSymbol: stockSymbol,
                  stockOrderType: stockOrderType,
                  accountNo: accountNo,
                  market: market,
                  marketStatus: marketStatus!,
                  orderTypes: listMarketModel[indexStock],
                  indexType: select,
                  price: double.parse(price),
                  volume: volum,
                  celling: ceiling,
                  floor: floor,
                )),
      );
    } else {
      for (int i = 0; i < priceStepRangeResponse!.item!.length; i++) {
        if (priceStepRangeResponse!.item![i].stockType ==
            stockInformationResponse!.result!.stockType) {
          if (volum >= priceStepRangeResponse!.item![i].maxVol!) {
            List<GroupOrderModel> listGroupOrderModel = getlistGroupOrder(
                volum,
                priceStepRangeResponse!.item![i].maxVol ?? 0,
                double.parse(price));
            return Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => StatiscalGroupProvider(
                    orderBookBloc: orderBookBloc,
                    marketStatus: marketStatus!,
                    stockSymbol: stockSymbol,
                    stockOrderType: stockOrderType,
                    accountNo: accountNo,
                    market: market,
                    orderTypes: listMarketModel[indexStock],
                    indexType: select,
                    price: double.parse(price),
                    volume: volum,
                    totalVolume: volum,
                    value: totalNum(),
                    volumeOrder: listGroupOrderModel.length,
                    listGroupOrderModel: listGroupOrderModel),
              ),
            );
          }
          ;
        }
      }
      if (isNumberic(price)) {
        return showDialogImportPin(
            context,
            stockOrderType,
            accountNo,
            stockSymbol,
            double.parse(price),
            volum,
            //marketStatus!,
            "LO", (pin, savePin) {
          // print("NightDayNewOrder price: " +
          //     price.convertNumber() +
          //     "symbol " +
          //     stockSymbol.toString());
          // Navigator.pop(context);
          orderBookBloc.add(NightDayNewOrder(
              market: market,
              conPrice: listMarketModel[indexStock].orderType[select].code,
              accountNo: accountNo,
              price: price, //xét điều kiện để lấy giá trị của price,
              secSymbol: stockSymbol.toString(),
              side: stockOrderType == StockOrderType.BUY ? "B" : "S",
              volume: volum.toStringAsFixed(0),
              pin: pin,
              savePin: savePin));
        });
      } else {
        return showDialogImportPin(
            context,
            stockOrderType,
            accountNo,
            stockSymbol,
            0,
            volum,
            //marketStatus!,
            price, (pin, savePin) {
          // print("NightDayNewOrder price: " +
          //     price.convertNumber() +
          //     "symbol " +
          //     stockSymbol.toString());
          // Navigator.pop(context);
          orderBookBloc.add(NightDayNewOrder(
              market: market,
              conPrice: price,
              accountNo: accountNo,
              price: "0", //xét điều kiện để lấy giá trị của price,
              secSymbol: stockSymbol.toString(),
              side: stockOrderType == StockOrderType.BUY ? "B" : "S",
              volume: volum.toStringAsFixed(0),
              pin: pin,
              savePin: savePin));
        });
      }
    }
  }

  dialogError(String text) {
    return dialogNotification(
        context,
        LocaleKeys.notification.tr(),
        Container(
          padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
          height: 40,
          child: Center(
              child: Text(
            text,
            textAlign: TextAlign.center,
            style: GlobalStyles.normalStyle.copyWith(
              color: ColorConstants().grey6MBKE,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          )),
        ),
        () {},
        true);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    orderBookBloc.emit(NewOrderInitial());
    super.dispose();
  }
}
