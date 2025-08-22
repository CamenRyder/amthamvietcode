import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/time_constants.dart';
import 'package:msvn/src/enums/server_app.dart';
import 'package:msvn/src/screens/statement_msvn/model/statement_money_model.dart';
import 'package:msvn/src/screens/statement_msvn/widget/dialog_calendart.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared/modules/statement/bloc/statement/statement_state.dart';
import 'package:shared/modules/statement/model/statement_money_response.dart';
import 'package:shared/globals.dart' as globals;

class StatementMoneyTab extends StatefulWidget {
  bool isLoading;
  int indexSelect;
  Function(DateTime fromDateMoney, DateTime toDateMoney) onSelectDate;
  List<StatementMoneyModel> listStatementMoney;
  StatementMoneyResponse? statementMoneyRespons;
  StatementBloc statementBloc;
  StatementMoneyResponse? statementMoneyLoadMore;
  DateTime fromDateMoney;
  DateTime toDateMoney;
  ServerAppType serverAppType;
  StatementMoneyTab(
      {super.key,
      required this.onSelectDate,
      required this.listStatementMoney,
      required this.indexSelect,
      this.statementMoneyLoadMore,
      this.statementMoneyRespons,
      required this.fromDateMoney,
      required this.toDateMoney,
      required this.statementBloc,
      required this.isLoading,
      required this.serverAppType});

  @override
  State<StatementMoneyTab> createState() => _StatementMoneyTabState();
}

// List<StatementMoneyModel>  listSidtatementMoney = [
//   StatementMoneyModel(
//       id: 1,
//       title: "Thu mua chugn17 khoán giá rẻ sình",
//       money: 5000000000,
//       date: "20220302"),
//   StatementMoneyModel(
//       id: 1,
//       title: "Thu mua chugn17 khoán giá rẻ sình",
//       money: 4230000000,
//       date: "20220301"),
//   StatementMoneyModel(
//       id: 1,
//       title: "Thu mua chugn17 khoán giá rẻ sình",
//       money: 5990000000,
//       date: "20220303"),
//   StatementMoneyModel(
//       id: 1,
//       title: "Thu mua chugn17 khoán giá rẻ sình",
//       money: 5550000000,
//       date: "20220303")
// ];

class _StatementMoneyTabState extends State<StatementMoneyTab> {
  DateTime viewFromDate = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
  DateTime viewToDate = DateTime.now();
  static const double _endReachedThreshold = 500;
  ScrollController scrollController = new ScrollController();

  bool conditionDateTime(DateTime frDate, DateTime tDate) {
    var now = DateTime.now();
    var minDate = DateTime(tDate.year, tDate.month - 6, tDate.day);

    if (frDate.compareTo(DateTime.now()) > 0 ||
        tDate.compareTo(DateTime.now()) > 0) {
      // setState(() {
      //   widget.frDate = viewFromDate;
      //   widget.tDate = viewToDate;
      // });
      showErrorAlertBVSC(context, LocaleKeys.ECI381.tr(), null, () {});

      return false;
    } else if (frDate.compareTo(tDate) > 0) {
      showErrorAlertBVSC(context, LocaleKeys.ECI337.tr(), null, () {});
      return false;
    }
    if (frDate.compareTo(minDate) < 0) {
      showErrorAlertBVSC(context, LocaleKeys.ECI380_2.tr(), null, () {});
      return false;
    } else if (frDate.compareTo(tDate) > 0) {
      showErrorAlertBVSC(context, LocaleKeys.ECI251.tr(), null, () {});
      return false;
    } else {
      return true;
    }
  }

  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  void _onRefresh() async {
    widget.statementBloc.add(GetStatementMoney(
        accountNo: globals.accountNo,
        page: 1,
        fromDate: convertDateTimetoString(widget.fromDateMoney),
        toDate: convertDateTimetoString(widget.toDateMoney),
        isBVSC: true));
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      if (widget.statementBloc.state is StatementInitial) {
      } else {
        timer.cancel();
        _refreshController.refreshCompleted();
      }
    });
  }

  bool checkLoad() {
    try {
      if (widget.statementMoneyRespons != null) {
        if (widget.statementMoneyRespons!.retCode == "1") {
          return true;
        } else {
          return false;
        }
      } else {
        return true;
      }
    } catch (e) {
      return true;
    }
  }

  String getBalance(StatementMoneyResponse? response) {
    try {
      return response!.result![0].balance!.convertNumberUS();
    } catch (e) {
      return "0";
    }
  }

  String getEndBalance(StatementMoneyResponse? response) {
    try {
      return response == null
          ? "0"
          : response.result!.length == 0
              ? "0"
              : response
                  .result![widget.statementMoneyRespons!.result!.length - 1]
                  .balance!
                  .convertNumberUS();
    } catch (e) {
      return "0";
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    widget.statementBloc.add(GetStatementMoney(
        accountNo: globals.accountNo,
        page: 1,
        fromDate: convertDateTimetoString(widget.fromDateMoney),
        toDate: convertDateTimetoString(widget.toDateMoney),
        isBVSC: true));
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
        child: Column(
          children: [
            BlocBuilder<StatementBloc, StatementState>(
                bloc: widget.statementBloc,
                builder: (BuildContext context, StatementState state) {
                  return Column(
                    children: [
                      Container(
                        width: double.infinity,
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            //lọc từ ngày

                            Container(
                              height: 45,
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    width: 0.25,
                                    color: ColorConstants().grey16MBKE,
                                  ),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    LocaleKeys.From_date.tr(),
                                    style: GlobalStyles.normalStyle.copyWith(
                                      color: ColorConstants().grey15MBKE,
                                      fontSize: textSize,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      showDialogCalendar(context, (value) {
                                        setState(() {
                                          widget.fromDateMoney = value;
                                        });
                                      }, () {
                                        if (conditionDateTime(
                                            widget.fromDateMoney,
                                            widget.toDateMoney)) {
                                          setState(() {
                                            viewFromDate = widget.fromDateMoney;
                                          });
                                          widget.statementBloc.add(
                                            GetStatementMoney(
                                              accountNo: globals.accountNo,
                                              // accountNo: subAccoutList[widget.indexSelect]
                                              //     .accountNo
                                              //     .toString(),
                                              page: 1,
                                              isBVSC: true,
                                              fromDate: convertDateTimetoString(
                                                  widget.fromDateMoney),
                                              toDate: convertDateTimetoString(
                                                  widget.toDateMoney),
                                            ),
                                          );
                                        } else {
                                          setState(() {
                                            widget.fromDateMoney = viewFromDate;
                                          });
                                        }
                                      }, widget.fromDateMoney);
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          state is StatementLoading
                                              ? convertDateDateTime(
                                                  viewFromDate)
                                              : convertDateDateTime(
                                                  widget.fromDateMoney),
                                          style:
                                              GlobalStyles.normalStyle.copyWith(
                                            color: ColorConstants().mainColor,
                                            fontSize: textSize,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Icon(
                                          Icons.calendar_month,
                                          color: ColorConstants().mainColor,
                                          size: titleSize,
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),

                            // lọc đến ngày

                            Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    width: 0.25,
                                    color: ColorConstants().grey16MBKE,
                                  ),
                                ),
                              ),
                              height: 45,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    LocaleKeys.To_date.tr(),
                                    style: GlobalStyles.normalStyle.copyWith(
                                      color: ColorConstants().grey15MBKE,
                                      fontSize: textSize,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      showDialogCalendar(context, (value) {
                                        setState(() {
                                          widget.toDateMoney = value;
                                        });
                                      }, () {
                                        if (conditionDateTime(
                                            widget.fromDateMoney,
                                            widget.toDateMoney)) {
                                          setState(() {
                                            viewToDate = widget.toDateMoney;
                                          });
                                          widget.statementBloc.add(
                                            GetStatementMoney(
                                                // accountNo: subAccoutList[widget.indexSelect]
                                                //     .accountNo
                                                //     .toString(),
                                                accountNo: globals.accountNo,
                                                page: 1,
                                                fromDate:
                                                    convertDateTimetoString(
                                                        widget.fromDateMoney),
                                                toDate: convertDateTimetoString(
                                                    widget.toDateMoney),
                                                isBVSC: true),
                                          );
                                        } else {
                                          setState(() {
                                            widget.toDateMoney = viewToDate;
                                          });
                                        }
                                      }, widget.toDateMoney);
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          state is StatementLoading
                                              ? convertDateDateTime(viewToDate)
                                              : convertDateDateTime(
                                                  widget.toDateMoney),
                                          style:
                                              GlobalStyles.normalStyle.copyWith(
                                            color: ColorConstants().mainColor,
                                            fontSize: textSize,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Icon(
                                          Icons.calendar_month,
                                          color: ColorConstants().mainColor,
                                          size: titleSize,
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            //nút mở rộng bộ lọc
                            Spacer(),
                            GestureDetector(
                              onTap: () {
                                showDialog(
                                    context: context,
                                    builder: (context) => DialogFilter(
                                          frDate: widget.fromDateMoney,
                                          tDate: widget.toDateMoney,
                                          onTap: (frDate, tDate, onReset) {
                                            setState(() {
                                              widget.fromDateMoney = frDate;
                                              viewFromDate = frDate;
                                              widget.toDateMoney = tDate;
                                              viewToDate = tDate;
                                            });
                                            widget.statementBloc.add(
                                              GetStatementMoney(
                                                  // accountNo:
                                                  //     subAccoutList[widget.indexSelect]
                                                  //         .accountNo
                                                  //         .toString(),
                                                  accountNo: globals.accountNo,
                                                  page: 1,
                                                  fromDate:
                                                      convertDateTimetoString(
                                                          frDate),
                                                  toDate:
                                                      convertDateTimetoString(
                                                          tDate),
                                                  isBVSC: true),
                                            );
                                            // widget.onSelectDate(widget.fromDateMoney, widget.toDateMoney);
                                          },
                                          // rightBloc: widget.rightBloc,
                                        ));
                              },
                              child: Container(
                                alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 15),
                                child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        "assets/images/svg/filter_icon.svg",
                                        color: ColorConstants().mainColor,
                                      ),
                                      Text(
                                        LocaleKeys.Filter.tr(),
                                        style:
                                            GlobalStyles2.normalStyle.copyWith(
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
                            )
                          ],
                        ),
                      ),

                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   crossAxisAlignment: CrossAxisAlignment.center,
                      //   children: [
                      //     //lọc từ ngày

                      //     Expanded(
                      //       child: Row(
                      //         children: [
                      //           Container(
                      //             height: 45,
                      //             decoration: BoxDecoration(
                      //               border: Border(
                      //                 bottom: BorderSide(
                      //                   width: 0.25,
                      //                   color: ColorConstants().grey16MBKE,
                      //                 ),
                      //               ),
                      //             ),
                      //             child: Column(
                      //               crossAxisAlignment:
                      //                   CrossAxisAlignment.start,
                      //               children: [
                      //                 Text(
                      //                   LocaleKeys.From_date.tr(),
                      //                   style:
                      //                       GlobalStyles2.normalStyle.copyWith(
                      //                     color: ColorConstants().grey15MBKE,
                      //                     fontSize: titleSize *
                      //                         MediaQuery.textScaleFactorOf(
                      //                             context),
                      //                   ),
                      //                 ),
                      //                 GestureDetector(
                      //                   onTap: () {
                      //                     showDialogCalendar(context, (value) {
                      //                       setState(() {
                      //                         widget.fromDateMoney = value;
                      //                       });
                      //                     }, () {
                      //                       if (conditionDateTime(
                      //                           widget.fromDateMoney,
                      //                           widget.toDateMoney)) {
                      //                         setState(() {
                      //                           viewFromDate =
                      //                               widget.fromDateMoney;
                      //                         });
                      //                         widget.statementBloc.add(
                      //                           GetStatementMoney(
                      //                             accountNo: globals.accountNo,
                      //                             // accountNo: subAccoutList[widget.indexSelect]
                      //                             //     .accountNo
                      //                             //     .toString(),
                      //                             page: 1,
                      //                             isBVSC: true,
                      //                             fromDate:
                      //                                 convertDateTimetoString(
                      //                                     widget.fromDateMoney),
                      //                             toDate:
                      //                                 convertDateTimetoString(
                      //                                     widget.toDateMoney),
                      //                           ),
                      //                         );
                      //                       } else {
                      //                         setState(() {
                      //                           widget.fromDateMoney =
                      //                               viewFromDate;
                      //                         });
                      //                       }
                      //                     }, widget.fromDateMoney);
                      //                   },
                      //                   child: Row(
                      //                     mainAxisAlignment:
                      //                         MainAxisAlignment.start,
                      //                     children: [
                      //                       Text(
                      //                         state is StatementLoading
                      //                             ? convertDateDateTime(
                      //                                 viewFromDate)
                      //                             : convertDateDateTime(
                      //                                 widget.fromDateMoney),
                      //                         style: GlobalStyles2.normalStyle
                      //                             .copyWith(
                      //                           color:
                      //                               ColorConstants().mainColor,
                      //                           fontSize: textSize,
                      //                         ),
                      //                       ),
                      //                       const SizedBox(
                      //                         width: 3,
                      //                       ),
                      //                       Icon(
                      //                         Icons.calendar_month,
                      //                         color: ColorConstants().mainColor,
                      //                         size: titleSize,
                      //                       )
                      //                     ],
                      //                   ),
                      //                 )
                      //               ],
                      //             ),
                      //           ),
                      //           SizedBox(
                      //             width: 15,
                      //           ),

                      //           // lọc đến ngày

                      //           Container(
                      //             decoration: BoxDecoration(
                      //               border: Border(
                      //                 bottom: BorderSide(
                      //                   width: 0.25,
                      //                   color: ColorConstants().grey16MBKE,
                      //                 ),
                      //               ),
                      //             ),
                      //             height: 45,
                      //             child: Column(
                      //               crossAxisAlignment:
                      //                   CrossAxisAlignment.start,
                      //               children: [
                      //                 Text(
                      //                   LocaleKeys.To_date.tr(),
                      //                   style:
                      //                       GlobalStyles2.normalStyle.copyWith(
                      //                     color: ColorConstants().grey15MBKE,
                      //                     fontSize: titleSize,
                      //                   ),
                      //                 ),
                      //                 GestureDetector(
                      //                   onTap: () {
                      //                     showDialogCalendar(context, (value) {
                      //                       setState(() {
                      //                         widget.toDateMoney = value;
                      //                       });
                      //                     }, () {
                      //                       if (conditionDateTime(
                      //                           widget.fromDateMoney,
                      //                           widget.toDateMoney)) {
                      //                         setState(() {
                      //                           viewToDate = widget.toDateMoney;
                      //                         });
                      //                         widget.statementBloc.add(
                      //                           GetStatementMoney(
                      //                               // accountNo: subAccoutList[widget.indexSelect]
                      //                               //     .accountNo
                      //                               //     .toString(),
                      //                               accountNo:
                      //                                   globals.accountNo,
                      //                               page: 1,
                      //                               fromDate:
                      //                                   convertDateTimetoString(
                      //                                       widget
                      //                                           .fromDateMoney),
                      //                               toDate:
                      //                                   convertDateTimetoString(
                      //                                       widget.toDateMoney),
                      //                               isBVSC: true),
                      //                         );
                      //                       } else {
                      //                         setState(() {
                      //                           widget.toDateMoney = viewToDate;
                      //                         });
                      //                       }
                      //                     }, widget.toDateMoney);
                      //                   },
                      //                   child: Row(
                      //                     mainAxisAlignment:
                      //                         MainAxisAlignment.start,
                      //                     children: [
                      //                       Text(
                      //                         state is StatementLoading
                      //                             ? convertDateDateTime(
                      //                                 viewToDate)
                      //                             : convertDateDateTime(
                      //                                 widget.toDateMoney),
                      //                         style: GlobalStyles2.normalStyle
                      //                             .copyWith(
                      //                           color:
                      //                               ColorConstants().mainColor,
                      //                           fontSize: textSize,
                      //                         ),
                      //                       ),
                      //                       const SizedBox(
                      //                         width: 10,
                      //                       ),
                      //                       Icon(
                      //                         Icons.calendar_month,
                      //                         color: ColorConstants().mainColor,
                      //                         size: titleSize,
                      //                       )
                      //                     ],
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //           SizedBox(
                      //             width: 10,
                      //           ),
                      //         ],
                      //       ),
                      //     ),

                      //     //nút mở rộng bộ lọc
                      //     //0908137030
                      //     InkWell(
                      //       onTap: () {
                      //         showDialog(
                      //             context: context,
                      //             builder: (context) => DialogFilter(
                      //                   frDate: widget.fromDateMoney,
                      //                   tDate: widget.toDateMoney,
                      //                   onTap: (frDate, tDate, onReset) {
                      //                     setState(() {
                      //                       widget.fromDateMoney = frDate;
                      //                       viewFromDate = frDate;
                      //                       widget.toDateMoney = tDate;
                      //                       viewToDate = tDate;
                      //                     });
                      //                     widget.statementBloc.add(
                      //                       GetStatementMoney(
                      //                           // accountNo:
                      //                           //     subAccoutList[widget.indexSelect]
                      //                           //         .accountNo
                      //                           //         .toString(),
                      //                           accountNo: globals.accountNo,
                      //                           page: 1,
                      //                           fromDate:
                      //                               convertDateTimetoString(
                      //                                   frDate),
                      //                           toDate: convertDateTimetoString(
                      //                               tDate),
                      //                           isBVSC: true),
                      //                     );
                      //                     // widget.onSelectDate(widget.fromDateMoney, widget.toDateMoney);
                      //                   },
                      //                   // rightBloc: widget.rightBloc,
                      //                 ));
                      //       },
                      //       child: Container(
                      //         alignment: Alignment.center,
                      //         padding: EdgeInsets.symmetric(
                      //             vertical: 12, horizontal: 15),
                      //         child: Row(
                      //             mainAxisSize: MainAxisSize.min,
                      //             mainAxisAlignment: MainAxisAlignment.center,
                      //             children: [
                      //               SvgPicture.asset(
                      //                   "assets/images/svg/filter_icon.svg"),
                      //               Text(
                      //                 LocaleKeys.Filter.tr(),
                      //                 style: GlobalStyles2.normalStyle.copyWith(
                      //                   color: ColorConstants().mainColor,
                      //                   fontSize: 15,
                      //                 ),
                      //               )
                      //             ]),
                      //         decoration: BoxDecoration(
                      //           color: ColorConstants().blue2MBKE,
                      //           borderRadius: BorderRadius.circular(14),
                      //         ),
                      //       ),
                      //     )
                      //   ],
                      // ),

                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          //Đầu kỳ
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                LocaleKeys.opening.tr(),
                                style: GlobalStyles2.normalStyle.copyWith(
                                    color: ColorConstants().grey15MBKE,
                                    fontSize: textSize),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Text(getBalance(widget.statementMoneyRespons),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: ColorConstants().white1MBKE,
                                      fontSize: appBarSize))
                            ],
                          ),

                          SizedBox(
                            width: 10,
                          ),
                          //Cuối kỳ

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                LocaleKeys.closing.tr(),
                                style: GlobalStyles2.normalStyle.copyWith(
                                    color: ColorConstants().grey15MBKE,
                                    fontSize: textSize),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Text(getEndBalance(widget.statementMoneyRespons),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      color: ColorConstants().white1MBKE,
                                      fontWeight: FontWeight.w400,
                                      fontSize: appBarSize))
                            ],
                          )
                        ],
                      ),

                      SizedBox(
                        height: 20,
                      ),
                      //đường kẻ
                    ],
                  );
                }),
            if (widget.isLoading == true) ...[
              Expanded(
                child: Center(
                  child: LoadIcon(),
                ),
              ),
            ] else if (widget.listStatementMoney.length == 0 ||
                checkLoad() == true) ...[
              Expanded(
                child: Text(
                  LocaleKeys.No_data_to_display.tr(),
                  style: TextStyle(fontSize: 15),
                ),
              )
            ] else ...[
              Expanded(
                child: CustomScrollView(controller: scrollController, slivers: [
                  // CupertinoSliverRefreshControl(
                  //   onRefresh: _refresh,
                  // ),
                  BlocBuilder<StatementBloc, StatementState>(
                      bloc: widget.statementBloc,
                      builder: (BuildContext context, StatementState state) {
                        if (state is StatementLoading) {
                          return SliverList(
                            delegate: SliverChildListDelegate(
                              [
                                Container(
                                  height: GetSize().getHeight(context) / 3,
                                  padding: EdgeInsets.only(
                                      top: 15,
                                      bottom: GetSize().getHeight(context) / 3),
                                  alignment: Alignment.center,
                                  child: CircularProgressIndicator(),
                                ),
                              ],
                            ),
                          );
                        }
                        return SliverList(
                          delegate:
                              SliverChildBuilderDelegate((context, index) {
                            DateTime? date = convertStringtoDateTime(
                                widget.listStatementMoney[index].date);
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
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          widget
                                              .listStatementMoney[index].title,
                                          textAlign: TextAlign.left,
                                          overflow: TextOverflow.clip,
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
                                                  color: ColorConstants()
                                                      .white1MBKE,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          widget.listStatementMoney[index]
                                                      .money >
                                                  0
                                              ? "+" +
                                                  widget
                                                      .listStatementMoney[index]
                                                      .money
                                                      .convertNumberUS()
                                              : widget.listStatementMoney[index]
                                                  .money
                                                  .convertNumberUS(),
                                          textAlign: TextAlign.right,
                                          overflow: TextOverflow.clip,
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
                                                  color: widget
                                                              .listStatementMoney[
                                                                  index]
                                                              .money >
                                                          0
                                                      ? ColorConstants()
                                                          .green1MBKE
                                                      : ColorConstants()
                                                          .white1MBKE,
                                                  fontSize: titleSize,
                                                  fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    convertDateDateTime(date!),
                                    textAlign: TextAlign.left,
                                    overflow: TextOverflow.clip,
                                    style: GlobalStyles2.normalStyle.copyWith(
                                        color: Color(0xFF8B8B8D),
                                        fontSize: titleSize,
                                        fontWeight: FontWeight.w300),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                            );
                          }, childCount: widget.listStatementMoney.length),
                        );
                      }),
                ]),
              ),
            ]
          ],
        ),
      ),
    );
  }
  // }
}
