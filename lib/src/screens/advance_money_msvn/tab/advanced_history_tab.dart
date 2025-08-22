import 'dart:async';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/advance_money_msvn/advance_detail_screen.dart';
import 'package:msvn/src/screens/advance_money_msvn/model/advance_history_model.dart';
import 'package:msvn/src/screens/advance_money_msvn/widget/dialog_filter.dart';
import 'package:msvn/src/screens/statement_msvn/widget/dialog_calendart.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared/modules/advance_money/models/advance_history_response.dart';
import 'package:shared/globals.dart' as globals;

class AdvancedHistoryTab extends StatefulWidget {
  DateTime fromDate;
  DateTime toDate;
  String min;
  String max;
  AdvanceHistoryResponse? advanceHistoryResponse;
  AdvanceMoneyBloc advanceMoneyBloc;
  List<AdvanceHistoryModel> listAdvanceHistory;
  Function()? onTap;
  String accountNo;
  num selectStatus;
  AdvancedHistoryTab(
      {super.key,
      required this.fromDate,
      required this.toDate,
      required this.advanceHistoryResponse,
      required this.advanceMoneyBloc,
      required this.listAdvanceHistory,
      required this.min,
      required this.max,
      required this.accountNo,
      required this.onTap,
      required this.selectStatus});

  @override
  State<AdvancedHistoryTab> createState() => _AdvancedHistoryTabState();
}

class _AdvancedHistoryTabState extends State<AdvancedHistoryTab> {
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  void _onRefresh() async {
    widget.advanceMoneyBloc.add(AdvanceMoneyGetHistory(
      accountNo: widget.accountNo,
      pageIndex: '1',
      fromDate: convertDateTimetoString(widget.fromDate),
      toDate: convertDateTimetoString(widget.toDate),
      isBVSC: false,
      status: widget.selectStatus,
      min: widget.min.replaceAll(",", ""),
      max: widget.max.replaceAll(",", ""),
    ));
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      if (widget.advanceMoneyBloc.state is AdvanceMoneyInitial) {
      } else {
        timer.cancel();
        _refreshController.refreshCompleted();
      }
    });
  }

  double datetimeToInt(DateTime a) {
    String month = a.month.toString();
    String day = a.day.toString();
    if (a.month.toString().length == 1) {
      setState(() {
        month = "0" + a.month.toString();
      });
    } else {
      setState(() {
        month = a.month.toString();
      });
    }
    if (a.day.toString().length == 1) {
      setState(() {
        day = "0" + a.day.toString();
      });
    } else {
      setState(() {
        day = a.day.toString();
      });
    }

    String date = a.year.toString() + month.toString() + day.toString();
    print("datetimeToInt: " + date);
    return double.parse(date);
  }
  // List<AdvanceHistoryModel> list = [
  //   AdvanceHistoryModel(
  //       id: 1,
  //       text: "Ứng trước tiền bán",
  //       price: 2500000,
  //       date: convertDateTimetoString(DateTime.now()))
  // ];

  num totalMoneyAdvanced() {
    num total = 0;
    for (int i = 0; i < widget.listAdvanceHistory.length; i++) {
      total = total + widget.listAdvanceHistory[i].price;
    }
    return total;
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

  DateTime viewFromDate = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
  DateTime viewToDate = DateTime.now();
  @override
  Widget build(BuildContext context) {
    // widget.listAdvanceHistory
    //     .sort((a, b) => a.advanceDate.compareTo(b.advanceDate));
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: SmartRefresher(
        enablePullDown: true,
        enablePullUp: false,
        controller: _refreshController,
        onRefresh: _onRefresh,
        child: Column(
          children: [
            BlocBuilder<AdvanceMoneyBloc, AdvanceMoneyState>(
                bloc: widget.advanceMoneyBloc,
                builder: (BuildContext context, AdvanceMoneyState state) {
                  return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                                            widget.fromDate = value;
                                          });
                                        }, () {
                                          if (conditionDateTime(widget.fromDate,
                                                  widget.toDate) ==
                                              true) {
                                            setState(() {
                                              viewFromDate = widget.fromDate;
                                            });
                                            widget.advanceMoneyBloc.add(
                                                AdvanceMoneyGetHistory(
                                                    accountNo:
                                                        widget.accountNo,
                                                    pageIndex: '1',
                                                    fromDate:
                                                        convertDateTimetoString(
                                                            widget.fromDate),
                                                    toDate:
                                                        convertDateTimetoString(
                                                            widget.toDate),
                                                    isBVSC: false,
                                                    status: widget.selectStatus,
                                                    min: widget.min
                                                        .replaceAll(",", ""),
                                                    max: widget.max));
                                          } else {
                                            setState(() {
                                              widget.fromDate = viewFromDate;
                                            });
                                          }
                                        }, widget.fromDate);
                                      },
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            state is AdvanceMoneyLoading
                                                ? convertDateDateTime(
                                                    viewFromDate)
                                                : convertDateDateTime(
                                                    widget.fromDate),
                                            style: GlobalStyles.normalStyle
                                                .copyWith(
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
                                          if (conditionDateTime(widget.fromDate,
                                                  widget.toDate) ==
                                              true) {
                                            setState(() {
                                              viewToDate = widget.toDate;
                                            });

                                            widget.advanceMoneyBloc
                                                .add(AdvanceMoneyGetHistory(
                                              accountNo: widget.accountNo,
                                              pageIndex: '1',
                                              fromDate: convertDateTimetoString(
                                                  widget.fromDate),
                                              toDate: convertDateTimetoString(
                                                  widget.toDate),
                                              isBVSC: false,
                                              status: widget.selectStatus,
                                              min: widget.min
                                                  .replaceAll(",", ""),
                                              max: widget.max
                                                  .replaceAll(",", ""),
                                            ));
                                          } else {
                                            setState(() {
                                              widget.toDate = viewToDate;
                                            });
                                          }
                                        }, widget.toDate);
                                      },
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            state is AdvanceMoneyLoading
                                                ? convertDateDateTime(
                                                        viewToDate)
                                                    .toString()
                                                : convertDateDateTime(
                                                        widget.toDate)
                                                    .toString(),
                                            style: GlobalStyles.normalStyle
                                                .copyWith(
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
                                      builder: (context) =>
                                          DialogFilterAdvanced(
                                            frDate: widget.fromDate,
                                            tDate: widget.toDate,
                                            min: widget.min,
                                            max: widget.max,
                                            selectStatus: widget.selectStatus,
                                            onTap: (frDate, tDate, _min, _max,
                                                status) {
                                              setState(() {
                                                widget.fromDate = frDate;
                                                viewFromDate = frDate;
                                                widget.toDate = tDate;
                                                viewToDate = tDate;
                                              });
                                              widget.advanceMoneyBloc.add(
                                                  AdvanceMoneyGetHistory(
                                                      accountNo:
                                                          widget.accountNo,
                                                      pageIndex: '1',
                                                      fromDate:
                                                          convertDateTimetoString(
                                                              frDate),
                                                      toDate:
                                                          convertDateTimetoString(
                                                              tDate),
                                                      isBVSC: false,
                                                      min: _min,
                                                      max: _max,
                                                      status: status));
                                              // widget.onSelectDate(widget.fromDate, widget.toDate);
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          "assets/images/svg/filter_icon.svg",
                                          color: ColorConstants().mainColor,
                                        ),
                                        Text(
                                          LocaleKeys.Filter.tr(),
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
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
                                color: ColorConstants().mainColor,
                                fontSize: textSize)),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          totalMoneyAdvanced().convertNumberUS(),
                          style: GlobalStyles2.normalStyle.copyWith(
                              fontWeight: FontWeight.w600,
                              color: ColorConstants().white1MBKE,
                              fontSize: 25),
                        ),
                        SizedBox(
                          height: 25,
                        ),
                      ]);
                }),
            Expanded(
              child: widget.listAdvanceHistory.length == 0
                  ? Text(
                      LocaleKeys.No_data_to_display.tr(),
                      style: GlobalStyles2.boldStyle.copyWith(fontSize: 15),
                    )
                  : CustomScrollView(slivers: [
                      BlocBuilder<AdvanceMoneyBloc, AdvanceMoneyState>(
                          bloc: widget.advanceMoneyBloc,
                          builder:
                              (BuildContext context, AdvanceMoneyState state) {
                            if (state is AdvanceMoneyLoading) {
                              return SliverList(
                                delegate: SliverChildListDelegate(
                                  [
                                    Container(
                                      height: GetSize().getHeight(context) / 2,
                                      padding: EdgeInsets.only(bottom: 16),
                                      alignment: Alignment.center,
                                      child: LoadIcon(),
                                    ),
                                  ],
                                ),
                              );
                            } else {
                              return SliverList(
                                delegate: SliverChildBuilderDelegate(
                                    (context, index) {
                                  DateTime date = convertStringtoDateTime(widget
                                      .listAdvanceHistory[index].advanceDate)!;
                                  return InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              AdvanceDetailScreen(
                                            advanceHistoryModel: (widget
                                                .listAdvanceHistory[index]),
                                            onTap: () {
                                              widget.onTap!();
                                            },
                                            isIpad: globals.isIpad,
                                          ),
                                        ),
                                      );
                                    },
                                    child: Container(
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
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                      LocaleKeys
                                                          .advance_sales
                                                          .tr(),
                                                      style: GlobalStyles2
                                                          .normalStyle
                                                          .copyWith(
                                                              color: ColorConstants()
                                                                  .white1MBKE,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontSize:
                                                                  textSize)),
                                                  SizedBox(
                                                    height: 5,
                                                  ),
                                                  Text(
                                                    convertDateDateTime(date),
                                                    style: GlobalStyles2
                                                        .normalStyle
                                                        .copyWith(
                                                            color: Color(
                                                                0xFF8B8B8D),
                                                            fontSize: textSize),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                      "+" +
                                                          widget
                                                              .listAdvanceHistory[
                                                                  index]
                                                              .price
                                                              .convertNumberUS(),
                                                      style: GlobalStyles2
                                                          .normalStyle
                                                          .copyWith(
                                                              color: ColorConstants()
                                                                  .white1MBKE,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontSize:
                                                                  textSize)),
                                                  SizedBox(
                                                    height: 10,
                                                  ),
                                                  Text(
                                                    getStatusUtilities(widget
                                                        .listAdvanceHistory[
                                                            index]
                                                        .status)

                                                    //thành công
                                                    ,
                                                    style: GlobalStyles2
                                                        .normalStyle
                                                        .copyWith(
                                                            color:
                                                                ColorConstants()
                                                                    .green1MBKE,
                                                            fontSize: textSize),
                                                  ),
                                                ],
                                              )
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
                                    ),
                                  );
                                },
                                    childCount:
                                        widget.listAdvanceHistory.length),
                              );
                            }
                          }),
                    ]),
            ),
          ],
        ),
      ),
    );
  }
}
