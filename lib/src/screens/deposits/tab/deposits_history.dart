import 'dart:async';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/deposits/model/deposits_history_view_model.dart';
import 'package:msvn/src/screens/deposits/widget/dialog_filter.dart';
import 'package:msvn/src/screens/order_confirmation/widget/dialog_time.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:shared/globals.dart' as globals;
import 'package:msvn/src/widgets/dialog_calendart.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared/modules/deposits/model/deposit_money_transfer_history_model.dart';

import '../../advance_money_msvn/widget/load_icon.dart';

class DepositsHistory extends StatefulWidget {
  DepositsBloc depositsBloc;
  DateTime fromDate;
  DateTime toDate;
  String min;
  String max;
  List<DepositsHistoryViewModel> listDepositsHistoryViewModel = [];
  DepositHistoryResponse? depositHistoryResponse;
  num selectStatus;
  DepositsHistory(
      {super.key,
      required this.depositsBloc,
      required this.fromDate,
      required this.toDate,
      required this.min,
      required this.max,
      required this.listDepositsHistoryViewModel,
      required this.depositHistoryResponse,
      required this.selectStatus});

  @override
  State<DepositsHistory> createState() => _DepositsHistoryState();
}

RefreshController _refreshController = RefreshController(initialRefresh: false);
DateTime viewFromDate = DateTime(
    DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
DateTime viewToDate = DateTime.now();



class _DepositsHistoryState extends State<DepositsHistory> {
  void _onRefresh() async { Timer.periodic(Duration(milliseconds: 150), (timer) {
      if (widget.depositsBloc.state is DepositsInitial) {
      } else {
        timer.cancel();
        _refreshController.refreshCompleted();
      }
    });}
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
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
                                  widget.fromDate = value;
                                });
                              }, () {
                                if (conditionDateTime(
                                        widget.fromDate, widget.toDate) ==
                                    true) {
                                  setState(() {
                                    viewFromDate = widget.fromDate;
                                  });
                                  _getData(
                                      widget.min,
                                      widget.max,
                                      widget.fromDate,
                                      widget.toDate,
                                      widget.selectStatus);
                                } else {
                                  setState(() {
                                    widget.fromDate = viewFromDate;
                                  });
                                }
                              }, widget.fromDate);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  widget.depositsBloc.state is DepositsLoading
                                      ? convertDateDateTime(viewFromDate)
                                          .toString()
                                      : convertDateDateTime(widget.fromDate)
                                          .toString(),
                                  style: GlobalStyles.normalStyle.copyWith(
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
                                  widget.toDate = value;
                                });
                              }, () {
                                if (conditionDateTime(
                                        widget.fromDate, widget.toDate) ==
                                    true) {
                                  setState(() {
                                    viewToDate = widget.toDate;
                                  });
                                  _getData(
                                      widget.min,
                                      widget.max,
                                      widget.fromDate,
                                      widget.toDate,
                                      widget.selectStatus);
                                } else {
                                  setState(() {
                                    widget.toDate = viewToDate;
                                  });
                                }
                              }, widget.toDate);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  widget.depositsBloc.state is DepositsLoading
                                      ? convertDateDateTime(viewToDate)
                                          .toString()
                                      : convertDateDateTime(widget.toDate)
                                          .toString(),
                                  style: GlobalStyles.normalStyle.copyWith(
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
                            builder: (context) => DialogFilterDeposits(
                                  frDate: widget.fromDate,
                                  tDate: widget.toDate,
                                  min: widget.min,
                                  max: widget.max,
                                  selectStatus: widget.selectStatus,
                                  onTap: (frDate, tDate, _min, _max, status) {
                                    setState(() {
                                      widget.fromDate = frDate;
                                      viewFromDate = frDate;
                                      widget.toDate = tDate;
                                      viewToDate = tDate;
                                    });
                                    _getData(_min, _max, frDate, tDate, status);
                                    // widget.onSelectDate(widget.fromDate, widget.toDate);
                                  },
                                  // rightBloc: widget.rightBloc,
                                ));
                      },
                      child: Container(
                        alignment: Alignment.center,
                        padding:
                            EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                        child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/images/svg/filter_icon.svg',
                                color: ColorConstants().mainColor,
                              ),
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
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 25,
              ),
              //Đợi api
              Text(LocaleKeys.total_advance.tr(),
                  style: GlobalStyles2.normalStyle.copyWith(
                      color: ColorConstants().mainColor, fontSize: textSize)),
              SizedBox(
                height: 5,
              ),
              Text(
                _getCountCash().convertNumberUS(),
                style: GlobalStyles2.normalStyle.copyWith(
                    fontWeight: FontWeight.w600,
                    color: ColorConstants().white1MBKE,
                    fontSize: 25),
              ),
              SizedBox(
                height: 25,
              ),
            ]),
            if (widget.depositsBloc.state is DepositsLoading) ...[
              Expanded(
                  child: Center(
                child: LoadIcon(),
              ))
            ] else ...[
              Expanded(
                child: widget.listDepositsHistoryViewModel.length == 0
                    ? Text(
                        LocaleKeys.No_data_to_display.tr(),
                        style: GlobalStyles2.boldStyle.copyWith(fontSize: 15),
                      )
                    : CustomScrollView(slivers: [
                        BlocBuilder<DepositsBloc, DepositsState>(
                            bloc: widget.depositsBloc,
                            builder:
                                (BuildContext context, DepositsState state) {
                              // if (state is AdvanceMoneyLoading) {
                              //   return SliverList(
                              //     delegate: SliverChildListDelegate(
                              //       [
                              //         Container(
                              //           height: GetSize().getHeight(context) / 2,
                              //           padding: EdgeInsets.only(bottom: 16),
                              //           alignment: Alignment.center,
                              //           child: LoadIcon(),
                              //         ),
                              //       ],
                              //     ),
                              //   );
                              // } else {
                              return SliverList(
                                delegate: SliverChildBuilderDelegate(
                                    (context, index) {
                                  DateTime date = DateTime.now();
                                  return Container(
                                    child: Column(
                                      children: [
                                        if (index == 0) ...[
                                          Container(
                                            height: 0.5,
                                            width: double.infinity,
                                            color: ColorConstants().mainColor,
                                          )
                                        ],
                                        SizedBox(
                                          height: 8,
                                        ),
                                        // Row(
                                        //   mainAxisAlignment:
                                        //       MainAxisAlignment.spaceBetween,
                                        //   children: [
                                        //     Expanded(
                                        //       child: Column(
                                        //         crossAxisAlignment:
                                        //             CrossAxisAlignment.start,
                                        //         children: [
                                        //           Text(
                                        //               widget
                                        //                   .listDepositsHistoryViewModel[
                                        //                       index]
                                        //                   .text, // LocaleKeys.advance_sales.tr(),
                                        //               maxLines: 5,
                                        //               style: GlobalStyles2
                                        //                   .normalStyle
                                        //                   .copyWith(
                                        //                       color: ColorConstants()
                                        //                           .white1MBKE,
                                        //                       fontWeight:
                                        //                           FontWeight
                                        //                               .w600,
                                        //                       fontSize:
                                        //                           textSize)),
                                        //           SizedBox(
                                        //             height: 5,
                                        //           ),
                                        //           Text(
                                        //             convertDateDateTime(widget
                                        //                 .listDepositsHistoryViewModel[
                                        //                     0]
                                        //                 .date),
                                        //             style: GlobalStyles2
                                        //                 .normalStyle
                                        //                 .copyWith(
                                        //                     color: Color(
                                        //                         0xFF8B8B8D),
                                        //                     fontSize: textSize),
                                        //           ),
                                        //         ],
                                        //       ),
                                        //     ),
                                        //     Expanded(
                                        //       child: Column(
                                        //         crossAxisAlignment:
                                        //             CrossAxisAlignment.end,
                                        //         children: [
                                        //           Text(
                                        //               "+" +
                                        //                   widget
                                        //                       .listDepositsHistoryViewModel[
                                        //                           index]
                                        //                       .price
                                        //                       .convertNumberUS(),
                                        //               style: GlobalStyles2
                                        //                   .normalStyle
                                        //                   .copyWith(
                                        //                       color: ColorConstants()
                                        //                           .white1MBKE,
                                        //                       fontWeight:
                                        //                           FontWeight
                                        //                               .w600,
                                        //                       fontSize:
                                        //                           textSize)),
                                        //           SizedBox(
                                        //             height: 10,
                                        //           ),
                                        //           Text(
                                        //             getStatusUtilities(widget
                                        //                 .listDepositsHistoryViewModel[
                                        //                     0]
                                        //                 .status)

                                        //             //thành công
                                        //             ,
                                        //             style: GlobalStyles2
                                        //                 .normalStyle
                                        //                 .copyWith(
                                        //                     color:
                                        //                         ColorConstants()
                                        //                             .green1MBKE,
                                        //                     fontSize: textSize),
                                        //           ),
                                        //         ],
                                        //       ),
                                        //     )
                                        //   ],
                                        // ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                  widget
                                                      .listDepositsHistoryViewModel[
                                                          index]
                                                      .text, // LocaleKeys.advance_sales.tr(),
                                                  maxLines: 5,
                                                  style: GlobalStyles2
                                                      .normalStyle
                                                      .copyWith(
                                                          color:
                                                              ColorConstants()
                                                                  .white1MBKE,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: textSize)),
                                            ),
                                            Expanded(
                                              child: Text(
                                                  "+" +
                                                      widget
                                                          .listDepositsHistoryViewModel[
                                                              index]
                                                          .price
                                                          .convertNumberUS(),
                                                  textAlign: TextAlign.right,
                                                  style: GlobalStyles2
                                                      .normalStyle
                                                      .copyWith(
                                                          color:
                                                              ColorConstants()
                                                                  .white1MBKE,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: textSize)),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                convertDateDateTime(widget
                                                    .listDepositsHistoryViewModel[
                                                        index]
                                                    .date),
                                                style: GlobalStyles2.normalStyle
                                                    .copyWith(
                                                        color:
                                                            Color(0xFF8B8B8D),
                                                        fontSize: textSize),
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                widget
                                                    .listDepositsHistoryViewModel[
                                                        index]
                                                    .status

                                                //thành công
                                                ,
                                                textAlign: TextAlign.right,
                                                style: GlobalStyles2.normalStyle
                                                    .copyWith(
                                                        color: ColorConstants()
                                                            .green1MBKE,
                                                        fontSize: textSize),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 8,
                                        ),
                                        Container(
                                          height: 0.5,
                                          width: double.infinity,
                                          color: ColorConstants().mainColor,
                                        )
                                      ],
                                    ),
                                  );
                                },
                                    childCount: widget
                                        .listDepositsHistoryViewModel.length),
                              );
                              // }
                            }),
                      ]),
              ),
            ]
          ],
        ),
      ),
    );
  }

  _getData(String minValue, String maxValue, DateTime beginDate,
      DateTime endDate, num type) {
    widget.depositsBloc.add(DepositsEventGetHistory(
        accountNo: globals.accountNo,
        sessionId: globals.sessionID,
        customerId: globals.customerId,
        customerName: globals.customerName,
        minValue: minValue,
        maxValue: maxValue,
        beginDate: convertDateTimetoString(beginDate),
        endDate: convertDateTimetoString(endDate),
        isBVSC: false,
        type: type));
  }

  bool conditionDateTime(DateTime frDate, DateTime tDate) {
    var now = DateTime.now();
    var minDate = DateTime(tDate.year, tDate.month - 3, tDate.day);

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
      showErrorAlertBVSC(context, LocaleKeys.ECI380.tr(), null, () {});
      return false;
    } else if (frDate.compareTo(tDate) > 0) {
      showErrorAlertBVSC(context, LocaleKeys.ECI251.tr(), null, () {});
      return false;
    } else {
      return true;
    }
  }

  num _getCountCash() {
    num count = 0;
    for (int i = 0; i < widget.listDepositsHistoryViewModel.length; i++) {
      count = count + widget.listDepositsHistoryViewModel[i].price;
    }
    return count;
  }
}
