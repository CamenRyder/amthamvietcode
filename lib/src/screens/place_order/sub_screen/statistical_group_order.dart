import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/webTrandingStatus.dart';
import 'package:msvn/src/screens/place_order/model/group_order_model.dart';
import 'package:msvn/src/screens/place_order/widget/datagird/group_order_datagrid.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
// import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:shared/modules/order_book/bloc/order_book/order_book_bloc_public.dart';
import 'package:shared/modules/order_book/model/to_day_new_list_order_moldel.dart';
import '../../../enums/stock_order_type.dart';
import '../../order_book/widget/done_dialog.dart';

class StatisticalGroupOrder extends StatefulWidget {
  ToDayNewListOrderResponse? toDayNewListOrderResponse;
  OrderBookBloc orderBookBloc;
  StockOrderType? stockOrderType;
  String stockSymbol;
  MarketModel orderTypes;
  String accountNo;
  String market;
  MARKET_STATUS marketStatus;
  num? price;
  num volume;
  num indexType;
  num? stepVolume;
  num? stepPrice;
  num volumeOrder;
  num totalVolume;
  num value;
  List<GroupOrderModel> listGroupOrderModel;
  StatisticalGroupOrder(
      {super.key,
      this.toDayNewListOrderResponse,
      required this.orderBookBloc,
      required this.stockSymbol,
      required this.orderTypes,
      required this.stockOrderType,
      required this.accountNo,
      required this.market,
      required this.marketStatus,
      this.price,
      required this.volume,
      required this.indexType,
      this.stepVolume,
      this.stepPrice,
      required this.volumeOrder,
      required this.totalVolume,
      required this.listGroupOrderModel,
      required this.value});

  @override
  State<StatisticalGroupOrder> createState() => _StatisticalGroupOrderState();
}

class _StatisticalGroupOrderState extends State<StatisticalGroupOrder> {
  late StockOrderType stockOrderType;
  late String stockSymbol;
  late MarketModel orderTypes;
  late num price;
  List<GroupOrderModel> _listGroupOrderMode = [];
  late num volume;
  late num indexType;
  double volumeOrder = 1;
  double stepVolume = 0;
  double stepPrice = 0;
  List<String> accountNoList = [];
  List<String> marketList = [];
  List<String> secSymbolList = [];
  List<String> sideList = [];
  List<String> volumeList = [];
  List<num> priceList = [];
  List<String> conPriceList = [];
  List<String> publishVol = [];
  List<String> stopPrice = [];
  List<String> allZero = [];
  // OrderBookBloc orderBookBloc = OrderBookController().oderBookBloc;
  @override
  void initState() {
    stockOrderType = widget.stockOrderType ?? StockOrderType.BUY;
    stockSymbol = widget.stockSymbol;
    orderTypes = widget.orderTypes;
    price = widget.price ?? 0;
    volume = widget.volume;
    indexType = widget.indexType;
    _listGroupOrderMode = widget.listGroupOrderModel;
    stepVolume = double.parse(
        widget.stepVolume == null ? "0" : widget.stepVolume.toString());
    stepPrice = double.parse(
        widget.stepPrice == null ? "0" : widget.stepPrice.toString());
    // TODO: implement initState
    super.initState();
  }

  _getListData(List<GroupOrderModel> _list) {
    accountNoList = [];
    marketList = [];
    secSymbolList = [];
    sideList = [];
    volumeList = [];
    priceList = [];
    conPriceList = [];
    publishVol = [];
    stopPrice = [];
    allZero = [];
    for (int i = 0; i < _list.length; i++) {
      accountNoList.add(widget.accountNo.trim());
      marketList.add(widget.market.trim());
      secSymbolList.add(widget.stockSymbol.trim());
      sideList.add(widget.stockOrderType == StockOrderType.BUY ? "B" : "S");
      volumeList.add(_list[i].vol.convertNumber().trim());
      priceList.add(_list[i].price);
      conPriceList.add(
          orderTypes.orderType[int.parse(widget.indexType.toString())].code);
      publishVol.add(_list[i].vol.toString());
      stopPrice.add("0");
      allZero.add("");
    }
  }

  @override
  Widget build(BuildContext context) {
//     if(widget.listGroupOrderModel!=null){
// _listGroupOrderMode
//     }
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
            widget.stepVolume != null
                ? LocaleKeys.place_Order.tr()
                : LocaleKeys.slip_order.tr(),
            style: GlobalStyles.boldStyle.copyWith(
                color: ColorConstants().black1MBKE,
                fontSize: 24,
                fontWeight: FontWeight.w500)),
      ),
      body: CustomScrollView(slivers: [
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
                AutoSizeText(LocaleKeys.account_No.tr(),
                    maxFontSize: 18,
                    minFontSize: 14,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().grey2MBKE, fontSize: 16)),
                AutoSizeText(widget.accountNo,
                    maxFontSize: 18,
                    minFontSize: 14,
                    style: GlobalStyles.boldStyle.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorConstants().white1MBKE,
                        fontSize: 16)),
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
                AutoSizeText(LocaleKeys.order_Type.tr(),
                    maxFontSize: 18,
                    minFontSize: 14,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().grey2MBKE, fontSize: 16)),
                AutoSizeText(
                    stockOrderType == StockOrderType.BUY
                        ? LocaleKeys.Buy.tr()
                        : LocaleKeys.sell.tr(),
                    maxFontSize: 18,
                    minFontSize: 14,
                    style: GlobalStyles.boldStyle.copyWith(
                        fontWeight: FontWeight.bold,
                        color: stockOrderType == StockOrderType.BUY
                            ? ColorConstants().green1MBKE
                            : ColorConstants().red1MBKE,
                        fontSize: 16)),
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
                AutoSizeText(LocaleKeys.stock_Symbol.tr(),
                    maxFontSize: 18,
                    minFontSize: 14,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().grey2MBKE, fontSize: 16)),
                AutoSizeText(stockSymbol,
                    maxFontSize: 18,
                    minFontSize: 14,
                    style: GlobalStyles.boldStyle.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorConstants().yellow1MBKE,
                        fontSize: 16)),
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
                AutoSizeText(LocaleKeys.price.tr(),
                    maxFontSize: 18,
                    minFontSize: 14,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().grey2MBKE, fontSize: 16)),
                AutoSizeText(price.convertDoubleNumber(),
                    maxFontSize: 18,
                    minFontSize: 14,
                    style: GlobalStyles.boldStyle.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorConstants().white1MBKE,
                        fontSize: 16)),
              ],
            ),
          ),
          if (widget.stepVolume != null) ...[
            SizedBox(
              height: 5,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(LocaleKeys.volume.tr(),
                      maxFontSize: 18,
                      minFontSize: 14,
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().grey2MBKE, fontSize: 16)),
                  AutoSizeText(volume.convertNumber(),
                      maxFontSize: 18,
                      minFontSize: 14,
                      style: GlobalStyles.boldStyle.copyWith(
                          fontWeight: FontWeight.bold,
                          color: ColorConstants().white1MBKE,
                          fontSize: 16)),
                ],
              ),
            ),
            Container(
              color: ColorConstants().grey2MBKE,
              height: 1,
              width: double.infinity,
            ),
            SizedBox(
              height: 5,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(LocaleKeys.number_of_orders.tr(),
                      maxFontSize: 18,
                      minFontSize: 14,
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().grey2MBKE, fontSize: 16)),
                  AutoSizeText(volumeOrder.convertNumber(),
                      maxFontSize: 18,
                      minFontSize: 14,
                      style: GlobalStyles.boldStyle.copyWith(
                          fontWeight: FontWeight.bold,
                          color: ColorConstants().white1MBKE,
                          fontSize: 16)),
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
                  AutoSizeText(LocaleKeys.step_volume.tr(),
                      maxFontSize: 18,
                      minFontSize: 14,
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().grey2MBKE, fontSize: 16)),
                  AutoSizeText(stepVolume.convertNumber(),
                      maxFontSize: 18,
                      minFontSize: 14,
                      style: GlobalStyles.boldStyle.copyWith(
                          fontWeight: FontWeight.bold,
                          color: ColorConstants().white1MBKE,
                          fontSize: 16)),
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
                  AutoSizeText(LocaleKeys.step_price.tr(),
                      maxFontSize: 18,
                      minFontSize: 14,
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().grey2MBKE, fontSize: 16)),
                  AutoSizeText(stepPrice.convertDoubleNumber(),
                      maxFontSize: 18,
                      minFontSize: 14,
                      style: GlobalStyles.boldStyle.copyWith(
                          fontWeight: FontWeight.bold,
                          color: ColorConstants().white1MBKE,
                          fontSize: 16)),
                ],
              ),
            ),
          ],
          SizedBox(
            height: 5,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AutoSizeText(LocaleKeys.total_volume.tr(),
                    maxFontSize: 18,
                    minFontSize: 14,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().grey2MBKE, fontSize: 16)),
                AutoSizeText(widget.totalVolume.convertNumber(),
                    maxFontSize: 18,
                    minFontSize: 14,
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
              ],
            ),
          ),
          SizedBox(
            height: 5,
          ),
          if (widget.stepVolume != null) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(15.0, 0, 15, 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(LocaleKeys.value.tr(),
                      maxFontSize: 18,
                      minFontSize: 14,
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().grey2MBKE, fontSize: 16)),
                  AutoSizeText(
                      widget.value.convertNumber() + " " + LocaleKeys.VND.tr(),
                      maxFontSize: 18,
                      minFontSize: 14,
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().yellow1MBKE,
                          fontWeight: FontWeight.bold,
                          fontSize: 16)),
                ],
              ),
            ),
          ] else ...[
            Container(
              color: ColorConstants().grey2MBKE,
              height: 1,
              width: double.infinity,
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: AutoSizeText(
                  LocaleKeys.the_system_is_divided_into.tr() +
                      " " +
                      widget.listGroupOrderModel.length.toString() +
                      " " +
                      LocaleKeys.commands_as_follow.tr() +
                      ":",
                  maxFontSize: 18,
                  minFontSize: 14,
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().grey2MBKE, fontSize: 16)),
            ),
          ],
          SizedBox(
            height: 80 + (widget.listGroupOrderModel.length * 40),
            child: StatistocalGroupOrderDataGrid(
                toDayNewListOrderResponse: widget.toDayNewListOrderResponse,
                listGroupOrderModel: widget.listGroupOrderModel,
                onCheckbox: (_listGroupOrder) {
                  setState(() {
                    _listGroupOrderMode = _listGroupOrder;
                  });
                  // print("kkkkkk: " + _listGroupOrder.length.toString());
                }),
          ),
          if (widget.toDayNewListOrderResponse != null) ...[
            Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: InkWell(
                  onTap: () {
                    if (widget.marketStatus == MARKET_STATUS.NIGHT) {
                      Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/home',
                          arguments: [2, 1],
                          (route) => false);
                    } else {
                      Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/home',
                          arguments: [2, 0],
                          (route) => false);
                    }
                  },
                  child: Container(
                    // width: double.infinity,
                    height: 40,
                    child: Center(
                        child: Text(LocaleKeys.command_status.tr(),
                            style: GlobalStyles.boldStyle.copyWith(
                                fontWeight: FontWeight.w700,
                                color: ColorConstants().black1MBKE))),
                    decoration: BoxDecoration(
                      color: ColorConstants().yellow2MBKE.withOpacity(1),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                )),
          ] else ...[
            Row(
              children: [
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.only(left: 0, right: 0),
                      child: InkWell(
                        onTap: () {
                          if (_listGroupOrderMode.length == 0) {
                            showErrorDialog(context, LocaleKeys.no_orders.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else {
                            orderBookDPinDialog(context, ((pin, savePin) {
                              _getListData(_listGroupOrderMode);
                              if (widget.marketStatus == MARKET_STATUS.NIGHT) {
                                widget.orderBookBloc.add(NO_NewOrderList(
                                    accountNoList: accountNoList,
                                    marketList: marketList,
                                    pin: pin,
                                    secSymbolList: secSymbolList,
                                    sideList: sideList,
                                    volumeList: volumeList,
                                    priceList: priceList,
                                    conPriceList: conPriceList,
                                    stopPrice: stopPrice,
                                    allZero: allZero,
                                    savePin: savePin));
                              } else {
                                widget.orderBookBloc.add(NewOrderList(
                                    accountNoList: accountNoList,
                                    marketList: marketList,
                                    pin: pin,
                                    secSymbolList: secSymbolList,
                                    sideList: sideList,
                                    volumeList: volumeList,
                                    priceList: priceList,
                                    conPriceList: conPriceList,
                                    stopPrice: stopPrice,
                                    allZero: allZero,
                                    savePin: savePin));
                              }
                            }));
                            // ontap!(textEditingController.text);

                          }
                        },
                        child: Container(
                          // width: double.infinity,
                          height: 40,
                          child: Center(
                              child: Text(LocaleKeys.Confirm.tr(),
                                  style: GlobalStyles.boldStyle.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: ColorConstants().black1MBKE))),
                          decoration: BoxDecoration(
                            color: ColorConstants().yellow2MBKE.withOpacity(1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      )),
                ),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.only(left: 0, right: 0),
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          // width: double.infinity,
                          height: 40,
                          child: Center(
                              child: Text(LocaleKeys.Cancel.tr(),
                                  style: GlobalStyles.boldStyle.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: ColorConstants().black1MBKE))),
                          decoration: BoxDecoration(
                            color: ColorConstants().grey7MBKE.withOpacity(1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      )),
                ),
              ],
            ),
          ],
        ])),
      ]),
    );
  }
}
