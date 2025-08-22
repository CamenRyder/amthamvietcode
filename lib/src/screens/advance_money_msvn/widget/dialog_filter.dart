import 'dart:ui';

import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/order_confirmation/widget/background.dart';
import 'package:msvn/src/screens/order_confirmation/widget/puldown_status.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/currency_input_formatter.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';

class DialogFilterAdvanced extends StatefulWidget {
  Function(DateTime frDate, DateTime tDate, String min, String max, num status)
      onTap;
  DialogFilterAdvanced(
      {Key? key,
      required this.frDate,
      required this.tDate,
      required this.onTap,
      required this.min,
      required this.max,
      required this.selectStatus
      // required this.rightBloc,
      })
      : super(key: key);
  DateTime frDate;
  DateTime tDate;
  String min;
  String max;
  num selectStatus;
  // final RightExecutionBloc rightBloc;
  @override
  State<DialogFilterAdvanced> createState() => _DialogTimeState();
}

class _DialogTimeState extends State<DialogFilterAdvanced> {
  int index = 0;
  TextEditingController minController = TextEditingController();
  TextEditingController maxController = TextEditingController();
  int indexEvent = -1;
  int indexStatus = -1;
  int selectPulldown = -3;
  bool isBulkhead = false;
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
//   - ALL: -1
// - FINISHED: 3
// - FINISHED_AT_BANK: 9
// - CANCELLED: 5
// - OTHER -2
  List<String> listStatusAdvance = [
    LocaleKeys.all.tr(), //-1
    LocaleKeys.Status03.tr(), //3&&9
    LocaleKeys.cancelled.tr(), //5
    LocaleKeys.others.tr(), //-2
  ];
  num getStatus() {
    switch (selectPulldown) {
      case 0:
        return -1;
      case 1:
        return 9;
      case 2:
        return 5;
      case 3:
        return -2;
      default:
        return -3;
    }
  }

  int getListStatusPulldow() {
    print("widget.selectStatus: " + widget.selectStatus.toString());
    switch (widget.selectStatus) {
      case -1:
        return 0;
      case 9:
        return 1;
      case 5:
        return 2;
      case -2:
        return 3;
      case -3:
        return -3;
      default:
        return 0;
    }
  }

  List<PullDownMenuEntry> listConPrice = [];
  getOrderType() {
    listConPrice.clear();
    print("selectPulldown: " + selectPulldown.toString());
    for (int i = 0; i < listStatusAdvance.length; i++) {
      listConPrice.add(
        BuildPullDownMenuItem(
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

  resetDate() {
    setState(() {
      widget.frDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
      widget.tDate = DateTime.now();
      index = 2;
      selectPulldown = -3;
      widget.selectStatus = -1;
    });
    getPullDownMenuItem();
  }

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

  List<PullDownMenuEntry> listPullDownMenuItem = [];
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

  @override
  void initState() {
    // TODO: implement initState
    print("widget.min: " + widget.min.toString());
    print("widget.max: " + widget.max.toString());
    super.initState();
    setState(() {
      selectPulldown = getListStatusPulldow();
    });
    getInitIndex(widget.frDate, widget.tDate);
    getOrderType();
    getPullDownMenuItem();
    setState(() {
      minController.text = widget.min;
      maxController.text = widget.max;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: BackGroundDialogFilter(
        content: Column(
          children: [
            PullDownStatus(
              // selection: (i) {

              // },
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
                      height: 39,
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
                                        print("Click");
                                        Navigator.pop(context);

                                        setState(() {
                                          widget.frDate = value[0]!;
                                        });
                                        getInitIndex(value[0]!, widget.tDate);
                                      },
                                      config: CalendarDatePicker2Config(
                                          selectedDayHighlightColor:
                                              ColorConstants().mainColor,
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
                                          weekdayLabelTextStyle:
                                              GlobalStyles.normalStyle.copyWith(
                                                  color: Colors.white,
                                                  fontSize: 16),
                                          selectedDayTextStyle:
                                              GlobalStyles.normalStyle.copyWith(
                                                  color: Colors.white,
                                                  fontSize: 17),
                                          disabledDayTextStyle:
                                              TextStyle(color: Colors.white),
                                          todayTextStyle:
                                              GlobalStyles.normalStyle.copyWith(
                                                  color: Colors.white,
                                                  fontSize: 17),
                                          yearTextStyle:
                                              GlobalStyles.normalStyle.copyWith(
                                                  color: Colors.white,
                                                  fontSize: 17),
                                          controlsTextStyle:
                                              GlobalStyles.normalStyle.copyWith(
                                                  color: Colors.white,
                                                  fontSize: 17),
                                          dayTextStyle: GlobalStyles.normalStyle.copyWith(
                                              color: Colors.white,
                                              fontSize: 16)),
                                      initialValue: [widget.frDate],
                                    ),
                                  ),
                                ),
                              );
                            },
                            // showDatePicker(
                            //   context: context,
                            //   initialDate: widget.frDate,
                            //   firstDate: DateTime(1900),
                            //   lastDate: DateTime(2100),
                            //   builder: (context, child) {
                            //     return customTheme(context, child);
                            //   },
                            // ).then((value) {
                            //   if (value != null) {
                            //     setState(() {
                            //       var update = DateTime(
                            //         value.year,
                            //         value.month,
                            //         value.day,
                            //       );
                            //       widget.frDate = update;
                            //     });
                            //   }
                            // }),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  convertDateDateTime(widget.frDate),
                                  style: GlobalStyles.normalStyle.copyWith(
                                    color: ColorConstants().mainColor,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Icon(
                                  Icons.calendar_month,
                                  color: ColorConstants().mainColor,
                                  size: 16,
                                )
                              ],
                            ),
                          )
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
                      height: 39,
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
                            onTap: () => showDialog(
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
                                      Navigator.pop(context);
                                      // if (conditionDateTime(
                                      //     widget.frDate, value[0]!)) {

                                      setState(() {
                                        widget.tDate = value[0]!;
                                      });
                                      getInitIndex(widget.frDate, value[0]!);
                                      // }
                                    },
                                    config: CalendarDatePicker2Config(
                                        selectedDayHighlightColor:
                                            ColorConstants().mainColor,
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
                                        weekdayLabelTextStyle:
                                            GlobalStyles.normalStyle.copyWith(
                                                color: Colors.white,
                                                fontSize: 16),
                                        selectedDayTextStyle:
                                            GlobalStyles.normalStyle.copyWith(
                                                color: Colors.white,
                                                fontSize: 17),
                                        disabledDayTextStyle:
                                            TextStyle(color: Colors.white),
                                        todayTextStyle: GlobalStyles.normalStyle
                                            .copyWith(
                                                color: Colors.white,
                                                fontSize: 17),
                                        yearTextStyle: GlobalStyles.normalStyle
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
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  convertDateDateTime(widget.tDate),
                                  style: GlobalStyles.normalStyle.copyWith(
                                    color: ColorConstants().mainColor,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(
                                  width: 10,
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

            SizedBox(
              child: Row(
                children: [
                  Expanded(
                      child: Theme(
                    data: Theme.of(context).copyWith(
                        textSelectionTheme: TextSelectionThemeData(
                            selectionColor: Colors.blue)),
                    child: TextFormField(
                      onChanged: (value) {
                        // setState(() {
                        //   _money = value.replaceAll(",", "");
                        // });
                      },
                      onFieldSubmitted: (value) {
                        FocusManager.instance.primaryFocus?.unfocus;
                        // getNewIDepositCalculations();
                      },
                      // maxLength: 15,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.digitsOnly,
                        NumericTextFormatter(
                            // maxValue: 99999999
                            // maxValue: 9999999999
                            )
                      ],
                      controller: minController,
                      textAlign: TextAlign.center,
                      style: GlobalStyles.normalStyle.copyWith(
                        color: Theme.of(context).primaryColorDark,
                        fontWeight: FontWeight.w300,
                        fontSize: 13,
                      ),
                      cursorColor: Theme.of(context).primaryColorDark,
                      keyboardType: TextInputType.number,
                      validator: (value) => value!.isEmpty ? "" : null,
                      decoration: InputDecoration(
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                              width: 0.25,
                              color: Theme.of(context).primaryColorDark),
                        ),
                        counterText: "",
                        hintText: LocaleKeys.Enter_minimum_amount.tr(),
                        hintStyle: GlobalStyles.normalStyle.copyWith(
                          color: ColorConstants().grey1MBKE,
                          fontWeight: FontWeight.w300,
                          fontSize: 13,
                        ),
                        suffixIcon: SvgPicture.asset(
                          "assets/images/svg/dollar_icon.svg",
                          color: ColorConstants().mainColor,
                        ),
                        suffixIconConstraints: BoxConstraints(
                          maxHeight: 15,
                          maxWidth: 15,
                        ),
                      ),
                    ),
                  )),
                  SizedBox(
                    width: 15,
                  ),
                  Expanded(
                      child: Theme(
                    data: Theme.of(context).copyWith(
                        textSelectionTheme:
                            TextSelectionThemeData(selectionColor: Colors.red)),
                    child: TextFormField(
                      onChanged: (value) {
                        // setState(() {
                        //   _money = value.replaceAll(",", "");
                        // });
                      },
                      onFieldSubmitted: (value) {
                        FocusManager.instance.primaryFocus?.unfocus;
                        // getNewIDepositCalculations();
                      },
                      // maxLength: 15,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.digitsOnly,
                        NumericTextFormatter(
                            //     // maxValue: 99999999
                            //     maxValue: 9999999999
                            )
                      ],
                      controller: maxController,
                      textAlign: TextAlign.center,
                      style: GlobalStyles.normalStyle.copyWith(
                        color: Theme.of(context).primaryColorDark,
                        fontWeight: FontWeight.w300,
                        fontSize: 13,
                      ),
                      cursorColor: Theme.of(context).primaryColorDark,
                      keyboardType: TextInputType.number,
                      validator: (value) => value!.isEmpty ? "" : null,
                      decoration: InputDecoration(
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                              width: 0.25,
                              color: Theme.of(context).primaryColorDark),
                        ),
                        counterText: "",
                        hintText: LocaleKeys.Enter_maximum_amount.tr(),
                        hintStyle: GlobalStyles.normalStyle.copyWith(
                          color: ColorConstants().grey1MBKE,
                          fontWeight: FontWeight.w300,
                          fontSize: 13,
                        ),
                        suffixIcon: SvgPicture.asset(
                          "assets/images/svg/dollar_icon.svg",
                          color: ColorConstants().mainColor,
                        ),
                        suffixIconConstraints: BoxConstraints(
                          maxHeight: 15,
                          maxWidth: 15,
                        ),
                      ),
                    ),
                  )

                      //  TextFormField(
                      //   // controller: controller,
                      //   controller: maxController,
                      //   onChanged: (value) {},
                      //   style: GlobalStyles.normalStyle.copyWith(
                      //     color: Theme.of(context).primaryColorDark,
                      //   ),
                      //   cursorColor: Theme.of(context).primaryColorDark,
                      //   decoration: InputDecoration(
                      //     labelStyle: GlobalStyles.normalStyle.copyWith(
                      //       fontSize: 13,
                      //       color: Colors.black,
                      //     ),
                      //     hintText: LocaleKeys.max_volume.tr(),
                      //     hintStyle: GlobalStyles.normalStyle.copyWith(
                      //       color: ColorConstants().grey1IDP,
                      //       fontSize: 13,
                      //     ),
                      //     border: InputBorder.none,
                      //     focusedBorder: UnderlineInputBorder(
                      //       borderSide: BorderSide(
                      //         color: Colors.white,
                      //         width: 0.5,
                      //       ),
                      //       borderRadius: const BorderRadius.only(
                      //         topLeft: Radius.circular(4.0),
                      //         topRight: Radius.circular(4.0),
                      //       ),
                      //     ),
                      //     errorBorder: UnderlineInputBorder(
                      //       borderSide: BorderSide(
                      //         color: Colors.red,
                      //         width: 0.5,
                      //       ),
                      //       borderRadius: const BorderRadius.only(
                      //         topLeft: Radius.circular(4.0),
                      //         topRight: Radius.circular(4.0),
                      //       ),
                      //     ),
                      //     enabledBorder: UnderlineInputBorder(
                      //       borderSide: BorderSide(
                      //         color: Colors.white,
                      //         width: 0.5,
                      //       ),
                      //       borderRadius: const BorderRadius.only(
                      //         topLeft: Radius.circular(4.0),
                      //         topRight: Radius.circular(4.0),
                      //       ),
                      //     ),
                      //     suffixIcon:
                      //         SvgPicture.asset("assets/images/svg/dollar_icon.svg"),
                      //     suffixIconConstraints: BoxConstraints(
                      //       maxHeight: 15,
                      //       maxWidth: 15,
                      //     ),
                      //   ),
                      // ),

                      ),
                ],
              ),
            )
          ],
        ),
        onTapConfirm: () {
          var now = DateTime.now();
          String max = maxController.text.replaceAll(",", "");
          String min = minController.text.replaceAll(",", "");
          if (max == "" || min == "") {
            if (conditionDateTime(widget.frDate, widget.tDate) == true) {
              widget.onTap(widget.frDate, widget.tDate, min, max, getStatus());
              Navigator.pop(context);
            }
          } else if (num.parse(max) < num.parse(min)) {
            showErrorAlertBVSC(context, LocaleKeys.ECI817.tr(), null, () {});
          } else {
            if (conditionDateTime(widget.frDate, widget.tDate) == true) {
              widget.onTap(widget.frDate, widget.tDate, min, max, getStatus());
              Navigator.pop(context);
            }
          }
        },
        onTapReset: () {
          resetDate();
          minController.text = "";
          maxController.text = "";
        },
      ),
    );
  }
}

Future<dynamic> showErrorAlert(
    BuildContext context, String title, String? retCode) {
  return showDialog(
      context: context,
      builder: (context) {
        return ErrorAlert(title: title, retCode: retCode);
      });
}
