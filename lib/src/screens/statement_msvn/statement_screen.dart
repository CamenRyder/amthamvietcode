import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/server_app.dart';
import 'package:msvn/src/screens/statement_msvn/model/statement_money_model.dart';
import 'package:msvn/src/screens/statement_msvn/model/statement_stock_model.dart';
import 'package:msvn/src/screens/statement_msvn/tab/statement_money_tab.dart';
import 'package:msvn/src/screens/statement_msvn/tab/statement_stock_tab.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';
import 'package:shared/modules/statement/model/statement_money_response.dart';
import 'package:shared/modules/statement/model/statement_stock_response.dart';
import 'package:shared/globals.dart' as globals;
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_bloc_public.dart';

import 'statement_provider.dart';

class StatementScreen extends StatefulWidget {
  Function(int) onChangeAccount;
  bool isLoading;
  int indexSelect;
  String accountNo;
  List<StatementMoneyModel> listStatementMoney;
  List<StatementStockModel> listStatementStock;
  StatementMoneyResponse? statementMoneyRespons;
  StatementMoneyResponse? statementMoneyLoadMore;
  StatementStockResponse? statementStockRespons;
  SubAccountBloc subAccountBloc;
  ServerAppType serverAppType;
  DateTime fromDateMoney;
  DateTime toDateMoney;
  DateTime fromDateStock;
  DateTime toDateStock;
  StatementBloc statementBloc;
  TabController tabController;
  num closing;
  num opening;
  TextEditingController searchController;
  bool isIpad;

  StatementScreen(
      {super.key,
      required this.onChangeAccount,
      required this.indexSelect,
      required this.accountNo,
      required this.listStatementMoney,
      this.statementMoneyLoadMore,
      this.statementMoneyRespons,
      required this.listStatementStock,
      required this.fromDateMoney,
      required this.toDateMoney,
      required this.fromDateStock,
      required this.toDateStock,
      required this.statementBloc,
      required this.isLoading,
      required this.serverAppType,
      required this.subAccountBloc,
      required this.tabController,
      required this.opening,
      required this.closing,
      required this.searchController,
      required this.isIpad});

  @override
  State<StatementScreen> createState() => _StatementScreenState();
}

List<String> listsubAccount = [];

class _StatementScreenState extends State<StatementScreen> {
  DateTime _fromDate = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
  DateTime _toDate = DateTime.now();
  int _tabIndex = 0;
  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  // Widget showSelectSubAccount() {
  //   return MediaQuery(
  //     data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
  //     child: Container(
  //       child: BlocBuilder<SubAccountBloc, SubAccountState>(
  //         bloc: widget.subAccountBloc,
  //         builder: (context, state) {
  //           print("sate: " + state.toString());
  //           if (state is SubAccount) {
  //             listsubAccount = state.subAccount;
  //             return PullDownButton(
  //               onCanceled: () {},
  //               itemBuilder: (context) => [
  //                 for (int i = 0; i < listsubAccount.length; i++)
  //                   BuildPullDownMenuItem(
  //                     showBorder: i < listsubAccount.length - 1 ? true : false,
  //                     selected:
  //                         listsubAccount[i].trim() == globals.accountNo.trim()
  //                             ? true
  //                             : false,
  //                     onTap: () async {
  //                       print("object");
  //                       widget.channel.invokeMethod<void>(
  //                           "changeAccount", listsubAccount[i]);
  //                       // _tabController.index = _tabController.index;
  //                       setState(() {
  //                         print("listsubAccount: " + listsubAccount[i].trim());
  //                         accountNo = listsubAccount[i].trim();
  //                         print("accountNo: " + accountNo);
  //                       });
  //                       if (widget.tabController.index == 0) {
  //                         widget.statementBloc.add(
  //                           GetStatementMoney(
  //                               accountNo: globals.accountNo,
  //                               page: 1,
  //                               fromDate: convertDateTimetoString(
  //                                   widget.fromDateMoney),
  //                               toDate:
  //                                   convertDateTimetoString(widget.toDateMoney),
  //                               isBVSC: true),
  //                         );
  //                       } else {
  //                         widget.statementBloc.add(
  //                           GetStatementStock(
  //                               // accountNo: subAccoutList[widget.indexSelect].accountNo.toString(),
  //                               accountNo: globals.accountNo,
  //                               fromDate: convertDateTimetoString(
  //                                   widget.fromDateStock),
  //                               toDate:
  //                                   convertDateTimetoString(widget.toDateStock),
  //                               stockType: "",
  //                               symbol: "",
  //                               page: 1,
  //                               isBVSC: true),
  //                         );
  //                       }

  //                       // depositTypeBloc = DepositTypeBloc()
  //                       // ..add(LoadDepositType());

  //                       // idepositHistoryBloc = IDepositBloc()
  //                       //   ..add(GetListIDepositContractHistory(
  //                       //       beginDate: DateFormat("yyyyMMdd").format(fromDate),
  //                       //       endDate: DateFormat("yyyyMMdd").format(toDate),
  //                       //       min: min,
  //                       //       max: max,
  //                       //       status: -1));
  //                       // idepositBloc..add(GetIDeposit());
  //                     },
  //                     title: listsubAccount[i],
  //                   ),
  //               ],
  //               position: PullDownMenuPosition.under,
  //               buttonBuilder: (context, showMenu) => CupertinoButton(
  //                 onPressed: () {
  //                   showMenu();
  //                 },
  //                 padding: EdgeInsets.zero,
  //                 child: Container(
  //                   child: Row(
  //                     children: [
  //                       Text(
  //                         accountNo,
  //                         style: GlobalStyles2.normalStyle.copyWith(
  //                           color: ColorConstants().mainColor,
  //                           fontSize: 17,
  //                         ),
  //                       ),
  //                       Icon(
  //                         Icons.keyboard_arrow_down,
  //                         color: ColorConstants().mainColor,
  //                       )
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             );
  //           } else {
  //             return Container();
  //           }
  //         },
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: DefaultTabController(
        initialIndex: 0,
        length: 2,
        child: Scaffold(
            resizeToAvoidBottomInset: false,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              leading: Padding(
                padding: const EdgeInsets.only(left: 4, right: 3),
                child: GestureDetector(
                  onTap: (() {
                    Navigator.pop(context);
                  }),
                  child: Icon(
                    Icons.arrow_back_ios,
                    size: appBarSize,
                    color: ColorConstants().mainColor,
                  ),
                ),
              ),
              title: Text(
                LocaleKeys.statement.tr(),
                style: GlobalStyles2.boldStyle.copyWith(
                    color: Theme.of(context).primaryColorDark,
                    fontSize: appBarSize,
                    fontWeight: FontWeight.w700),
              ),
              centerTitle: true,
              actions: [
                ChangeAccout(
                  spaceBetween: false,
                  onChange: (index) {
                    widget.accountNo = subAccoutList[index].accountNo!;
                    // indexSelect = index;
                    // setState(() {
                    //   indexSelect;
                    // });
                    if (widget.tabController.index == 0) {
                      widget.statementBloc.add(GetStatementMoney(
                          accountNo: globals.accountNo,
                          page: 1,
                          fromDate:
                              convertDateTimetoString(widget.fromDateMoney),
                          toDate: convertDateTimetoString(widget.toDateMoney),
                          isBVSC: false));
                    } else {
                      widget.statementBloc.add(
                        GetStatementStock(
                            // accountNo: subAccoutList[widget.indexSelect].accountNo.toString(),
                            accountNo: globals.accountNo,
                            fromDate:
                                convertDateTimetoString(widget.fromDateStock),
                            toDate: convertDateTimetoString(widget.toDateStock),
                            stockType: "",
                            symbol: "",
                            page: 1,
                            isBVSC: widget.serverAppType == ServerAppType.BVSC
                                ? true
                                : false),
                      );
                    }
                  },
                )
              ],
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(40),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TabBar(
                    labelStyle: GlobalStyles2.boldStyle.copyWith(
                      fontSize: titleSize,
                    ),
                    padding: const EdgeInsets.only(left: 18),
                    indicatorSize: TabBarIndicatorSize.label,
                    indicator: UnderlineTabIndicator(
                      borderSide: BorderSide(
                        width: 3.0,
                        color: ColorConstants().mainColor,
                      ),
                      insets: const EdgeInsets.symmetric(vertical: 5),
                    ),
                    labelColor: ColorConstants().mainColor,
                    unselectedLabelColor: ColorConstants.grey6MBKED,

                    tabs: [
                      Tab(
                        iconMargin: EdgeInsets.all(0),
                        text: " " + LocaleKeys.money.tr() + " ",
                      ),
                      Tab(
                        iconMargin: EdgeInsets.all(0),
                        text: " " + LocaleKeys.stock.tr() + " ",
                      ),
                    ],
                    // padding: EdgeInsets.only(left: ),
                    indicatorPadding: const EdgeInsets.only(right: 5),
                    labelPadding: const EdgeInsets.only(right: 5),

                    // indicatorPadding: const EdgeInsets.only(right: 5),
                    // labelPadding: const EdgeInsets.only(right: 5),
                    isScrollable: true,
                    controller: widget.tabController,
                  ),
                ),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
              child: TabBarView(
                controller: widget.tabController,
                // controller: _tabController,
                children: [
                  StatementMoneyTab(
                    onSelectDate: (fromDate, toDate) {
                      setState(() {
                        _fromDate = fromDate;
                        _toDate = toDate;
                      });
                    },
                    fromDateMoney: widget.fromDateMoney,
                    toDateMoney: widget.toDateMoney,
                    indexSelect: widget.indexSelect,
                    listStatementMoney: widget.listStatementMoney,
                    isLoading: widget.isLoading,
                    statementMoneyLoadMore: widget.statementMoneyLoadMore,
                    statementMoneyRespons: widget.statementMoneyRespons,
                    statementBloc: widget.statementBloc,
                    serverAppType: widget.serverAppType,
                  ),
                  StatementSymbolTab(
                    searchController: widget.searchController,
                    isLoading: widget.isLoading,
                    indexSelect: widget.indexSelect,
                    onSelectDate: (fromDate, toDate) {},
                    listStatementStock: widget.listStatementStock,
                    statementStockRespons: widget.statementStockRespons,
                    fromDateStock: widget.fromDateStock,
                    toDateStock: widget.toDateStock,
                    statementBloc: widget.statementBloc,
                    serverAppType: widget.serverAppType,
                    opening: widget.opening,
                    closing: widget.closing,
                  ),
                ],
              ),
            )),
      ),
    );
  }
}
