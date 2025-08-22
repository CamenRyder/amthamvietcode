import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/orderHistory/taps/agreement_order_history.dart';
import 'package:msvn/src/screens/orderHistory/taps/condition_order_history.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/screens/orderHistory/taps/order_history.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';
import 'package:shared/globals.dart' as globals;
import 'package:shared/modules/order_history/bloc/order_history_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OrderHistoryScreen extends StatefulWidget {
  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late LanguageBloc languageBloc;
  OrderHistoryBloc orderHistoryBloc = OrderHistoryBloc();
  bool language = false;
  void initialScreen() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();

    setState(() {
      globals.sessionID = pref.getString('sessionID') ?? "";
      globals.accountNo = selectAccout;
      globals.customerId = pref.getString('userId') ?? "";
      globals.linkURL =
          pref.getString("linkURL") ?? "https://apiapp.yuanta.com.vn/api";

      globals.langId = context.locale.languageCode == "vi" ? "1" : "2";

      globals.listSubAccount = [];
      globals.searchNormal = "";
      globals.statusOrderHistory = -2;
      globals.side = "";
      globals.typeOrderHistory = -2;
      //TIME
      globals.fromDateNormalOrder = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
      globals.toDateNormalOrder = DateTime.now();
      globals.fromDateConditionOrder = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
      globals.toDateConditonOrder = DateTime.now();
      globals.fromDateAgreementOrder = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
      globals.toDateAgreementOrder = DateTime.now();
    });
  }

  @override
  void initState() {
    initialScreen();

    super.initState();
    _tabController = TabController(initialIndex: 0, length: 3, vsync: this);
    _tabController.animateTo(0);
    languageBloc = LanguageBlocController().languageBloc;
    orderHistoryBloc.add(
      GetNormalOrderHistory(
        orderStatus: statusOrderHistory == -2 ? -1 : statusOrderHistory,
        side: side,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(40),
              child: Align(
                alignment: Alignment.centerLeft,
                child: TabBar(
                  labelStyle: GlobalStyles2.boldStyle.copyWith(
                    fontSize: titleSize,
                  ),
                  indicatorSize: TabBarIndicatorSize.label,
                  indicator: UnderlineTabIndicator(
                    borderSide: BorderSide(
                      width: 3.0,
                      color: ColorConstants.yellow2MBKED,
                    ),
                    insets: const EdgeInsets.symmetric(vertical: 5),
                  ),
                  labelColor: ColorConstants.yellow2MBKED,
                  unselectedLabelColor: ColorConstants.grey6MBKED,
                  tabs: [
                    Tab(
                      text: "  ${LocaleKeys.Normal_order.tr()}  ",
                    ),
                    Tab(
                      text: "  ${LocaleKeys.Condition_order.tr()}  ",
                    ),
                    Tab(
                      text: "  ${LocaleKeys.Agreement_order.tr()}  ",
                    ),
                  ],
                  padding: EdgeInsets.only(left: 15),
                  // indicatorPadding: const EdgeInsets.only(right: 20),
                  labelPadding: EdgeInsets.zero,
                  isScrollable: true,
                  controller: _tabController,
                ),
              ),
            ),
            title: Container(
              width: double.infinity,
              height: 45,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    width: 0.3,
                    color: Theme.of(context).hintColor,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: globals.isIpad
                        ? Container()
                        : GestureDetector(
                            onTap: (() {
                              Navigator.pop(context);
                            }),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.arrow_back_ios,
                                  size: appBarSize,
                                  color: ColorConstants.yellow2MBKED,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  LocaleKeys.Extend.tr(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      color: ColorConstants.yellow2MBKED,
                                      fontSize: appBarSize),
                                ),
                              ],
                            ),
                          ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        LocaleKeys.Order_history.tr(),
                        style: GlobalStyles2.boldStyle.copyWith(
                            color: Theme.of(context).primaryColorDark,
                            fontSize: 19),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: GetSize().getWidth(context) / 4,
                    child: ChangeAccout(
                      spaceBetween: false,
                      onChange: ((i) {
                        setState(() {
                          globals.accountNo =
                              subAccoutList[i].accountNo.toString();
                        });
                        orderHistoryBloc.add(
                          GetNormalOrderHistory(
                            orderStatus: statusOrderHistory == -2
                                ? -1
                                : statusOrderHistory,
                            side: side,
                          ),
                        );
                      }),
                      showMenuButton: () {
                        // orderBookBloc.emit(OrderBookInitial());
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              OrderHistory(
                orderHistoryBloc: orderHistoryBloc,
              ),
              ConditionTap(),
              AgreementTap(),
            ],
          )),
    );
  }

  Container showSelectSubAccount() {
    List<String> listsubAccount = globals.listSubAccount;
    return Container(
      child: PullDownButton(
        onCanceled: () {},
        itemBuilder: (context) => [
          for (int i = 0; i < listsubAccount.length; i++)
            PullDownMenuItem.selectable(
              selected:
                  listsubAccount[i].trim() == accountNo.trim() ? true : false,
              onTap: () async {
                _tabController.index = _tabController.index;
                setState(() {
                  accountNo = listsubAccount[i].trim();
                });
                orderHistoryBloc = OrderHistoryBloc()
                  ..add(
                    GetNormalOrderHistory(
                      orderStatus:
                          statusOrderHistory == -2 ? -1 : statusOrderHistory,
                      side: side,
                    ),
                  );
              },
              title: listsubAccount[i],
            ),
        ],
        position: PullDownMenuPosition.automatic,
        buttonBuilder: (context, showMenu) => CupertinoButton(
          onPressed: () {
            showMenu();
          },
          padding: EdgeInsets.zero,
          child: Container(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  accountNo,
                  style: GlobalStyles2.normalStyle.copyWith(
                    color: ColorConstants.yellow2MBKED,
                    fontSize: 17,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: ColorConstants.yellow2MBKED,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
