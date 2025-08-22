import 'dart:ui';

import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';

import 'background.dart';
import 'puldown_status.dart';

class DialogFilter extends StatefulWidget {
  Function(DateTime frDate, DateTime tDate, String side, bool onReset) onTap;
  DialogFilter(
      {Key? key,
      required this.frDate,
      required this.tDate,
      required this.onTap,
      required this.side
      // required this.rightBloc,
      })
      : super(key: key);
  DateTime frDate;
  DateTime tDate;
  String side;
  // final RightExecutionBloc rightBloc;
  @override
  State<DialogFilter> createState() => _DialogTimeState();
}

class _DialogTimeState extends State<DialogFilter> {
  int selectPulldown = -3;
  int index = 0;
  TextEditingController minController = TextEditingController();
  TextEditingController maxController = TextEditingController();
  int indexEvent = -1;
  int indexStatus = -3;
  bool onReset = false;
  bool isBulkhead = false;
  List<String> listStatusAdvance = [
    LocaleKeys.all.tr(), //""
    LocaleKeys.Buy.tr(), //"B"
    LocaleKeys.Sell.tr(), //S
    LocaleKeys.Sell_pledge.tr(), //3
    LocaleKeys.cancel_buy.tr(), //4
    LocaleKeys.cancel_sale.tr(), //5
    LocaleKeys.edit_buy.tr(), //6
    LocaleKeys.edit_sell.tr() //7
  ];
  String getStatus(int select) {
    switch (select) {
      case 0:
        return "";
      case 1:
        return "B";
      case 2:
        return "S";
      case 3:
        return "3";
      case 4:
        return "4";
      case 5:
        return "5";
      case 6:
        return "6";
      case 7:
        return "7";
      default:
        return "-3";
    }
  }

  int getListStatusPulldow(String side) {
    print("side: " + side.toString());
    switch (side) {
      case "":
        return 0;
      case "B":
        return 1;
      case "S":
        return 2;
      case "3":
        return 3;
      case "4":
        return 4;
      case "5":
        return 5;
      case "6":
        return 6;
      case "7":
        return 7;
      default:
        return -3;
    }
  }

  List<PullDownMenuEntry> listPullDownMenuItem = [];

  getInitIndex(DateTime frDate, DateTime tDate) {
    DateTime now =
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    DateTime _frDate = DateTime(frDate.year, frDate.month, frDate.day);
    DateTime _tDate = DateTime(tDate.year, tDate.month, tDate.day);

    setState(() {
      if (_frDate.compareTo(now) == 0 && _tDate.compareTo(now) == 0) {
        index = 0;
      } else if (_tDate.compareTo(now) == 0 &&
          _frDate.compareTo(DateTime(now.year, now.month, now.day - 7)) == 0) {
        index = 1;
      } else if (_tDate.compareTo(now) == 0 &&
          _frDate.compareTo(DateTime(now.year, now.month, now.day - 30)) == 0) {
        index = 2;
      } else {
        index = -1;
      }
    });
    print("frDate: " + _frDate.toString());
    print("tDate: " + _tDate.toString());
    print("index: " + index.toString());
  }

  resetDate() {
    setState(() {
      onReset = true;
      selectPulldown = -3;
    });
    setState(() {
      widget.frDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
      widget.tDate = DateTime.now();
      index = 2;
    });
  }

  bool conditionDateTime(DateTime frDate, DateTime tDate) {
    var now = DateTime.now();
    var minDate = DateTime(tDate.year, tDate.month - 6, tDate.day);

    if (frDate.compareTo(now) > 0 || tDate.compareTo(now) > 0) {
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

  List<PullDownMenuItem> listCon = [];
  getOrderType() {
    listCon.clear();
    print("selectPulldown: " + selectPulldown.toString());
    for (int i = 0; i < listStatusAdvance.length; i++) {
      listCon.add(
        PullDownMenuItem.selectable(
          title: listStatusAdvance[i],
          selected: selectPulldown == i ? true : false,
          onTap: () async {
            setState(() {
              selectPulldown = i;
            });

            // print("ggg" +
            //     listMarketModel[indexStock].orderType[select].name);
            getOrderType();
          },
        ),
      );
    }
  }

  getPullDownMenuItem() {
    listPullDownMenuItem = [];
    for (int i = 0; i < listStatusAdvance.length; i++) {
      listPullDownMenuItem.add(
        BuildPullDownMenuItem(
          selected: selectPulldown == i ? true : false,
          onTap: () {
            setState(() {
              selectPulldown = i;
              getPullDownMenuItem();
            });
            // widget.selection(selectItem);
          },
          title: listStatusAdvance[i],
        ),
      );
      if (i != listStatusAdvance.length - 1 && isBulkhead == true) {
        listPullDownMenuItem.add(PullDownMenuDivider());
      }
    }
    setState(() {
      listPullDownMenuItem;
    });
  }

  List<String> allocationStatus = [
    LocaleKeys.all.tr().toUpperCase(),
    LocaleKeys.allocationStatu1.tr(),
    LocaleKeys.allocationStatu2.tr(),
  ];
  List<String> eventType = [
    LocaleKeys.all.tr().toUpperCase(),
    LocaleKeys.event13.tr(), //Quyền mua cổ phiếu/trái phiếu
    LocaleKeys.RightInfo_Type_StockBonus.tr(), //Cổ phiếu thưởng
    LocaleKeys.RightInfo_Type_StockDividend.tr(), //Cổ tức bằng cổ phiếu
    LocaleKeys.RightInfo_Type_CashDividend.tr(), //Cổ tức bằng tiền
    LocaleKeys.RightInfo_Type_Transfered.tr(), //Chuyển nhượng
  ];

  @override
  void initState() {
    // TODO: implement initState
    getOrderType();
    selectPulldown = getListStatusPulldow(widget.side);
    getPullDownMenuItem();
    super.initState();
    getInitIndex(widget.frDate, widget.tDate);
  }

  @override
  Widget build(BuildContext context) {
    return BackGroundDialogFilter(
        content: MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: Column(
            children: [
              PullDownStatus(
                // selection: (i) {
                // },
                text: LocaleKeys.Order_type.tr(),
                indexSelect: selectPulldown,
                statusList: listStatusAdvance,
                listPullDownMenuItem: listPullDownMenuItem,
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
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
                                fontSize: 16,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => Dialog(
                                    backgroundColor: Theme.of(context)
                                        .dialogBackgroundColor
                                        .withOpacity(0.5),
                                    insetAnimationDuration:
                                        Duration(microseconds: 500),
                                    insetAnimationCurve: Curves.bounceInOut,
                                    insetPadding: EdgeInsets.only(
                                      top: 49,
                                      left: 20,
                                      right: 20,
                                    ),
                                    child: MediaQuery(
                                      data: MediaQuery.of(context)
                                          .copyWith(textScaleFactor: 1.0),
                                      child: CalendarDatePicker2(
                                        onValueChanged: (value) {
                                          setState(() {
                                            widget.frDate = value[0]!;
                                          });
                                          getInitIndex(value[0]!, widget.tDate);

                                          Navigator.pop(context);
                                        },
                                        config: CalendarDatePicker2Config(
                                            lastMonthIcon: Icon(
                                              Icons.arrow_back_ios,
                                              color: ColorConstants().mainColor,
                                              size: 16,
                                            ),
                                            nextMonthIcon: Icon(
                                              Icons.arrow_forward_ios,
                                              color: ColorConstants().mainColor,
                                              size: 16,
                                            ),
                                            weekdayLabelTextStyle: GlobalStyles
                                                .normalStyle
                                                .copyWith(
                                                    color: Colors.white,
                                                    fontSize: 16),
                                            selectedDayTextStyle: GlobalStyles
                                                .normalStyle
                                                .copyWith(
                                                    color: Colors.white,
                                                    fontSize: 17),
                                            disabledDayTextStyle:
                                                TextStyle(color: Colors.white),
                                            todayTextStyle: GlobalStyles
                                                .normalStyle
                                                .copyWith(
                                                    color: Colors.white,
                                                    fontSize: 17),
                                            yearTextStyle: GlobalStyles
                                                .normalStyle
                                                .copyWith(
                                                    color: Colors.white,
                                                    fontSize: 17),
                                            controlsTextStyle:
                                                GlobalStyles.normalStyle.copyWith(
                                                    color: Colors.white,
                                                    fontSize: 17),
                                            dayTextStyle: GlobalStyles.normalStyle
                                                .copyWith(
                                                    color: Colors.white,
                                                    fontSize: 16)),
                                        initialValue: [widget.frDate],
                                      ),
                                    ),
                                  ),
                                );
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    convertDateDateTime(widget.frDate),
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
                                    size: 16,
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Container(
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
                                fontSize: 16,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => Dialog(
                                    backgroundColor: Theme.of(context)
                                        .dialogBackgroundColor
                                        .withOpacity(0.5),
                                    insetAnimationDuration:
                                        Duration(microseconds: 500),
                                    insetAnimationCurve: Curves.bounceInOut,
                                    insetPadding: EdgeInsets.only(
                                      top: 49,
                                      left: 20,
                                      right: 20,
                                    ),
                                    child: MediaQuery(
                                      data: MediaQuery.of(context)
                                          .copyWith(textScaleFactor: 1.0),
                                      child: CalendarDatePicker2(
                                        onValueChanged: (value) {
                                          setState(() {
                                            widget.tDate = value[0]!;
                                          });
                                          getInitIndex(
                                              widget.frDate, value[0]!);
                                          Navigator.pop(context);
                                        },
                                        config: CalendarDatePicker2Config(
                                            lastMonthIcon: Icon(
                                              Icons.arrow_back_ios,
                                              color: ColorConstants().mainColor,
                                              size: 16,
                                            ),
                                            nextMonthIcon: Icon(
                                              Icons.arrow_forward_ios,
                                              color: ColorConstants().mainColor,
                                              size: 16,
                                            ),
                                            weekdayLabelTextStyle: GlobalStyles
                                                .normalStyle
                                                .copyWith(
                                                    color: Colors.white,
                                                    fontSize: 16),
                                            selectedDayTextStyle: GlobalStyles
                                                .normalStyle
                                                .copyWith(
                                                    color: Colors.white,
                                                    fontSize: 17),
                                            disabledDayTextStyle:
                                                TextStyle(color: Colors.white),
                                            todayTextStyle: GlobalStyles
                                                .normalStyle
                                                .copyWith(
                                                    color: Colors.white,
                                                    fontSize: 17),
                                            yearTextStyle: GlobalStyles
                                                .normalStyle
                                                .copyWith(
                                                    color: Colors.white,
                                                    fontSize: 17),
                                            controlsTextStyle:
                                                GlobalStyles.normalStyle.copyWith(
                                                    color: Colors.white,
                                                    fontSize: 17),
                                            dayTextStyle: GlobalStyles.normalStyle
                                                .copyWith(
                                                    color: Colors.white,
                                                    fontSize: 16)),
                                        initialValue: [widget.tDate],
                                      ),
                                    ),
                                  ),
                                );
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    convertDateDateTime(widget.tDate),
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
                                    size: 16,
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 15,
              ),

              //TextField filter
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //During_the_day
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          if (index == 0) {
                            index = -1;
                            widget.frDate = DateTime(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day - 30);
                            widget.tDate = DateTime(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day);
                          } else {
                            index = 0;
                            widget.frDate = DateTime(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day);
                            widget.tDate = widget.frDate;
                          }
                        });
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        height: 30,
                        decoration: BoxDecoration(
                          color: index == 0
                              ? ColorConstants().mainColor
                              : Theme.of(context).shadowColor,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Text(
                          LocaleKeys.During_the_day.tr(),
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize - 3,
                            color: index == 0
                                ? Theme.of(context).primaryColorDark
                                : ColorConstants().grey15MBKE,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  //7 days
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          if (index == 1) {
                            index = -1;
                            widget.frDate = DateTime(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day - 30);
                            widget.tDate = DateTime(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day);
                          } else {
                            index = 1;
                            widget.frDate = DateTime(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day - 7);
                            widget.tDate = DateTime(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day);
                          }
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: index == 1
                              ? ColorConstants().mainColor
                              : Theme.of(context).shadowColor,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        alignment: Alignment.center,
                        width: double.infinity,
                        height: 30,
                        child: Text(
                          "7 ${LocaleKeys.days.tr()}",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize - 3,
                            color: index == 1
                                ? Theme.of(context).primaryColorDark
                                : ColorConstants().grey15MBKE,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  //30 days
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          if (index == 2) {
                            index = -1;
                            widget.frDate = DateTime(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day - 30);
                            widget.tDate = DateTime(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day);
                          } else {
                            index = 2;
                            widget.frDate = DateTime(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day - 30);
                            widget.tDate = DateTime(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day);
                          }
                        });
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        height: 30,
                        decoration: BoxDecoration(
                          color: index == 2
                              ? ColorConstants().mainColor
                              : Theme.of(context).shadowColor,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Text(
                          "30 ${LocaleKeys.days.tr()}",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize - 3,
                            color: index == 2
                                ? Theme.of(context).primaryColorDark
                                : ColorConstants().grey15MBKE,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        onTapReset: () {
          resetDate();
        },
        onTapConfirm: () {
          var now = DateTime.now();
          if (widget.frDate.compareTo(widget.tDate) > 0) {
            showErrorAlertBVSC(context, LocaleKeys.ECI251.tr(), null, () {});
          } else if (conditionDateTime(widget.frDate, widget.tDate) == true) {
            widget.onTap(widget.frDate, widget.tDate, getStatus(selectPulldown),
                onReset);
            Navigator.pop(context);
          }
        });
  }
}

Future<dynamic> showErrorAlertBVSC(
    BuildContext context, String title, String? retCode, Function()? onClose) {
  return showDialog(
      context: context,
      builder: (context) {
        return ErrorAlert(
          title: title,
          retCode: retCode,
          // onClose: onClose,
        );
      });
}

Future<dynamic> showSuccessAlertBVSC(
    BuildContext context, String title, Function function) {
  return showDialog(
      context: context,
      builder: (context) {
        return SuccessAlert(title: title, function: function);
      });
}
