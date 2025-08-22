import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/server_app.dart';
import 'package:msvn/src/screens/statement_msvn/model/statement_stock_model.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared/modules/statement/bloc/statement/statement_state.dart';
import 'package:shared/modules/statement/model/statement_stock_response.dart';

import 'package:shared/globals.dart' as globals;
import '../widget/textFielSearch.dart';

class StatementSymbolTab extends StatefulWidget {
  bool isLoading;
  int indexSelect;
  Function(DateTime fromDate, DateTime toDate) onSelectDate;
  List<StatementStockModel> listStatementStock;
  StatementStockResponse? statementStockRespons;
  DateTime fromDateStock;
  DateTime toDateStock;
  StatementBloc statementBloc;
  num closing;
  num opening;
  TextEditingController searchController;
  ServerAppType serverAppType;
  // StatementMoneyResponse? statementMoneyLoadMore;
  StatementSymbolTab(
      {super.key,
      required this.isLoading,
      required this.indexSelect,
      required this.onSelectDate,
      required this.listStatementStock,
      required this.statementStockRespons,
      required this.fromDateStock,
      required this.toDateStock,
      required this.statementBloc,
      required this.serverAppType,
      required this.opening,
      required this.closing,
      required this.searchController});

  @override
  State<StatementSymbolTab> createState() => _StatementSymbolTabState();
}

class _StatementSymbolTabState extends State<StatementSymbolTab> {
  GlobalKey key = new GlobalKey();
  // List<StatementStockModel> widget.listStatementStock = [];
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  void _onRefresh() async {
    widget.statementBloc.add(
      GetStatementStock(
          // accountNo: subAccoutList[widget.indexSelect].accountNo.toString(),
          accountNo: globals.accountNo,
          fromDate: convertDateTimetoString(widget.fromDateStock),
          toDate: convertDateTimetoString(widget.toDateStock),
          stockType: "",
          symbol: widget.searchController.text,
          page: 1,
          isBVSC: true),
    );
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      if (widget.statementBloc.state is StatementLoading) {
      } else {
        timer.cancel();
        _refreshController.refreshCompleted();
      }
    });
  }

  bool _canLoadMore = true;
  var focusNode = FocusNode();
  ScrollController scrollController = new ScrollController();
  Future<void> _getColors() async {
    // print("FO_CM_CAH_GetCashTransaction: " + widget.indexSelect.toString());
    print("Load more");
    // _loading = true;
    widget.statementBloc.add(
      GetStatementStock(
          // accountNo: subAccoutList[widget.indexSelect].accountNo.toString(),
          accountNo: globals.accountNo,
          fromDate: convertDateTimetoString(widget.fromDateStock),
          toDate: convertDateTimetoString(widget.toDateStock),
          stockType: "",
          symbol: widget.searchController.text,
          page: 1,
          isBVSC: true),
    );
    await Future.delayed(Duration(seconds: 2));
    setState(() {
      _canLoadMore = false;
      widget.onSelectDate(widget.fromDateStock, widget.toDateStock);
      // _loading = false;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    focusNode.addListener(() {
      print("focusNode.hasFocus: " + focusNode.hasFocus.toString());
      if (focusNode.hasFocus == false) {
        widget.statementBloc.add(
          GetStatementStock(
              accountNo: globals.accountNo,
              // accountNo: subAccoutList[widget.indexSelect]
              //     .accountNo
              //     .toString(),
              fromDate: convertDateTimetoString(widget.fromDateStock),
              toDate: convertDateTimetoString(widget.toDateStock),
              stockType: "",
              symbol: widget.searchController.text,
              page: 1,
              isBVSC: true),
        );
      }
    });
    _getColors();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: SmartRefresher(
        enablePullDown: true,
        enablePullUp: false,
        controller: _refreshController,
        onRefresh: _onRefresh,
        child: GestureDetector(
          onTap: () {
            if (focusNode.hasFocus) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
          child: Column(
            children: [
              Row(children: [
                Expanded(
                  child: Container(
                    // height: 40,
                    padding: EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                    width: GetSize().getWidth(context) * 0.7,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Theme.of(context).shadowColor,
                    ),
                    child: Theme(
                        data: Theme.of(context).copyWith(
                            textSelectionTheme: TextSelectionThemeData(
                                selectionColor: Colors.blue)),
                        child: SearchScreen(
                            focusNode: focusNode,
                            // stockSymbol: '',
                            controller: widget.searchController,
                            itemSubmitted: (text) {
                              widget.statementBloc.add(
                                GetStatementStock(
                                    accountNo: globals.accountNo,
                                    // accountNo: subAccoutList[widget.indexSelect]
                                    //     .accountNo
                                    //     .toString(),
                                    fromDate: convertDateTimetoString(
                                        widget.fromDateStock),
                                    toDate: convertDateTimetoString(
                                        widget.toDateStock),
                                    stockType: "",
                                    symbol: text,
                                    page: 1,
                                    isBVSC: true),
                              );
                            })),
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                InkWell(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (context) => DialogFilter(
                              frDate: widget.fromDateStock,
                              tDate: widget.toDateStock,
                              onTap: (frDate, tDate, onReset) {
                                print("onreset: " + onReset.toString());
                                setState(() {
                                  if (onReset) {
                                    widget.searchController.text = "";
                                  }
                                  widget.fromDateStock = frDate;
                                  widget.toDateStock = tDate;
                                });
                                widget.statementBloc.add(
                                  GetStatementStock(
                                      accountNo: globals.accountNo,
                                      // accountNo: subAccoutList[widget.indexSelect]
                                      //     .accountNo
                                      //     .toString(),
                                      fromDate: convertDateTimetoString(frDate),
                                      toDate: convertDateTimetoString(tDate),
                                      stockType: "",
                                      symbol: widget.searchController.text,
                                      page: 1,
                                      isBVSC: true),
                                );
                              },
                              // rightBloc: widget.rightBloc,
                            )).then((value) {
                      setState(() {});
                    });
                  },
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                    child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset("assets/images/svg/filter_icon.svg",
                              color: ColorConstants().mainColor),
                          Text(
                            LocaleKeys.Filter.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                              color: ColorConstants().mainColor,
                              fontSize: 15,
                            ),
                          )
                        ]),
                    decoration: BoxDecoration(
                      color: Theme.of(context).shadowColor,
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
              ]),
              if (widget.searchController.text != "" &&
                  focusNode.hasFocus == false) ...[
                SizedBox(
                  height: 20,
                ),
                if (widget.listStatementStock.length != 0) ...[
                  widget.isLoading
                      ? SizedBox()
                      : Container(
                          child: Row(
                            children: [
                              SizedBox(
                                width: GetSize().getWidth(context) / 3,
                                child: Text(
                                  widget.searchController.text,
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.clip,
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      color: ColorConstants().white1MBKE,
                                      fontSize: 30,
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          LocaleKeys.opening.tr(),
                                          overflow: TextOverflow.clip,
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .grey15MBKE,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Text(
                                          widget.opening.convertNumberUS(),
                                          overflow: TextOverflow.clip,
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .white1MBKE,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          LocaleKeys.closing.tr(),
                                          overflow: TextOverflow.clip,
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .grey15MBKE,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Text(
                                          (widget.closing).convertNumberUS(),
                                          overflow: TextOverflow.clip,
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .white1MBKE,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                ],
              ],
              SizedBox(
                height: 20,
              ),
              if (widget.listStatementStock.length == 0 &&
                  widget.isLoading != true &&
                  _canLoadMore != true) ...[
                Expanded(
                  child: Text(
                    LocaleKeys.No_data_to_display.tr(),
                    style: TextStyle(fontSize: 15),
                  ),
                )
              ],
              Expanded(
                child: widget.isLoading
                    ? Center(
                        child: LoadIcon(),
                      )
                    : CustomScrollView(
                        controller: scrollController,
                        slivers: [
                          SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                return Container(
                                  decoration: BoxDecoration(
                                    border: Border(
                                      top: index == 0
                                          ? BorderSide(
                                              width: 0.5,
                                              color: ColorConstants().mainColor,
                                            )
                                          : BorderSide.none,
                                      bottom: BorderSide(
                                        width: 0.5,
                                        color: ColorConstants().mainColor,
                                      ),
                                    ),
                                  ),
                                  padding: EdgeInsets.only(bottom: 10, top: 10),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            width:
                                                GetSize().getWidth(context) / 3,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  widget
                                                      .listStatementStock[index]
                                                      .symbol,
                                                  textAlign: TextAlign.left,
                                                  overflow: TextOverflow.clip,
                                                  style: GlobalStyles2
                                                      .normalStyle
                                                      .copyWith(
                                                          color:
                                                              ColorConstants()
                                                                  .white1MBKE,
                                                          fontSize: titleSize,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                ),
                                                SizedBox(
                                                  height: 10,
                                                ),
                                                Text(
                                                  convertDateDateTime(widget
                                                      .listStatementStock[index]
                                                      .date),
                                                  textAlign: TextAlign.left,
                                                  overflow: TextOverflow.clip,
                                                  style: GlobalStyles2
                                                      .normalStyle
                                                      .copyWith(
                                                          color:
                                                              ColorConstants()
                                                                  .grey14MBKE,
                                                          fontSize: textSize,
                                                          fontWeight:
                                                              FontWeight.w400),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Text(
                                                  widget
                                                              .listStatementStock[
                                                                  index]
                                                              .profit >
                                                          0
                                                      ? "+" +
                                                          widget
                                                              .listStatementStock[
                                                                  index]
                                                              .profit
                                                              .convertNumberUS()
                                                      : widget
                                                          .listStatementStock[
                                                              index]
                                                          .profit
                                                          .convertNumberUS(),
                                                  textAlign: TextAlign.left,
                                                  overflow: TextOverflow.clip,
                                                  style: GlobalStyles2
                                                      .normalStyle
                                                      .copyWith(
                                                          color: widget
                                                                      .listStatementStock[
                                                                          index]
                                                                      .profit >
                                                                  0
                                                              ? ColorConstants()
                                                                  .green1MBKE
                                                              : ColorConstants()
                                                                  .red1MBKE,
                                                          fontSize: textSize,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                ),
                                                SizedBox(
                                                  height: 10,
                                                ),
                                                Text(
                                                  widget
                                                      .listStatementStock[index]
                                                      .remark,
                                                  textAlign: TextAlign.right,
                                                  overflow: TextOverflow.clip,
                                                  style: GlobalStyles2
                                                      .normalStyle
                                                      .copyWith(
                                                          color:
                                                              ColorConstants()
                                                                  .grey14MBKE,
                                                          fontSize: textSize,
                                                          fontWeight:
                                                              FontWeight.w400),
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                              childCount: widget.listStatementStock.length,
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

////Sửa thanh search

// import 'dart:async';

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:msvn/main.dart';
// import 'package:msvn/src/enums/server_app.dart';
// import 'package:msvn/src/screens/order_confirmation/widget/textFielSearch.dart';
// import 'package:msvn/src/screens/statement/model/statement_stock_model.dart';
// import 'package:msvn/src/widgets/constants.dart';
// import 'package:msvn/src/widgets/dialog_time.dart';
// import 'package:msvn/src/widgets/load_icon.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';
// import 'package:shared/modules/statement/bloc/statement/statement_state.dart';
// import 'package:shared/modules/statement/model/statement_stock_response.dart';

// import 'package:shared/globals.dart' as globals;

// class StatementSymbolTab extends StatefulWidget {
//   bool isLoading;
//   int indexSelect;
//   Function(DateTime fromDate, DateTime toDate) onSelectDate;
//   List<StatementStockFullModel> listStatementStockFullModel;
//   StatementStockResponse? statementStockRespons;
//   DateTime fromDateStock;
//   DateTime toDateStock;
//   StatementBloc statementBloc;
//   num closing;
//   num opening;
//   TextEditingController searchController;
//   ServerAppType serverAppType;
//   // StatementMoneyResponse? statementMoneyLoadMore;
//   StatementSymbolTab(
//       {super.key,
//       required this.isLoading,
//       required this.indexSelect,
//       required this.onSelectDate,
//       required this.listStatementStockFullModel,
//       required this.statementStockRespons,
//       required this.fromDateStock,
//       required this.toDateStock,
//       required this.statementBloc,
//       required this.serverAppType,
//       required this.opening,
//       required this.closing,
//       required this.searchController});

//   @override
//   State<StatementSymbolTab> createState() => _StatementSymbolTabState();
// }

// class _StatementSymbolTabState extends State<StatementSymbolTab> {
//   GlobalKey key = new GlobalKey();
//   // List<StatementStockModel> widget.listStatementStock = [];
//   RefreshController _refreshController =
//       RefreshController(initialRefresh: false);
//   void _onRefresh() async {
//     widget.statementBloc.add(
//       GetStatementStock(
//           // accountNo: subAccoutList[widget.indexSelect].accountNo.toString(),
//           accountNo: globals.accountNo,
//           fromDate: convertDateTimetoString(widget.fromDateStock),
//           toDate: convertDateTimetoString(widget.toDateStock),
//           stockType: "",
//           symbol: widget.searchController.text,
//           page: 1,
//           isBVSC: true),
//     );
//     Timer.periodic(Duration(milliseconds: 150), (timer) {
//       if (widget.statementBloc.state is StatementLoading) {
//       } else {
//         timer.cancel();
//         _refreshController.refreshCompleted();
//       }
//     });
//   }

//   List<StatementStockModel> _list = [];
//   bool _canLoadMore = true;
//   var focusNode = FocusNode();

//   ScrollController scrollController = new ScrollController();
//   Future<void> _getColors() async {
//     // print("FO_CM_CAH_GetCashTransaction: " + widget.indexSelect.toString());
//     print("Load more");
//     // _loading = true;
//     widget.statementBloc.add(
//       GetStatementStock(
//           // accountNo: subAccoutList[widget.indexSelect].accountNo.toString(),
//           accountNo: globals.accountNo,
//           fromDate: convertDateTimetoString(widget.fromDateStock),
//           toDate: convertDateTimetoString(widget.toDateStock),
//           stockType: "",
//           symbol: widget.searchController.text,
//           page: 1,
//           isBVSC: true),
//     );
//     await Future.delayed(Duration(seconds: 2));
//     setState(() {
//       _canLoadMore = false;
//       widget.onSelectDate(widget.fromDateStock, widget.toDateStock);
//       // _loading = false;
//     });
//   }

//   @override
//   void initState() {
//     // TODO: implement initState
//     focusNode.addListener(() {
//       print("focusNode.hasFocus: " + focusNode.hasFocus.toString());
//       if (focusNode.hasFocus == false) {
//         widget.statementBloc.add(
//           GetStatementStock(
//               accountNo: globals.accountNo,
//               // accountNo: subAccoutList[widget.indexSelect]
//               //     .accountNo
//               //     .toString(),
//               fromDate: convertDateTimetoString(widget.fromDateStock),
//               toDate: convertDateTimetoString(widget.toDateStock),
//               stockType: "",
//               symbol: widget.searchController.text,
//               page: 1,
//               isBVSC: true),
//         );
//       }
//     });
//     _getColors();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     _list = [];
//     if (widget.listStatementStockFullModel.length > 0) {
//       _list = [];
//       for (var element in widget.listStatementStockFullModel) {
//         _list = _list + element.listStatementStock;
//       }
//     }

//     return MediaQuery(
//       data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//       child: SmartRefresher(
//         enablePullDown: true,
//         enablePullUp: false,
//         controller: _refreshController,
//         onRefresh: _onRefresh,
//         child: GestureDetector(
//           onTap: () {
//             if (focusNode.hasFocus) {
//               FocusManager.instance.primaryFocus?.unfocus();
//             }
//           },
//           child: Column(
//             children: [
//               Row(children: [
//                 Expanded(
//                   child: Container(
//                     // height: 40,
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 8,
//                     ),
//                     width: GetSize().getWidth(context) * 0.7,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                       color: Theme.of(context).shadowColor,
//                     ),
//                     child: Theme(
//                         data: Theme.of(context).copyWith(
//                             textSelectionTheme: TextSelectionThemeData(
//                                 selectionColor: Colors.blue)),
//                         child: SearchScreen(
//                             focusNode: focusNode,
//                             // stockSymbol: '',
//                             controller: widget.searchController,
//                             itemSubmitted: (text) {
//                               widget.statementBloc.add(
//                                 GetStatementStock(
//                                     accountNo: globals.accountNo,
//                                     // accountNo: subAccoutList[widget.indexSelect]
//                                     //     .accountNo
//                                     //     .toString(),
//                                     fromDate: convertDateTimetoString(
//                                         widget.fromDateStock),
//                                     toDate: convertDateTimetoString(
//                                         widget.toDateStock),
//                                     stockType: "",
//                                     symbol: text,
//                                     page: 1,
//                                     isBVSC: true),
//                               );
//                             })),
//                   ),
//                 ),
//                 SizedBox(
//                   width: 10,
//                 ),
//                 InkWell(
//                   onTap: () {
//                     showDialog(
//                         context: context,
//                         builder: (context) => DialogFilter(
//                               frDate: widget.fromDateStock,
//                               tDate: widget.toDateStock,
//                               onTap: (frDate, tDate, onReset) {
//                                 print("onreset: " + onReset.toString());
//                                 setState(() {
//                                   if (onReset) {
//                                     widget.searchController.text = "";
//                                   }
//                                   widget.fromDateStock = frDate;
//                                   widget.toDateStock = tDate;
//                                 });
//                                 widget.statementBloc.add(
//                                   GetStatementStock(
//                                       accountNo: globals.accountNo,
//                                       // accountNo: subAccoutList[widget.indexSelect]
//                                       //     .accountNo
//                                       //     .toString(),
//                                       fromDate: convertDateTimetoString(frDate),
//                                       toDate: convertDateTimetoString(tDate),
//                                       stockType: "",
//                                       symbol: widget.searchController.text,
//                                       page: 1,
//                                       isBVSC: true),
//                                 );
//                               },
//                               // rightBloc: widget.rightBloc,
//                             )).then((value) {
//                       setState(() {});
//                     });
//                   },
//                   child: Container(
//                     alignment: Alignment.center,
//                     padding: EdgeInsets.symmetric(vertical: 12, horizontal: 15),
//                     child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           SvgPicture.asset("assets/images/svg/filter_icon.svg"),
//                           Text(
//                             LocaleKeys.Filter.tr(),
//                             style: GlobalStyles2.normalStyle.copyWith(
//                               color: ColorConstants().mainColor,
//                               fontSize: 15,
//                             ),
//                           )
//                         ]),
//                     decoration: BoxDecoration(
//                       color: ColorConstants().blue2MBKE,
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 10,
//                 ),
//               ]),
//               if (widget.searchController.text != "" &&
//                   focusNode.hasFocus == false) ...[
//                 SizedBox(
//                   height: 20,
//                 ),
//                 if (widget.listStatementStockFullModel.length == 1) ...[
//                   widget.isLoading
//                       ? SizedBox()
//                       : Container(
//                           child: Row(
//                             children: [
//                               SizedBox(
//                                 width: GetSize().getWidth(context) / 3,
//                                 child: Text(
//                                   widget.listStatementStockFullModel[0].symbol,
//                                   textAlign: TextAlign.left,
//                                   overflow: TextOverflow.clip,
//                                   style: GlobalStyles2.normalStyle.copyWith(
//                                       color: ColorConstants().white1MBKE,
//                                       fontSize: 30,
//                                       fontWeight: FontWeight.w700),
//                                 ),
//                               ),
//                               Expanded(
//                                 child: Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           LocaleKeys.opening.tr(),
//                                           overflow: TextOverflow.clip,
//                                           style: GlobalStyles2.normalStyle
//                                               .copyWith(
//                                                   color: ColorConstants()
//                                                       .grey15MBKE,
//                                                   fontSize: 14,
//                                                   fontWeight: FontWeight.w500),
//                                         ),
//                                         SizedBox(
//                                           height: 10,
//                                         ),
//                                         Text(
//                                           widget.listStatementStockFullModel[0]
//                                               .opening
//                                               .convertNumberUS(),
//                                           overflow: TextOverflow.clip,
//                                           style: GlobalStyles2.normalStyle
//                                               .copyWith(
//                                                   color: ColorConstants()
//                                                       .white1MBKE,
//                                                   fontSize: 14,
//                                                   fontWeight: FontWeight.w500),
//                                         ),
//                                       ],
//                                     ),
//                                     SizedBox(
//                                       width: 10,
//                                     ),
//                                     Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.end,
//                                       children: [
//                                         Text(
//                                           LocaleKeys.closing.tr(),
//                                           overflow: TextOverflow.clip,
//                                           style: GlobalStyles2.normalStyle
//                                               .copyWith(
//                                                   color: ColorConstants()
//                                                       .grey15MBKE,
//                                                   fontSize: 14,
//                                                   fontWeight: FontWeight.w500),
//                                         ),
//                                         SizedBox(
//                                           height: 10,
//                                         ),
//                                         Text(
//                                           (widget.listStatementStockFullModel[0]
//                                                   .close)
//                                               .convertNumberUS(),
//                                           overflow: TextOverflow.clip,
//                                           style: GlobalStyles2.normalStyle
//                                               .copyWith(
//                                                   color: ColorConstants()
//                                                       .white1MBKE,
//                                                   fontSize: 14,
//                                                   fontWeight: FontWeight.w500),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               )
//                             ],
//                           ),
//                         )
//                 ],
//               ],
//               SizedBox(
//                 height: 20,
//               ),
//               Expanded(
//                 child: widget.isLoading
//                     ? Center(
//                         child: LoadIcon(),
//                       )
//                     : CustomScrollView(
//                         controller: scrollController,
//                         slivers: [
//                           SliverList(
//                             delegate: SliverChildBuilderDelegate(
//                               (context, index) {
//                                 return Container(
//                                   decoration: BoxDecoration(
//                                     border: Border(
//                                       top: index == 0
//                                           ? BorderSide(
//                                               width: 0.5,
//                                               color: ColorConstants().mainColor,
//                                             )
//                                           : BorderSide.none,
//                                       bottom: BorderSide(
//                                         width: 0.5,
//                                         color: ColorConstants().mainColor,
//                                       ),
//                                     ),
//                                   ),
//                                   padding: EdgeInsets.only(bottom: 10, top: 10),
//                                   child: Column(
//                                     children: [
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           SizedBox(
//                                             width:
//                                                 GetSize().getWidth(context) / 3,
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 Text(
//                                                   _list[index].symbol,
//                                                   textAlign: TextAlign.left,
//                                                   overflow: TextOverflow.clip,
//                                                   style: GlobalStyles2
//                                                       .normalStyle
//                                                       .copyWith(
//                                                           color:
//                                                               ColorConstants()
//                                                                   .white1MBKE,
//                                                           fontSize: titleSize,
//                                                           fontWeight:
//                                                               FontWeight.w500),
//                                                 ),
//                                                 SizedBox(
//                                                   height: 10,
//                                                 ),
//                                                 Text(
//                                                   convertDateDateTime(
//                                                       _list[index].date),
//                                                   textAlign: TextAlign.left,
//                                                   overflow: TextOverflow.clip,
//                                                   style: GlobalStyles2
//                                                       .normalStyle
//                                                       .copyWith(
//                                                           color:
//                                                               ColorConstants()
//                                                                   .grey14MBKE,
//                                                           fontSize: textSize,
//                                                           fontWeight:
//                                                               FontWeight.w400),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                           Expanded(
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.end,
//                                               children: [
//                                                 Text(
//                                                   _list[index].profit > 0
//                                                       ? "+" +
//                                                           _list[index]
//                                                               .profit
//                                                               .convertNumberUS()
//                                                       : _list[index]
//                                                           .profit
//                                                           .convertNumberUS(),
//                                                   textAlign: TextAlign.left,
//                                                   overflow: TextOverflow.clip,
//                                                   style: GlobalStyles2
//                                                       .normalStyle
//                                                       .copyWith(
//                                                           color: _list[index]
//                                                                       .profit >
//                                                                   0
//                                                               ? ColorConstants()
//                                                                   .green1MBKE
//                                                               : ColorConstants()
//                                                                   .red1MBKE,
//                                                           fontSize: textSize,
//                                                           fontWeight:
//                                                               FontWeight.w500),
//                                                 ),
//                                                 SizedBox(
//                                                   height: 10,
//                                                 ),
//                                                 Text(
//                                                   _list[index].remark,
//                                                   textAlign: TextAlign.right,
//                                                   overflow: TextOverflow.clip,
//                                                   style: GlobalStyles2
//                                                       .normalStyle
//                                                       .copyWith(
//                                                           color:
//                                                               ColorConstants()
//                                                                   .grey14MBKE,
//                                                           fontSize: textSize,
//                                                           fontWeight:
//                                                               FontWeight.w400),
//                                                 ),
//                                               ],
//                                             ),
//                                           )
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               },
//                               childCount: _list.length,
//                             ),
//                           ),
//                         ],
//                       ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
