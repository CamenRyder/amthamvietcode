import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/server_app.dart';
import 'package:msvn/src/screens/advance_money_msvn/advance_money_provider.dart';
import 'package:msvn/src/screens/advance_money_msvn/model/advance_history_model.dart';
import 'package:msvn/src/screens/advance_money_msvn/tab/advance_money_tab.dart';
import 'package:msvn/src/screens/advance_money_msvn/tab/advanced_history_tab.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';
import 'package:shared/modules/advance_money/models/advance_aUTOADV_model.dart';
import 'package:shared/modules/advance_money/models/advance_history_response.dart';
import 'package:shared/modules/advance_money/models/advance_info_response.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_bloc_public.dart';

import 'package:shared/globals.dart' as globals;

class AdvanceMoneyScreen extends StatefulWidget {
  DateTime fromDateMoney;
  DateTime toDateMoney;
  AdvanceHistoryResponse? advanceHistoryResponse;
  AdvanceInfoResponse? advanceInfoResponse;
  AdvanceMoneyBloc advanceMoneyBloc;
  List<AdvanceHistoryModel> listAdvanceHistory;
  String contractNo;
  bool isSubmiting;
  TabController tabController;
  bool isLoading;
  SubAccountBloc subAccountBloc;
  Function()? onTap;
  bool isNoRight;
  List<aUTOADVModel> listaUTOADV;
  String messObject = "";
  String min;
  String max;
  String savePin;
  bool isIpad;
  num selectStatus;
  String accountNo;
  TextEditingController textEditingController;
  AdvanceMoneyScreen(
      {super.key,
      required this.fromDateMoney,
      required this.toDateMoney,
      required this.advanceHistoryResponse,
      required this.advanceMoneyBloc,
      required this.advanceInfoResponse,
      required this.listAdvanceHistory,
      required this.contractNo,
      required this.isSubmiting,
      required this.tabController,
      required this.isLoading,
      required this.subAccountBloc,
      required this.onTap,
      required this.isNoRight,
      required this.listaUTOADV,
      required this.messObject,
      required this.min,
      required this.max,
      required this.savePin,
      required this.isIpad,
      required this.selectStatus,
      required this.accountNo,
      required this.textEditingController});

  @override
  State<AdvanceMoneyScreen> createState() => _AdvanceMoneyScreenState();
}

class _AdvanceMoneyScreenState extends State<AdvanceMoneyScreen> {
  List<String> listsubAccount = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // print("backkkkkkkkkk");
        // bool isIOS = Theme.of(context).platform == TargetPlatform.iOS;
        // if (isIOS) {
        //   widget.channel.invokeMethod<void>(
        //     "turnBack",
        //   );
        // } else {
        //   Navigator.pushAndRemoveUntil(
        //       context,
        //       MaterialPageRoute(
        //           builder: (context) => AdvancedMoneyProvider(
        //                 isIpad: widget.isIpad,
        //                 selectTab: 0,
        //               )),
        //       (route) => false);

        //   SystemNavigator.pop();
        // }
        Navigator.pop(context);
        return true;
      },
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: DefaultTabController(
          initialIndex: 0,
          length: 2,
          child: Scaffold(
              resizeToAvoidBottomInset: false,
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
                                      // print("backkkkkkkkkk");
                                      // bool isIOS = Theme.of(context).platform ==
                                      //     TargetPlatform.iOS;
                                      // widget.onTap!();
                                      // if (isIOS) {
                                      //   widget.channel.invokeMethod<void>(
                                      //     "turnBack",
                                      //   );
                                      // } else {
                                      //   Navigator.pushAndRemoveUntil(
                                      //       context,
                                      //       MaterialPageRoute(
                                      //           builder: (context) =>
                                      //               AdvancedMoneyProvider(
                                      //                 isIpad: widget.isIpad,
                                      //                 selectTab: 0,
                                      //               )),
                                      //       (route) => false);
                                      //   SystemNavigator.pop();
                                      // }
                                      Navigator.pop(context);
                                      // SystemNavigator.pop();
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
                            LocaleKeys.advance_money.tr(),
                            style: GlobalStyles2.boldStyle.copyWith(
                                color: Theme.of(context).primaryColorDark,
                                fontSize: appBarSize,
                                fontWeight: FontWeight.w700),
                          ),
                          // showSelectSubAccount(),
                          ChangeAccout(
                              spaceBetween: false,
                              onChange: (i) {
                                if (widget.tabController.index == 0) {
                                  widget.textEditingController.clear();
                                  widget.advanceMoneyBloc.add(
                                      AdvanceMoneyGetInfo(
                                          accountNo: widget.accountNo,
                                          isBVSC: true));
                                } else {
                                  print("widget.selectStatus: " +
                                      widget.selectStatus.toString());
                                  widget.advanceMoneyBloc.add(
                                      AdvanceMoneyGetHistory(
                                          accountNo: widget.accountNo,
                                          pageIndex: '1',
                                          fromDate: convertDateTimetoString(
                                              widget.fromDateMoney),
                                          status: widget.selectStatus,
                                          toDate: convertDateTimetoString(
                                              widget.toDateMoney),
                                          isBVSC: false,
                                          min: "",
                                          max: ""));
                                }
                              }),
                        ],
                      ),
                    ],
                  ),
                ),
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
                          text: "  " + LocaleKeys.advance_money.tr() + "  ",
                        ),
                        Tab(
                          iconMargin: EdgeInsets.all(0),
                          text: "  " + LocaleKeys.History.tr() + "  ",
                        ),
                      ],
                      // padding: EdgeInsets.only(left: ),
                      indicatorPadding: const EdgeInsets.only(right: 5),
                      labelPadding: const EdgeInsets.only(right: 5),
                      isScrollable: true,
                      controller: widget.tabController,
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
                    AdvancedMoneyTab(
                        textEditingController: widget.textEditingController,
                        contractNo: widget.contractNo,
                        advanceMoneyBloc: widget.advanceMoneyBloc,
                        fromDateMoney: widget.fromDateMoney,
                        toDateMoney: widget.toDateMoney,
                        advanceInfoResponse: widget.advanceInfoResponse,
                        isSubmiting: widget.isSubmiting,
                        isLoading: widget.isLoading,
                        listaUTOADV: widget.listaUTOADV,
                        isNoRight: widget.isNoRight,
                        accountNo: widget.accountNo,
                        serverAppType: ServerAppType.BVSC,
                        messObject: widget.messObject,
                        savePin: widget.savePin),
                    AdvancedHistoryTab(
                      fromDate: widget.fromDateMoney,
                      toDate: widget.toDateMoney,
                      min: widget.min,
                      max: widget.max,
                      accountNo: widget.accountNo,
                      advanceHistoryResponse: widget.advanceHistoryResponse,
                      advanceMoneyBloc: widget.advanceMoneyBloc,
                      listAdvanceHistory: widget.listAdvanceHistory,
                      selectStatus: widget.selectStatus,
                      onTap: () {
                        widget.onTap!();
                      },
                    )
                  ],
                ),
              )),
        ),
      ),
    );
  }

  // Widget showSelectSubAccount() {
  //   return MediaQuery(
  //     data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
  //     child: Container(
  //       child: BlocBuilder<SubAccountBloc, SubAccountState>(
  //         bloc: widget.subAccountBloc,
  //         builder: (context, state) {
  //           print("SubAccountState: " + widget.subAccountBloc.state.toString());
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
  //                       widget.channel.invokeMethod<void>(
  //                           "changeAccount", listsubAccount[i]);
  //                       // _tabController.index = _tabController.index;
  //                       setState(() {
  //                         print("listsubAccount: " + listsubAccount[i].trim());
  //                         accountNo = listsubAccount[i].trim();
  //                         print("accountNo: " + accountNo);
  //                       });
  //                       if (widget.tabController.index == 0) {
  //                         widget.textEditingController.clear();
  //                         widget.advanceMoneyBloc.add(AdvanceMoneyGetInfo(
  //                             accountNo: globals.accountNo, isBVSC: true));
  //                       } else {
  //                         print("widget.selectStatus: " +
  //                             widget.selectStatus.toString());
  //                         widget.advanceMoneyBloc.add(AdvanceMoneyGetHistory(
  //                             accountNo: globals.accountNo,
  //                             pageIndex: '1',
  //                             fromDate:
  //                                 convertDateTimetoString(widget.fromDateMoney),
  //                             status: widget.selectStatus,
  //                             toDate:
  //                                 convertDateTimetoString(widget.toDateMoney),
  //                             isBVSC: false,
  //                             min: "",
  //                             max: ""));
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
  //                     mainAxisSize: MainAxisSize.min,
  //                     mainAxisAlignment: MainAxisAlignment.end,
  //                     children: [
  //                       Text(
  //                         accountNo,
  //                         style: GlobalStyles2.normalStyle.copyWith(
  //                           color: ColorConstants().mainColor,
  //                           fontSize: textSize,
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
}
