import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinbox/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/enums/webTrandingStatus.dart';
import 'package:msvn/src/screens/place_order/model/group_order_model.dart';
import 'package:msvn/src/screens/place_order/sub_screen/statiscal_group_provider.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/modules/order_book/model/to_day_new_list_order_moldel.dart';

import '../../put_through/widget/custom_swicth.dart';

class GroupOrderScreen extends StatefulWidget {
  ToDayNewListOrderResponse? toDayNewListOrderResponse;
  OrderBookBloc orderBookBloc;
  StockOrderType? stockOrderType;
  String stockSymbol;
  String accountNo;
  String market;
  num celling;
  num floor;
  MarketModel orderTypes;
  MARKET_STATUS marketStatus;
  double? price;
  double volume;
  int indexType;
  GroupOrderScreen(
      {super.key,
      this.toDayNewListOrderResponse,
      required this.orderBookBloc,
      this.stockOrderType,
      required this.stockSymbol,
      required this.accountNo,
      required this.market,
      required this.celling,
      required this.floor,
      required this.orderTypes,
      required this.marketStatus,
      this.price,
      required this.volume,
      required this.indexType});

  @override
  State<GroupOrderScreen> createState() => _GroupOrderScreenState();
}

class _GroupOrderScreenState extends State<GroupOrderScreen> {
  late StockOrderType stockOrderType;
  late String stockSymbol;
  late MarketModel orderTypes;
  late double price;
  late double volume;
  late int indexType;
  double volumeOrder = 1;
  double stepVolume = 0;
  double stepPrice = 0;
  List<PullDownMenuItem> listConPrice = [];
  getOrderType() {
    listConPrice.clear();

    for (int i = 0; i < orderTypes.orderType.length; i++) {
      listConPrice.add(
        PullDownMenuItem.selectable(
          title: orderTypes.orderType[i].name,
          selected: indexType == i ? true : false,
          onTap: () async {
            setState(() {
              indexType = i;
            });

            // print("ggg" +
            //     listMarketModel[indexStock].orderType[select].name);
            getOrderType();
          },
        ),
      );
    }
  }

  num _getTotal() {
    num total = 0;
    for (int i = 0; i < volumeOrder; i++) {
      total = total + (volume + i * stepVolume) * (price + i * stepPrice);
    }
    return total * 1000;
  }

  num _getVolume() {
    num total = 0;
    for (int i = 0; i < volumeOrder; i++) {
      total = total + (volume + i * stepVolume);
    }
    return total;
  }

  @override
  void initState() {
    stockOrderType = widget.stockOrderType ?? StockOrderType.BUY;
    stockSymbol = widget.stockSymbol;
    orderTypes = widget.orderTypes;
    price = widget.price ?? 0;
    volume = widget.volume;
    indexType = widget.indexType;
    getOrderType();
    // TODO: implement initState
    super.initState();
  }

  // StockOrderType stockOrderType = StockOrderType.BUY;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: ColorConstants.darkScaffoldBackgroundColor,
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
                  color: ColorConstants().white1MBKE,
                  fontSize: 24,
                  fontWeight: FontWeight.w500)),
          actions: [
            Padding(
              padding: EdgeInsets.all(10.0),
              child: CustomSwicth(
                index: stockOrderType,
                onTap: () {
                  if (stockOrderType == StockOrderType.BUY) {
                    stockOrderType = StockOrderType.SELL;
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
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              SizedBox(
                height: 5,
              ),
              Padding(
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
                        height: 35,
                        decoration: BoxDecoration(
                          color: ColorConstants.grey1MBKED.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Center(
                          child: Text(
                            widget.stockSymbol,
                            style:
                                GlobalStyles.boldStyle.copyWith(fontSize: 16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: GetSize().getWidth(context) / 3,
                      child: AutoSizeText(LocaleKeys.volume.tr(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 14)),
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.only(left: 5, right: 5),
                        decoration: BoxDecoration(
                          color: ColorConstants.grey1MBKED.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: SpinBox(
                          // enableInteractiveSelection: true,
                          // validator: (val) {
                          //   print("SpinBox validator");
                          // },
                          beforeChange: () {
                            print("SpinBox beforeChange");
                          },
                          // afterChange: () {
                          //   print("SpinBox afterChange");
                          // },
                          canChange: (value) {
                            print("SpinBox canChange");
                            return true;
                          },
                          // enabled: stockSymbol == "" ||
                          //         listMarketModel[indexStock]
                          //                 .orderType[select]
                          //                 .name !=
                          //             "LO"
                          //     ? false
                          //     : true,
                          //  stockSymbol != ""
                          //     ? listMarketModel[indexStock]
                          //                 .orderType[select]
                          //                 .name !=
                          //             "LO"
                          //         ? true
                          //         : false
                          //     : false,
                          // readOnly: stockSymbol != ""
                          //     ? listMarketModel[indexStock]
                          //                 .orderType[select]
                          //                 .name !=
                          //             "LO"
                          //         ? true
                          //         : false
                          //     : false,
                          // showButtons: stockSymbol != ""
                          //     ? listMarketModel[indexStock]
                          //                 .orderType[select]
                          //                 .name ==
                          //             "LO"
                          //         ? true
                          //         : false
                          //     : false,
                          //  stockSymbol != ""
                          //     ? listMarketModel[indexStock].orderType[select] != "LO"
                          //         ? false
                          //         : true
                          //     : false,
                          decoration: InputDecoration(
                            border: InputBorder.none, isDense: true,
                            // isCollapsed: true,
                          ),
                          value: volume,
                          iconColor:
                              MaterialStateProperty.resolveWith((states) {
                            // If the button is pressed, return green, otherwise blue

                            return ColorConstants().white1MBKE;
                          }),
                          onChanged: (value) {
                            // print("GetCashBalance onChanged");
                            setState(() {
                              volume = value;
                            });

                            // print(price);
                            // placeOrderBloc.add(PlaceOrderGetCashBalance(
                            //     symbol: stockSymbol,
                            //     accountNo: accountNo,
                            //     price: double.parse(price.toString())));
                          },

                          //min: min,
                          // value: price,
                          max: double.infinity,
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
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: GetSize().getWidth(context) / 3,
                      child: AutoSizeText(LocaleKeys.order_Type.tr(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 16)),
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
                            buttonBuilder: (context, showMenu) =>
                                CupertinoButton(
                                    minSize: 30,
                                    onPressed: showMenu,
                                    padding: EdgeInsets.zero,
                                    child: Text(
                                      orderTypes.orderType[indexType].name,
                                      style: GlobalStyles.boldStyle
                                          .copyWith(color: Colors.white),
                                    )),
                          )),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: GetSize().getWidth(context) / 3,
                      child: AutoSizeText(LocaleKeys.price.tr() + " (x1000)",
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 14)),
                    ),
                    Expanded(
                      child: Container(
                          padding: EdgeInsets.only(left: 5, right: 5),
                          decoration: BoxDecoration(
                            color: ColorConstants.grey1MBKED.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: orderTypes.orderType[indexType].name == "LO"
                              ? SpinBox(
                                  enableInteractiveSelection: true,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    isDense: true,
                                  ),
                                  iconColor: MaterialStateProperty.resolveWith(
                                      (states) {
                                    return ColorConstants().white1MBKE;
                                  }),
                                  onChanged: (value) {
                                    setState(() {
                                      price = value;
                                    });
                                  },
                                  value: price,
                                  decimals: 2,
                                  step: 0.1,
                                  textStyle: GlobalStyles.normalStyle.copyWith(
                                      color: ColorConstants().white1MBKE,
                                      fontWeight: FontWeight.normal),
                                )
                              : SizedBox(
                                  height: 32,
                                  child: Center(
                                    child: Text(
                                      "-",
                                      style: GlobalStyles.normalStyle.copyWith(
                                          color: ColorConstants().grey6MBKE,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                )),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: GetSize().getWidth(context) / 3,
                      child: AutoSizeText(LocaleKeys.number_of_orders.tr(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 14)),
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.only(left: 5, right: 5),
                        decoration: BoxDecoration(
                          color: ColorConstants.grey1MBKED.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: SpinBox(
                          enableInteractiveSelection: true,
                          beforeChange: () {
                            print("SpinBox beforeChange");
                          },
                          canChange: (value) {
                            if (value < 1) {
                              print("value <1 ");
                              setState(() {
                                volumeOrder = 1;
                              });
                              print("value volume order: " +
                                  volumeOrder.toString());
                            }
                            return true;
                          },
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                          ),
                          iconColor:
                              MaterialStateProperty.resolveWith((states) {
                            return ColorConstants().white1MBKE;
                          }),

                          onChanged: (value) {
                            print("value " + value.toString());
                            setState(() {
                              volumeOrder = value;
                            });
                          },
                          value: volumeOrder,
                          decimals: 0,
                          // min: 1,
                          max: 15,
                          step: 1,
                          textStyle: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontWeight: FontWeight.normal),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: GetSize().getWidth(context) / 3,
                      child: AutoSizeText(LocaleKeys.step_volume.tr(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 14)),
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.only(left: 5, right: 5),
                        decoration: BoxDecoration(
                          color: ColorConstants.grey1MBKED.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: SpinBox(
                          enabled: volumeOrder == 1 ? false : true,
                          enableInteractiveSelection: true,
                          beforeChange: () {
                            print("SpinBox beforeChange");
                          },
                          canChange: (value) {
                            print("SpinBox canChange");
                            return true;
                          },
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                          ),
                          iconColor:
                              MaterialStateProperty.resolveWith((states) {
                            return volumeOrder == 1
                                ? ColorConstants().grey6MBKE
                                : ColorConstants().white1MBKE;
                          }),
                          onChanged: (value) {
                            setState(() {
                              stepVolume = value;
                            });
                          },
                          max: double.infinity,
                          value: stepVolume,
                          decimals: 0,
                          step: 100,
                          textStyle: GlobalStyles.normalStyle.copyWith(
                              color: volumeOrder == 1
                                  ? ColorConstants().grey6MBKE
                                  : ColorConstants().white1MBKE,
                              fontWeight: FontWeight.normal),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: GetSize().getWidth(context) / 3,
                      child: AutoSizeText(LocaleKeys.step_price.tr(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 14)),
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.only(left: 5, right: 5),
                        decoration: BoxDecoration(
                          color: ColorConstants.grey1MBKED.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: SpinBox(
                          enabled: volumeOrder == 1 ? false : true,
                          enableInteractiveSelection: true,
                          decoration: InputDecoration(
                            border: InputBorder.none, isDense: true,
                            // isCollapsed: true,
                          ),
                          iconColor:
                              MaterialStateProperty.resolveWith((states) {
                            return volumeOrder == 1
                                ? ColorConstants().grey6MBKE
                                : ColorConstants().white1MBKE;
                          }),
                          onChanged: (value) {
                            setState(() {
                              stepPrice = value;
                            });
                          },
                          value: stepPrice,
                          decimals: 2,
                          step: 0.1,
                          textStyle: GlobalStyles.normalStyle.copyWith(
                              color: volumeOrder == 1
                                  ? ColorConstants().grey6MBKE
                                  : ColorConstants().white1MBKE,
                              fontWeight: FontWeight.normal),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
                child: Text(
                  "(hint: -0.5/0.46)",
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().white1MBKE, fontSize: 16),
                  textAlign: TextAlign.end,
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: GetSize().getWidth(context) / 3,
                      child: AutoSizeText(LocaleKeys.total_volume.tr(),
                          maxFontSize: 18,
                          minFontSize: 14,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().white1MBKE)),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: 5, right: 5),
                        // height: 35,
                        // decoration: BoxDecoration(
                        //   color: ColorConstants.grey1MBKED.withOpacity(0.2),
                        //   borderRadius: BorderRadius.circular(5),
                        // ),
                        child: Text(
                          _getVolume().convertNumber(),
                          textAlign: TextAlign.end,
                          style: GlobalStyles.boldStyle.copyWith(
                              fontSize: 16, color: ColorConstants().white1MBKE),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: GetSize().getWidth(context) / 3,
                      child: AutoSizeText(LocaleKeys.value.tr(),
                          maxFontSize: 18,
                          minFontSize: 14,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().white1MBKE)),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: 5, right: 5),
                        child: Text(
                          _getTotal().convertNumber(),
                          textAlign: TextAlign.end,
                          style: GlobalStyles.boldStyle.copyWith(
                              fontSize: 16, color: ColorConstants().white1MBKE),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(15),
                child: Opacity(
                  opacity:
                      //  volum == 0 || price == 0 ? 0.3 :
                      1,
                  child: InkWell(
                      onTap: () {
                        if (volume < 1) {
                          showErrorDialog(context, LocaleKeys.ECI003.tr(), () {
                            Navigator.pop(context);
                          });
                        } else if (volume % 100 != 0) {
                          showErrorDialog(context, LocaleKeys.ECI013.tr(), () {
                            Navigator.pop(context);
                          });
                        } else if (volumeOrder < 1) {
                          showErrorDialog(context, LocaleKeys.ECI003.tr(), () {
                            Navigator.pop(context);
                          });
                        } else if (stepVolume % 100 != 0) {
                          showErrorDialog(context, LocaleKeys.ECI013.tr(), () {
                            Navigator.pop(context);
                          });
                        } else if (price * 1000 < widget.floor) {
                          showErrorDialog(context, LocaleKeys.ECI009.tr(), () {
                            Navigator.pop(context);
                          });
                        } else if (price * 1000 > widget.celling) {
                          showErrorDialog(context, LocaleKeys.ECI008.tr(), () {
                            Navigator.pop(context);
                          });
                        } else {
                          List<GroupOrderModel> listGroupOrderModel = [];
                          for (int i = 0; i < volumeOrder; i++) {
                            listGroupOrderModel.add(GroupOrderModel(
                                id: i + 1,
                                vol: int.parse((volume + stepVolume * i)
                                    .toStringAsFixed(0)),
                                price: double.parse(
                                    (price + stepPrice * i).toStringAsFixed(2)),
                                check: true,
                                status: "-1"));
                          }
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => StatiscalGroupProvider(
                                // toDayNewListOrderResponse:
                                //     widget.toDayNewListOrderResponse,
                                stockSymbol: stockSymbol,
                                orderBookBloc: widget.orderBookBloc,
                                stockOrderType: stockOrderType,
                                marketStatus: widget.marketStatus,
                                price: price,
                                volume: volume,
                                accountNo: widget.accountNo,
                                market: widget.market,
                                orderTypes: orderTypes,
                                indexType: indexType,
                                stepPrice: stepPrice,
                                stepVolume: stepVolume,
                                volumeOrder: volumeOrder,
                                totalVolume: _getVolume(),
                                value: _getTotal(),
                                listGroupOrderModel: listGroupOrderModel,
                              ),
                            ),
                          );
                        }
                      },
                      // volum == 0 ||
                      //         price ==
                      //             0 //nếu volumn=0 hoặc price=0 thì không có sự kiện
                      //     ? null
                      //     : _eventClickButton,
                      child: Container(
                          width: double.infinity,
                          height: 40,
                          decoration: BoxDecoration(
                            color: ColorConstants.yellow2MBKED,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Center(
                              child: AutoSizeText(
                            LocaleKeys.send_order.tr(),
                            style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: 18),
                          )))),
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
