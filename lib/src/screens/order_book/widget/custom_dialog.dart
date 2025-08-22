import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/code_RCC.dart';
import 'package:msvn/src/config/time_constants.dart';
import 'package:msvn/src/enums/orderChannel.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/screens/place_order/place_order_provider.dart';
import 'package:shared/modules/order_book/model/night_order_info_model.dart';
import 'package:shared/modules/order_book/model/order_book_model.dart';

Future<void> showDetailStockDialog(
    BuildContext context,
    ItemList? item,
    String status,
    NightOrderInfoItem? nightOrderInfoItem,
    Function()? onCancel) async {
  return showDialog<void>(
    context: context, useSafeArea: false,
    // barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      if (nightOrderInfoItem == null) {
        return ToDayDetailStock(
          item: item!,
          onCancel: onCancel,
          status: status,
        );
      } else {
        return BeforeDayDetailStock(
          nightOrderInfoItem: nightOrderInfoItem,
          onCancel: onCancel,
          status: status,
        );
      }
    },
  );
}

class ToDayDetailStock extends StatefulWidget {
  ItemList item;
  Function()? onCancel;
  String status;
  ToDayDetailStock(
      {super.key,
      required this.item,
      required this.onCancel,
      required this.status});

  @override
  State<ToDayDetailStock> createState() => _ToDayDetailStockState();
}

String changeTextWithType(String? a) {
  try {
    if (a == "S") {
      return LocaleKeys.sell.tr().toUpperCase();
    } else if (a == "B") {
      return LocaleKeys.BUY.tr().toUpperCase();
    } else {
      return "-";
    }
  } catch (e) {
    return "-";
  }
}

StockOrderType changeTypeRePairWithType(String? a) {
  try {
    if (a == "S") {
      return StockOrderType.REPAIRSELL;
    } else if (a == "B") {
      return StockOrderType.REPAIRBUY;
    } else {
      return StockOrderType.REPAIRBUY;
    }
  } catch (e) {
    return StockOrderType.REPAIRBUY;
  }
}

StockOrderType changeTypeWithType(String? a) {
  try {
    if (a == "S") {
      return StockOrderType.SELL;
    } else if (a == "B") {
      return StockOrderType.BUY;
    } else {
      return StockOrderType.BUY;
    }
  } catch (e) {
    return StockOrderType.BUY;
  }
}

Color changeColorWithType(String? a) {
  try {
    if (a == "S") {
      return ColorConstants().red2MBKE;
    } else if (a == "B") {
      return ColorConstants().green2MBKE;
    } else {
      return ColorConstants().white1MBKE;
    }
  } catch (e) {
    return ColorConstants().white1MBKE;
  }
}

String _getPrice(ItemList? itemList, NightOrderInfoItem? nightOrderInfoItem) {
  if (itemList != null) {
    if (itemList.conPrice != "" && itemList.conPrice != "M") {
      for (int i = 0; i < listConPrice.length; i++) {
        if (listConPrice[i].code == itemList.conPrice) {
          return listConPrice[i].name;
        }
      }
    } else if (itemList.conPrice == "M") {
      if (itemList.market == "O" || itemList.market == "V") {
        return listConPrice[3].name;
      } else {
        return listConPrice[4].name;
      }
    }
    return itemList.price.toString();
  } else {
    if (nightOrderInfoItem!.conPrice! != "" &&
        nightOrderInfoItem.conPrice != "M") {
      for (int i = 0; i < listConPrice.length; i++) {
        if (listConPrice[i].code == nightOrderInfoItem.conPrice!) {
          return listConPrice[i].name;
        }
      }
    } else if (nightOrderInfoItem.conPrice == "M") {
      if (nightOrderInfoItem.market == "O" ||
          nightOrderInfoItem.market == "V") {
        return listConPrice[3].name;
      } else {
        return listConPrice[4].name;
      }
    }
    return nightOrderInfoItem.price.toString();
  }
}

class _ToDayDetailStockState extends State<ToDayDetailStock> {
  DateTime datetime = DateTime.now();
  bool isReady() {
    bool isR = false;
    if (datetime.hour == 8 && datetime.minute == 45) {
      isR = true;
    }
    if (datetime.hour == 9 && datetime.minute == 0) {
      isR = true;
    }
    return isR;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.zero,
      backgroundColor: ColorConstants.darkScaffoldBackgroundColor,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      title: Column(
        children: [
          Stack(
            children: [
              Container(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("X",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 20)),
                ),
              ),
              Row(
                children: [
                  Text(
                    widget.item == null
                        ? "-"
                        : widget.item.side == null
                            ? "-"
                            : changeTextWithType(
                                widget.item.side.toString()), // loại lệnh
                    style: GlobalStyles.boldStyle.copyWith(
                        color:
                            changeColorWithType(widget.item.side.toString())),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    widget.item == null
                        ? "-"
                        : widget.item.secSymbol ?? "-", //Mã chứng khoán
                    style: GlobalStyles.boldStyle.copyWith(
                        color:
                            changeColorWithType(widget.item.side.toString())),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 10,
          )
        ],
      ),
      content: SizedBox(
        height: 300,
        width: GetSize().getWidth(context),
        child: Padding(
          padding: const EdgeInsets.only(left: 30, right: 30),
          child: Column(
            children: [
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text(
              //       LocaleKeys.symbol.tr(),
              //       style: GlobalStyles.boldStyle.copyWith(
              //           fontSize: 14, color: ColorConstants().grey1MBKE),
              //     ),
              //     Text(
              //       widget.item == null ? "-" : widget.item.secSymbol ?? "-",
              //       style: GlobalStyles.boldStyle.copyWith(
              //           color: ColorConstants().white1MBKE, fontSize: 14),
              //     )
              //   ],
              // ),
              // SizedBox(
              //   height: 5,
              // ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.id.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.item.orderNo.toString(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.status.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.status,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              SizedBox(
                width: double.infinity,
                child: Text(
                  getCodeRCC(int.parse(widget.item.orderRejectReason ?? '0')),
                  textAlign: TextAlign.end,
                  style: GlobalStyles.boldStyle
                      .copyWith(fontSize: 14, color: ColorConstants().red1MBKE),
                ),
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.market.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.item == null
                        ? "-"
                        : widget.item.market == null
                            ? "-"
                            : serchWithMarket(widget.item.market!.toString()) ==
                                    null
                                ? "-"
                                : serchWithMarket(
                                        widget.item.market!.toString())!
                                    .marketName,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.order_time.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.item == null
                        ? "-"
                        : widget.item.orderTime == null
                            ? "-"
                            : convertTimeString(
                                widget.item.orderTime!.toString()),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.vol.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Spacer(),
                  Text(
                    widget.item == null
                        ? "-"
                        : widget.item.orderTime == null
                            ? "-"
                            : widget.item.volume!.convertNumber(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.price.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.item == null
                        ? "-"
                        : widget.item.price == null
                            ? "-"
                            : _getPrice(widget.item, null),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.matched_Time.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.item == null
                        ? "-"
                        : widget.item.matchedTime == null
                            ? "-"
                            : convertTimeString(widget.item.matchedTime!),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.matched_Vol.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.item == null
                        ? "-"
                        : widget.item.matchedVolume == null
                            ? "-"
                            : widget.item.matchedVolume!.convertNumber(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.matched_Price.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.item == null
                        ? "-"
                        : widget.item.matchedPrice == null
                            ? "-"
                            : widget.item.matchedPrice!.convertNumber(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.canceled_Time.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.item == null
                        ? "-"
                        : widget.item.cancelledTime == null
                            ? "-"
                            : convertTimeString(
                                widget.item.cancelledTime!.toString()),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.canceled_Vol.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.item == null
                        ? "-"
                        : widget.item.cancelledVolume == null
                            ? "-"
                            : widget.item.cancelledVolume!.convertNumber(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.channel.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    getOrderChannel(widget.item.orderSource!),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              )
            ],
          ),
        ),
      ),
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 30, right: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: isReady() ? null : widget.onCancel,
                child: Opacity(
                  opacity: isReady()
                      ? 0.5
                      : widget.onCancel != null
                          ? 1
                          : 0.5,
                  child: Container(
                      width: GetSize().getWidth(context) / 5,
                      height: 40,
                      decoration: BoxDecoration(
                        color: widget.onCancel != null
                            ? ColorConstants.red1MBKED
                            : ColorConstants.grey1MBKED,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Center(
                        child: AutoSizeText(
                          LocaleKeys.cancel.tr(),
                          minFontSize: 14,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().white1MBKE),
                        ),
                      )),
                ),
              ),
              InkWell(
                onTap: isReady()
                    ? null
                    : widget.onCancel != null
                        ? () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PlaceOrderProvider(
                                    accountNo: widget.item.accountNo,
                                    priorClose: double.parse(
                                      widget.item.price.toString(),
                                    ),
                                    id: int.parse(
                                      widget.item.id.toString(),
                                    ),
                                    orderType: _getPrice(widget.item, null),
                                    market: serchWithMarket(
                                            widget.item.market ?? "")!
                                        .marketName,
                                    volumn: double.parse(
                                      widget.item.volume.toString(),
                                    ),
                                    stockSymbol: widget.item.secSymbol,
                                    stockOrderType: changeTypeRePairWithType(
                                        widget.item.side.toString())),
                              ),
                            );
                          }
                        : null,
                child: Opacity(
                  opacity: isReady()
                      ? 0.5
                      : widget.onCancel != null
                          ? 1
                          : 0.5,
                  child: Container(
                      width: GetSize().getWidth(context) / 5,
                      height: 40,
                      decoration: BoxDecoration(
                        color: widget.onCancel != null
                            ? ColorConstants.yellow2MBKED
                            : ColorConstants.grey1MBKED,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Center(
                        child: AutoSizeText(
                          LocaleKeys.repair.tr(),
                          minFontSize: 14,
                          maxFontSize: 18,
                          overflow: TextOverflow.clip,
                          textAlign: TextAlign.center,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().white1MBKE),
                        ),
                      )),
                ),
              ),
              InkWell(
                onTap: () {
                  // Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PlaceOrderProvider(
                        accountNo: widget.item.accountNo,
                        orderType: _getPrice(widget.item, null),
                        volumn: widget.item == null
                            ? 0
                            : widget.item.orderTime == null
                                ? 0
                                : double.parse(widget.item.volume.toString()),
                        stockOrderType: changeTypeWithType(widget.item.side),
                        market: widget.item.market,
                        stockSymbol: widget.item.secSymbol ?? "",
                        priorClose:
                            double.parse((widget.item.price!).toString()),
                        // priceboardItemModel: priceboardItemModel,
                      ),
                    ),
                  );
                },
                child: Container(
                    width: GetSize().getWidth(context) / 5,
                    height: 40,
                    decoration: BoxDecoration(
                      color: changeColorWithType(widget.item.side.toString()),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Center(
                      child: AutoSizeText(
                        changeTextWithType(widget.item.side.toString()) + "+",
                        minFontSize: 14,
                        maxFontSize: 18,
                        style: GlobalStyles.boldStyle
                            .copyWith(color: ColorConstants().white1MBKE),
                      ),
                    )),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class BeforeDayDetailStock extends StatefulWidget {
  NightOrderInfoItem nightOrderInfoItem;
  Function()? onCancel;
  String status;
  BeforeDayDetailStock(
      {super.key,
      required this.nightOrderInfoItem,
      required this.onCancel,
      required this.status});

  @override
  State<BeforeDayDetailStock> createState() => _BeforeDayDetailStockState();
}

class _BeforeDayDetailStockState extends State<BeforeDayDetailStock> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.zero,
      backgroundColor: ColorConstants.darkScaffoldBackgroundColor,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      title: Column(
        children: [
          Stack(
            children: [
              Container(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("X",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 20)),
                ),
              ),
              Row(
                children: [
                  Text(
                    widget.nightOrderInfoItem == null
                        ? "-"
                        : widget.nightOrderInfoItem.side == null
                            ? "-"
                            : changeTextWithType(widget.nightOrderInfoItem.side
                                .toString()), // loại lệnh
                    style: GlobalStyles.boldStyle.copyWith(
                        color: changeColorWithType(
                            widget.nightOrderInfoItem.side.toString())),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    widget.nightOrderInfoItem == null
                        ? "-"
                        : widget.nightOrderInfoItem.secSymbol ??
                            "-", //Mã chứng khoán
                    style: GlobalStyles.boldStyle.copyWith(
                        color: changeColorWithType(
                            widget.nightOrderInfoItem.side.toString())),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 10,
          )
        ],
      ),
      content: SizedBox(
        height: 300,
        width: GetSize().getWidth(context),
        child: Padding(
          padding: const EdgeInsets.only(left: 30, right: 30),
          child: Column(
            children: [
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text(
              //       LocaleKeys.symbol.tr(),
              //       style: GlobalStyles.boldStyle.copyWith(
              //           fontSize: 14, color: ColorConstants().grey1MBKE),
              //     ),
              //     Text(
              //       widget.item == null ? "-" : widget.item.secSymbol ?? "-",
              //       style: GlobalStyles.boldStyle.copyWith(
              //           color: ColorConstants().white1MBKE, fontSize: 14),
              //     )
              //   ],
              // ),
              // SizedBox(
              //   height: 5,
              // ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.status.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.status,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.market.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.nightOrderInfoItem == null
                        ? "-"
                        : widget.nightOrderInfoItem.market == null
                            ? "-"
                            : serchWithMarket(widget.nightOrderInfoItem.market!
                                        .toString()) ==
                                    null
                                ? "-"
                                : serchWithMarket(widget
                                        .nightOrderInfoItem.market!
                                        .toString())!
                                    .marketName,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.order_time.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.nightOrderInfoItem == null
                        ? "-"
                        : widget.nightOrderInfoItem.orderTime == null
                            ? "-"
                            : convertTimeString(widget
                                .nightOrderInfoItem.orderTime!
                                .toString()),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.vol.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.nightOrderInfoItem == null
                        ? "-"
                        : widget.nightOrderInfoItem.orderTime == null
                            ? "-"
                            : widget.nightOrderInfoItem.volume!.convertNumber(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.price.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.nightOrderInfoItem == null
                        ? "-"
                        : widget.nightOrderInfoItem.price == null
                            ? "-"
                            : _getPrice(null, widget.nightOrderInfoItem),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text(
              //       LocaleKeys.matched_Time.tr(),
              //       style: GlobalStyles.boldStyle.copyWith(
              //           fontSize: 14, color: ColorConstants().grey1MBKE),
              //     ),
              //     Text(
              //       widget.nightOrderInfoItem == null
              //           ? "-"
              //           : widget.nightOrderInfoItem.orderTime == null
              //               ? "-"
              //               : convertTimeString(widget
              //                   .nightOrderInfoItem.orderTime!
              //                   .toString()),
              //       style: GlobalStyles.boldStyle.copyWith(
              //           color: ColorConstants().white1MBKE, fontSize: 14),
              //     )
              //   ],
              // ),
              // SizedBox(
              //   height: 5,
              // ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text(
              //       LocaleKeys.matched_Vol.tr(),
              //       style: GlobalStyles.boldStyle.copyWith(
              //           fontSize: 14, color: ColorConstants().grey1MBKE),
              //     ),
              //     Text(
              //       widget.nightOrderInfoItem == null
              //           ? "-"
              //           : widget.nightOrderInfoItem.orderValue == null
              //               ? "-"
              //               : widget.nightOrderInfoItem.orderValue!
              //                   .convertNumber(),
              //       style: GlobalStyles.boldStyle.copyWith(
              //           color: ColorConstants().white1MBKE, fontSize: 14),
              //     )
              //   ],
              // ),
              // SizedBox(
              //   height: 5,
              // ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text(
              //       LocaleKeys.matched_Price.tr(),
              //       style: GlobalStyles.boldStyle.copyWith(
              //           fontSize: 14, color: ColorConstants().grey1MBKE),
              //     ),
              //     Text(
              //       widget.nightOrderInfoItem == null
              //           ? "-"
              //           : widget.nightOrderInfoItem.executedPrice == null
              //               ? "-"
              //               : widget.nightOrderInfoItem.executedPrice!
              //                   .convertNumber(),
              //       style: GlobalStyles.boldStyle.copyWith(
              //           color: ColorConstants().white1MBKE, fontSize: 14),
              //     )
              //   ],
              // ),
              // SizedBox(
              //   height: 5,
              // ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.canceled_Time.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.nightOrderInfoItem == null
                        ? "-"
                        : widget.nightOrderInfoItem.cancelledTime == null
                            ? "-"
                            : convertTimeString(widget
                                .nightOrderInfoItem.cancelledTime!
                                .toString()),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.canceled_Vol.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    widget.nightOrderInfoItem == null
                        ? "-"
                        : widget.nightOrderInfoItem.cancelledVolume == null
                            ? "-"
                            : widget.nightOrderInfoItem.cancelledVolume!
                                .convertNumber(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.channel.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  Text(
                    getOrderChannel(widget.nightOrderInfoItem.orderSource!),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  )
                ],
              )
            ],
          ),
        ),
      ),
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 30, right: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: widget.onCancel,
                child: Opacity(
                  opacity: widget.onCancel != null ? 1 : 0.5,
                  child: Container(
                      width: GetSize().getWidth(context) / 5,
                      height: 40,
                      decoration: BoxDecoration(
                        color: widget.onCancel != null
                            ? ColorConstants.red1MBKED
                            : ColorConstants.grey1MBKED,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Center(
                        child: AutoSizeText(
                          LocaleKeys.cancel.tr(),
                          minFontSize: 14,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().white1MBKE),
                        ),
                      )),
                ),
              ),
              InkWell(
                onTap: widget.onCancel != null
                    ? () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PlaceOrderProvider(
                                priorClose: double.parse(
                                  widget.nightOrderInfoItem.price.toString(),
                                ),
                                market: serchWithMarket(
                                        widget.nightOrderInfoItem.market ?? "")!
                                    .marketName,
                                id: int.parse(
                                  widget.nightOrderInfoItem.iD.toString(),
                                ),
                                orderType:
                                    _getPrice(null, widget.nightOrderInfoItem),
                                volumn: double.parse(
                                  widget.nightOrderInfoItem.volume.toString(),
                                ),
                                stockSymbol:
                                    widget.nightOrderInfoItem.secSymbol,
                                stockOrderType: changeTypeRePairWithType(
                                    widget.nightOrderInfoItem.side.toString())),
                          ),
                        );
                      }
                    : null,
                child: Opacity(
                  opacity: widget.onCancel != null ? 1 : 0.5,
                  child: Container(
                      width: GetSize().getWidth(context) / 5,
                      height: 40,
                      decoration: BoxDecoration(
                        color: widget.onCancel != null
                            ? ColorConstants.yellow2MBKED
                            : ColorConstants.grey1MBKED,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Center(
                        child: AutoSizeText(
                          LocaleKeys.repair.tr(),
                          textAlign: TextAlign.center,
                          minFontSize: 14,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().white1MBKE),
                        ),
                      )),
                ),
              ),
              InkWell(
                onTap: () {
                  print("_getPrice: " +
                      _getPrice(null, widget.nightOrderInfoItem));

                  // Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PlaceOrderProvider(
                        // accountNo: widget.nightOrderInfoItem.account,
                        stockSymbol: widget.nightOrderInfoItem.secSymbol ?? "",
                        priorClose: double.parse(
                            widget.nightOrderInfoItem.price.toString()),
                        orderType: _getPrice(null, widget.nightOrderInfoItem),
                        market: widget.nightOrderInfoItem.market,
                        volumn: widget.nightOrderInfoItem == null
                            ? 0
                            : widget.nightOrderInfoItem.volume == null
                                ? 0
                                : double.parse(widget.nightOrderInfoItem.volume
                                    .toString()),
                        stockOrderType:
                            changeTypeWithType(widget.nightOrderInfoItem.side),

                        // priceboardItemModel: priceboardItemModel,
                      ),
                    ),
                  );
                },
                child: Container(
                    width: GetSize().getWidth(context) / 5,
                    height: 40,
                    decoration: BoxDecoration(
                      color: changeColorWithType(
                          widget.nightOrderInfoItem.side.toString()),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Center(
                      child: AutoSizeText(
                        changeTextWithType(
                                widget.nightOrderInfoItem.side.toString()) +
                            "+",
                        minFontSize: 14,
                        maxFontSize: 18,
                        style: GlobalStyles.boldStyle
                            .copyWith(color: ColorConstants().white1MBKE),
                      ),
                    )),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
