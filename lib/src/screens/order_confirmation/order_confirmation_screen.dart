import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/order_confirmation/model/order_confirmation_model.dart';
import 'package:msvn/src/screens/order_confirmation/order_confirmation_provider.dart';
import 'package:msvn/src/screens/order_confirmation/tab/order_confirmation_tab.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';
import 'package:shared/modules/order_confirm/model/order_confirm_history_response.dart';
import 'package:shared/modules/order_confirm/model/order_confirm_response.dart';
import 'package:shared/modules/order_confirm/model/order_confirmation_view_model.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_state.dart';

import 'tab/order_confirmation_history_tab.dart';
import 'package:shared/globals.dart' as globals;

class OrderConfirmationScreen extends StatefulWidget {
  bool isLoading;
  MethodChannel channel;
  String accountNo;
  TabController tabController;
  OrderConfirmBloc orderConfirmBloc;
  OrderConfirmResponse? orderConfirmResponse;
  List<OrderConfirmationViewModel> listOrderConfirmation;
  OrderConfirmHistoryResponse? orderConfirmHistoryResponse;
  List<OrderConfirmationViewModel> listOrderConfirmationHistory;
  DateTime fromDate;
  DateTime toDate;
  DateTime historyFrDate;
  DateTime historyTDate;
  String side;
  String sideHistory;
  SubAccountBloc subAccountBloc;
  TextEditingController searchController;
  TextEditingController searchHistoryController;
  bool isIpad;
  OrderConfirmationScreen(
      {super.key,
      required this.isLoading,
      required this.channel,
      required this.accountNo,
      required this.tabController,
      required this.orderConfirmBloc,
      required this.listOrderConfirmation,
      this.orderConfirmResponse,
      this.orderConfirmHistoryResponse,
      required this.fromDate,
      required this.listOrderConfirmationHistory,
      required this.toDate,
      required this.historyFrDate,
      required this.historyTDate,
      required this.side,
      required this.sideHistory,
      required this.subAccountBloc,
      required this.searchController,
      required this.searchHistoryController,
      required this.isIpad});

  @override
  State<OrderConfirmationScreen> createState() =>
      _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends State<OrderConfirmationScreen>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        print("backkkkkkkkkk");
        Navigator.pop(context);
        return true;
      },
      child: DefaultTabController(
        initialIndex: 0,
        length: 2,
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: Scaffold(
              appBar: AppBar(
                elevation: 0,
                shadowColor: Colors.transparent,
                automaticallyImplyLeading: false,
                title: Container(
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        width: 0.5,
                        color: Theme.of(context).hintColor,
                      ),
                    ),
                  ),
                  child: Stack(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          widget.isIpad
                              ? SizedBox()
                              : Padding(
                                  padding:
                                      const EdgeInsets.only(left: 4, right: 3),
                                  child: GestureDetector(
                                    onTap: (() {
                                      Navigator.pop(context);
                                    }),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Icon(
                                          Icons.arrow_back_ios,
                                          size: appBarSize,
                                          color: ColorConstants().mainColor,
                                        ),
                                        Text(
                                          LocaleKeys.Extend.tr(),
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .mainColor,
                                                  fontSize: appBarSize),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                          Text(
                            LocaleKeys.order_confirmation.tr(),
                            style: GlobalStyles2.boldStyle.copyWith(
                                color: Theme.of(context).primaryColorDark,
                                fontSize: appBarSize,
                                fontWeight: FontWeight.w700),
                          ),
                          // showSelectSubAccount(),
                          ChangeAccout(
                              spaceBetween: false,
                              onChange: (i) {
                                setState(() {
                                  widget.accountNo =
                                      subAccoutList[i].accountNo!;
                                });
                                if (widget.tabController.index == 0) {
                                  widget.orderConfirmBloc.add(OrderConfirmGet(
                                      accountNo: subAccoutList[i].accountNo!,
                                      fromDate: convertDateTimetoString(
                                          widget.fromDate),
                                      toDate: convertDateTimetoString(
                                          widget.toDate),
                                      page: 1,
                                      symbol: "",
                                      side: widget.side,
                                      orderStatus: "-1",
                                      isBVSC: false));
                                } else {
                                  widget.orderConfirmBloc.add(
                                      OrderConfirmGetHistory(
                                          accountNo:
                                              subAccoutList[i].accountNo!,
                                          fromDate: convertDateTimetoString(
                                              widget.historyFrDate),
                                          toDate: convertDateTimetoString(
                                              widget.historyTDate),
                                          page: 1,
                                          side: widget.sideHistory,
                                          symbol: "",
                                          orderStatus: "-1",
                                          isBVSC: false));
                                }
                              }),
                        ],
                      ),
                    ],
                  ),
                ),
                bottom: PreferredSize(
                  preferredSize: Size.fromHeight(40),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: TabBar(
                      onTap: (value) {
                        widget.tabController.animateTo(value);
                      },
                      physics: NeverScrollableScrollPhysics(),
                      controller: widget.tabController,
                      indicatorColor: ColorConstants().mainColor,
                      indicatorSize: TabBarIndicatorSize.label,
                      labelPadding: EdgeInsets.all(0),
                      padding: EdgeInsets.only(
                          right: GetSize().getWidth(context) * 1 / 2),
                      labelStyle: GlobalStyles2.boldStyle.copyWith(
                        fontSize: titleSize,
                      ),
                      indicator: UnderlineTabIndicator(
                        borderSide: BorderSide(
                          width: 3.0,
                          color: ColorConstants().mainColor,
                        ),
                        insets: EdgeInsets.symmetric(vertical: 5),
                      ),
                      labelColor: ColorConstants().mainColor,
                      unselectedLabelColor: ColorConstants.grey6MBKED,
                      tabs: <Widget>[
                        Tab(
                          iconMargin: EdgeInsets.all(0),
                          text: " " + LocaleKeys.Confirm.tr() + " ",
                        ),
                        Tab(
                          iconMargin: EdgeInsets.all(0),
                          text: " " + LocaleKeys.History.tr() + " ",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              body: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: TabBarView(
                  controller: widget.tabController,
                  // physics: NeverScrollableScrollPhysics(),
                  children: [
                    Container(
                      child: OrderConfirmationTab(
                        accountNo: widget.accountNo,
                        orderConfirmResponse: widget.orderConfirmResponse,
                        listOrderConfirmation: widget.listOrderConfirmation,
                        isLoading: widget.isLoading,
                        fromDate: widget.fromDate,
                        toDate: widget.toDate,
                        orderConfirmBloc: widget.orderConfirmBloc,
                        searchController: widget.searchController,
                        side: widget.side,
                        isIpad: widget.isIpad,
                      ),
                    ),
                    Container(
                      child: OrderConfirmationHistory(
                        orderConfirmBloc: widget.orderConfirmBloc,
                        accountNo: '',
                        isLoading: widget.isLoading,
                        fromDate: widget.historyFrDate,
                        toDate: widget.historyTDate,
                        side: widget.sideHistory,
                        onTap: () {},
                        orderConfirmHistoryResponse:
                            widget.orderConfirmHistoryResponse,
                        searchHistoryController: widget.searchHistoryController,
                        listOrderConfirmationHistory:
                            widget.listOrderConfirmationHistory,
                      ),
                    )
                  ],
                ),
              )),
        ),
      ),
    );
  }
}
