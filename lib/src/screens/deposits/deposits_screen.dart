// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:msvn/main.dart';
// import 'package:msvn/src/screens/deposits/tab/deposits_history.dart';
// import 'package:msvn/src/widgets/constants.dart';
// import 'package:msvn/src/widgets/pull_down_menu_item.dart';
// import 'package:pull_down_button/pull_down_button.dart';
// import 'package:shared/globals.dart';
// import 'package:shared/modules/deposits/model/bank_account_deposit_model.dart';
// import 'package:shared/modules/deposits/model/bank_model_response.dart';
// import 'package:shared/modules/deposits/model/deposit_money_model.dart';
// import 'package:shared/modules/deposits/model/deposit_money_transfer_history_model.dart';
// import 'package:shared/modules/deposits/model/deposit_purpose_model.dart';
// import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_state.dart';
// import 'package:shared/globals.dart' as globals;
// import 'model/deposit_view_model.dart';
// import 'model/deposits_history_view_model.dart';
// import 'tab/deposits_tab.dart';

// class DepositsScreen extends StatefulWidget {
//   DepositsBloc depositsBloc;
//   TabController tabController;
//   // MethodChannel channel;
//   SubAccountBloc subAccountBloc;
//   DepositMoneyModel? depositMoneyModel;
//   DepositsViewModel? depositsViewModel;
//   TextEditingController amountController;
//   String minValue;
//   String maxValue;
//   DateTime beginDate;
//   DateTime endDate;
//   String purpose;
//   String bankAccountId;
//   String accountNo;
//   String bankCode;
//   num status;
//   List<DepositsHistoryViewModel> listDepositsHistoryViewModel = [];
//   List<BankDepositItem> listBankDepositItem;
//   List<DepositPurposeItem>? listDepositPurposeItem;
//   DepositHistoryResponse? historyResponse;
//   bool isIpad;

//   DepositsScreen(
//       {super.key,
//       required this.depositsBloc,
//       required this.tabController,
//       // required this.channel,
//       required this.subAccountBloc,
//       required this.depositMoneyModel,
//       this.depositsViewModel,
//       required this.amountController,
//       required this.minValue,
//       required this.maxValue,
//       required this.beginDate,
//       required this.endDate,
//       required this.bankAccountId,
//       required this.accountNo,
//       required this.purpose,
//       required this.status,
//       required this.bankCode,
//       required this.listDepositsHistoryViewModel,
//       required this.listBankDepositItem,
//       required this.listDepositPurposeItem,
//       required this.historyResponse,
//       required this.isIpad});

//   @override
//   State<DepositsScreen> createState() => _DepositsScreenState();
// }

// class _DepositsScreenState extends State<DepositsScreen> {
//   List<String> listsubAccount = [];
//   DepositsBankAccountBloc depositsBankAccountBloc =
//       DepositsController().depositsBankAccountBloc;
//   @override
//   void initState() {
//     // TODO: implement initState
//     if (widget.listBankDepositItem.length != 0 &&
//         widget.listDepositPurposeItem!.length != 0) {
//       depositsBankAccountBloc.add(DepositsBankAccount(
//           accountNo: globals.accountNo,
//           bankCode: widget.listBankDepositItem[0].bankCode!,
//           isBVSC: false));
//     }
//     print("DepositsBankBloc deposits_screen: " +
//         widget.listBankDepositItem.length.toString());
//     super.initState();
//   }

//   List<BankAccountDepositItem> filterBankAccount(
//       BankAccountDepositResponse response, String bankCode) {
//     try {
//       List<BankAccountDepositItem> _list = [];
//       for (int i = 0; i < response.result!.length; i++) {
//         if (response.result![i].bankCode == bankCode) {
//           _list.add(response.result![i]);
//         }
//       }
//       return _list;
//     } catch (e) {
//       return [];
//     }
//   }

//   Widget build(BuildContext context) {
//     return BlocListener<DepositsBankAccountBloc, DepositsBankAccountState>(
//       bloc: depositsBankAccountBloc,
//       listener: (BuildContext context, DepositsBankAccountState state) {
//         if (state is DepositsBankAccountDone) {
//           List<BankAccountDepositItem> _list = filterBankAccount(
//               state.bankAccountDepositResponse, state.bankCode);
//           _getData(
//             widget.accountNo,
//             _convertNumAmount(),
//             _list[0].accountNo!,
//             _list[0].bankCode!,
//             widget.purpose,
//             globals.customerName,
//           );
//         }
//       },
//       child: BlocBuilder<DepositsBankAccountBloc, DepositsBankAccountState>(
//           bloc: depositsBankAccountBloc,
//           builder: (context, state) {
//             if (state is DepositsBankAccountDone) {
//               return WillPopScope(
//                 onWillPop: () async {
//                   // print("backkkkkkkkkk");
//                   // bool isIOS = Theme.of(context).platform == TargetPlatform.iOS;
//                   // if (isIOS) {
//                   //   widget.channel.invokeMethod<void>(
//                   //     "turnBack",
//                   //   );
//                   // } else {
//                   //   Navigator.pushAndRemoveUntil(
//                   //       context,
//                   //       MaterialPageRoute(
//                   //           builder: (context) => AdvancedMoneyProvider(
//                   //                 isIpad: widget.isIpad,
//                   //                 selectTab: 0,
//                   //               )),
//                   //       (route) => false);

//                   //   SystemNavigator.pop();
//                   // }
//                   Navigator.pop(context);
//                   return true;
//                 },
//                 child: MediaQuery(
//                   data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//                   child: DefaultTabController(
//                     initialIndex: 0,
//                     length: 2,
//                     child: Scaffold(
//                         resizeToAvoidBottomInset: false,
//                         appBar: AppBar(
//                           elevation: 0,
//                           shadowColor: Colors.transparent,
//                           automaticallyImplyLeading: false,
//                           title: Container(
//                             width: double.infinity,
//                             height: 40,
//                             decoration: BoxDecoration(
//                               border: Border(
//                                 bottom: BorderSide(
//                                   width: 0.5,
//                                   color: Theme.of(context).hintColor,
//                                 ),
//                               ),
//                             ),
//                             child: Stack(
//                               children: [
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     widget.isIpad
//                                         ? SizedBox()
//                                         : Padding(
//                                             padding: const EdgeInsets.only(
//                                                 left: 4, right: 3),
//                                             child: GestureDetector(
//                                               onTap: (() {
//                                                 // print("backkkkkkkkkk");
//                                                 // bool isIOS = Theme.of(context).platform ==
//                                                 //     TargetPlatform.iOS;
//                                                 // widget.onTap!();
//                                                 // if (isIOS) {
//                                                 //   widget.channel.invokeMethod<void>(
//                                                 //     "turnBack",
//                                                 //   );
//                                                 // } else {
//                                                 //   Navigator.pushAndRemoveUntil(
//                                                 //       context,
//                                                 //       MaterialPageRoute(
//                                                 //           builder: (context) =>
//                                                 //               AdvancedMoneyProvider(
//                                                 //                 isIpad: widget.isIpad,
//                                                 //                 selectTab: 0,
//                                                 //               )),
//                                                 //       (route) => false);
//                                                 //   SystemNavigator.pop();
//                                                 // }
//                                                 Navigator.pop(context);
//                                                 // SystemNavigator.pop();
//                                               }),
//                                               child: Row(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.start,
//                                                 children: [
//                                                   Icon(
//                                                     Icons.arrow_back_ios,
//                                                     size: appBarSize,
//                                                     color: ColorConstants()
//                                                         .mainColor,
//                                                   ),
//                                                   Text(
//                                                     LocaleKeys.Extend.tr(),
//                                                     style: GlobalStyles2
//                                                         .normalStyle
//                                                         .copyWith(
//                                                             color:
//                                                                 ColorConstants()
//                                                                     .mainColor,
//                                                             fontSize:
//                                                                 appBarSize),
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                     Text(
//                                       LocaleKeys.mts_deposit_title.tr(),
//                                       style: GlobalStyles2.boldStyle.copyWith(
//                                           color: Theme.of(context)
//                                               .primaryColorDark,
//                                           fontSize: appBarSize,
//                                           fontWeight: FontWeight.w700),
//                                     ),
//                                     showSelectSubAccount(),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                           bottom: PreferredSize(
//                             preferredSize: Size.fromHeight(40),
//                             child: Align(
//                               alignment: Alignment.centerLeft,
//                               child: TabBar(
//                                 labelStyle: GlobalStyles2.boldStyle.copyWith(
//                                   fontSize: titleSize,
//                                 ),
//                                 padding: const EdgeInsets.only(left: 18),
//                                 indicatorSize: TabBarIndicatorSize.label,
//                                 indicator: UnderlineTabIndicator(
//                                   borderSide: BorderSide(
//                                     width: 3.0,
//                                     color: ColorConstants().mainColor,
//                                   ),
//                                   insets:
//                                       const EdgeInsets.symmetric(vertical: 5),
//                                 ),
//                                 labelColor: ColorConstants().mainColor,
//                                 unselectedLabelColor: ColorConstants.grey6MBKED,
//                                 tabs: [
//                                   Tab(
//                                     iconMargin: EdgeInsets.all(0),
//                                     text: "  " +
//                                         LocaleKeys.mts_deposit_title.tr() +
//                                         "  ",
//                                   ),
//                                   Tab(
//                                     iconMargin: EdgeInsets.all(0),
//                                     text: "  " + LocaleKeys.History.tr() + "  ",
//                                   ),
//                                 ],
//                                 // padding: EdgeInsets.only(left: ),
//                                 indicatorPadding:
//                                     const EdgeInsets.only(right: 5),
//                                 labelPadding: const EdgeInsets.only(right: 5),
//                                 isScrollable: true,
//                                 controller: widget.tabController,
//                               ),
//                             ),
//                           ),
//                         ),
//                         body: Padding(
//                           padding: const EdgeInsets.symmetric(
//                               vertical: 10, horizontal: 20),
//                           child: TabBarView(
//                             controller: widget.tabController,
//                             // physics: NeverScrollableScrollPhysics(),
//                             children: [
//                               DepositsTab(
//                                 depositsBloc: widget.depositsBloc,
//                                 amountController: widget.amountController,
//                                 depositMoneyModel: widget.depositMoneyModel,
//                                 depositsViewModel: widget.depositsViewModel,
//                                 // channel: widget.channel,
//                                 subAccountBloc: widget.subAccountBloc,
//                                 listBankAccount: filterBankAccount(
//                                     state.bankAccountDepositResponse,
//                                     state.bankCode),
//                                 listBankDepositItem: widget.listBankDepositItem,
//                                 listDepositPurposeItem:
//                                     widget.listDepositPurposeItem,
//                                 purpose: widget.purpose,
//                                 accountNo: widget.accountNo,
//                                 bankCode: widget.bankCode,
//                                 bankAccountId: widget.bankAccountId,
//                               ),
//                               DepositsHistory(
//                                 depositsBloc: widget.depositsBloc,
//                                 fromDate: widget.beginDate,
//                                 toDate: widget.endDate,
//                                 max: widget.maxValue,
//                                 min: widget.minValue,
//                                 selectStatus: widget.status,
//                                 depositHistoryResponse: widget.historyResponse,
//                                 listDepositsHistoryViewModel:
//                                     widget.listDepositsHistoryViewModel,
//                               )
//                             ],
//                           ),
//                         )),
//                   ),
//                 ),
//               );
//             } else {
//               return Container();
//             }
//           }),
//     );
//   }

//   Widget showSelectSubAccount() {
//     return MediaQuery(
//       data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//       child: Container(
//         child: BlocBuilder<SubAccountBloc, SubAccountState>(
//           bloc: widget.subAccountBloc,
//           builder: (context, state) {
//             print("SubAccountState: " + widget.subAccountBloc.state.toString());
//             if (state is SubAccount) {
//               listsubAccount = state.subAccount;
//               return PullDownButton(
//                 onCanceled: () {},
//                 itemBuilder: (context) => [
//                   for (int i = 0; i < listsubAccount.length; i++)
//                     BuildPullDownMenuItem(
//                       showBorder: i < listsubAccount.length - 1 ? true : false,
//                       selected:
//                           listsubAccount[i].trim() == globals.accountNo.trim()
//                               ? true
//                               : false,
//                       onTap: () async {
//                         print("object");
//                         // widget.channel.invokeMethod<void>(
//                         //     "changeAccount", listsubAccount[i]);
//                         // _tabController.index = _tabController.index;
//                         setState(() {
//                           print("listsubAccount: " + listsubAccount[i].trim());
//                           accountNo = listsubAccount[i].trim();
//                           print("accountNo: " + accountNo);
//                         });

//                         if (widget.tabController.index == 0) {
//                           _getData(
//                             widget.accountNo,
//                             _convertNumAmount(),
//                             widget.bankAccountId,
//                             widget.bankCode,
//                             widget.purpose,
//                             globals.customerName,
//                           );
//                         } else {
//                           _getDataHistory(
//                               widget.minValue,
//                               widget.maxValue,
//                               convertDateTimetoString(widget.beginDate),
//                               convertDateTimetoString(widget.endDate));
//                         }

//                         // if (widget.tabController.index == 0) {
//                         //   widget.textEditingController.clear();
//                         //   widget.advanceMoneyBloc.add(AdvanceMoneyGetInfo(
//                         //       accountNo: globals.accountNo, isBVSC: true));
//                         // } else {}
//                       },
//                       title: listsubAccount[i],
//                     ),
//                 ],
//                 position: PullDownMenuPosition.under,
//                 buttonBuilder: (context, showMenu) => CupertinoButton(
//                   onPressed: () {
//                     showMenu();
//                   },
//                   padding: EdgeInsets.zero,
//                   child: Container(
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Text(
//                           accountNo,
//                           style: GlobalStyles2.normalStyle.copyWith(
//                             color: ColorConstants().mainColor,
//                             fontSize: textSize,
//                           ),
//                         ),
//                         Icon(
//                           Icons.keyboard_arrow_down,
//                           color: ColorConstants().mainColor,
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             } else {
//               return Container();
//             }
//           },
//         ),
//       ),
//     );
//   }

//   num _convertNumAmount() {
//     try {
//       num a = num.parse(widget.amountController.text.replaceAll(",", ""));
//       return a;
//     } catch (e) {
//       return 0;
//     }
//   }

//   _getData(String accountNo, num amount, String bankAccountId, String bankCode,
//       String purpose, String customerName) {
//     widget.depositsBloc.add(DepositsEventGetMoney(
//         accountNo: accountNo,
//         customerName: customerName,
//         amount: amount,
//         content: 0,
//         purpose: purpose,
//         bankCode: bankCode,
//         isBVSC: false,
//         bankAccountId: bankAccountId));
//   }

//   _getDataHistory(
//       String minValue, String maxValue, String beginDate, String endDate) {
//     widget.depositsBloc.add(DepositsEventGetHistory(
//         accountNo: globals.accountNo,
//         sessionId: globals.sessionID,
//         customerId: globals.customerId,
//         customerName: globals.customerName,
//         minValue: minValue,
//         maxValue: maxValue,
//         beginDate: beginDate,
//         endDate: endDate,
//         type: widget.status,
//         isBVSC: false));
//   }
// }
