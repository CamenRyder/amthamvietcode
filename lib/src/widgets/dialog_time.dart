import 'dart:ui';

import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/time_constants.dart';
import 'package:msvn/src/screens/order_confirmation/widget/background.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:shared/globals.dart';

class DialogFilter extends StatefulWidget {
  Function(DateTime frDate, DateTime tDate, bool onReset) onTap;
  DialogFilter(
      {Key? key, required this.frDate, required this.tDate, required this.onTap
      // required this.rightBloc,
      })
      : super(key: key);
  DateTime frDate;
  DateTime tDate;
  // final RightExecutionBloc rightBloc;
  @override
  State<DialogFilter> createState() => _DialogTimeState();
}

class _DialogTimeState extends State<DialogFilter> {
  int index = 0;
  TextEditingController minController = TextEditingController();
  TextEditingController maxController = TextEditingController();
  int indexEvent = -1;
  int indexStatus = -1;
  bool onReset = false;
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

                            // GestureDetector(
                            //   onTap: () {
                            //     showDialog(
                            //       context: context,
                            //       builder: (context) => Dialog(
                            //         backgroundColor: Theme.of(context)
                            //             .dialogBackgroundColor
                            //             .withOpacity(0.5),
                            //         insetAnimationDuration:
                            //             Duration(microseconds: 500),
                            //         insetAnimationCurve: Curves.bounceInOut,
                            //         insetPadding: EdgeInsets.only(
                            //           top: 49,
                            //           left: 20,
                            //           right: 20,
                            //         ),
                            //         child: CalendarDatePicker2(
                            //           onValueChanged: (value) {
                            //             setState(() {
                            //               widget.frDate = value[0]!;
                            //             });
                            //             getInitIndex(value[0]!, widget.tDate);

                            //             Navigator.pop(context);
                            //           },
                            //           config: CalendarDatePicker2Config(
                            //               lastMonthIcon: Icon(
                            //                 Icons.arrow_back_ios,
                            //                 color: ColorConstants().mainColor,
                            //                 size: 16,
                            //               ),
                            //               nextMonthIcon: Icon(
                            //                 Icons.arrow_forward_ios,
                            //                 color: ColorConstants().mainColor,
                            //                 size: 16,
                            //               ),
                            //               weekdayLabelTextStyle:
                            //                   GlobalStyles.normalStyle.copyWith(
                            //                       color: Colors.white,
                            //                       fontSize: 16),
                            //               selectedDayTextStyle:
                            //                   GlobalStyles.normalStyle.copyWith(
                            //                       color: Colors.white,
                            //                       fontSize: 17),
                            //               disabledDayTextStyle:
                            //                   TextStyle(color: Colors.white),
                            //               todayTextStyle: GlobalStyles.normalStyle
                            //                   .copyWith(
                            //                       color: Colors.white,
                            //                       fontSize: 17),
                            //               yearTextStyle: GlobalStyles.normalStyle
                            //                   .copyWith(
                            //                       color: Colors.white,
                            //                       fontSize: 17),
                            //               controlsTextStyle:
                            //                   GlobalStyles.normalStyle.copyWith(
                            //                       color: Colors.white,
                            //                       fontSize: 17),
                            //               dayTextStyle: GlobalStyles.normalStyle
                            //                   .copyWith(
                            //                       color: Colors.white,
                            //                       fontSize: 16)),
                            //           initialValue: [widget.frDate],
                            //         ),
                            //       ),
                            //     );
                            //   },
                            //   // showDatePicker(
                            //   //   context: context,
                            //   //   initialDate: widget.frDate,
                            //   //   firstDate: DateTime(1900),
                            //   //   lastDate: DateTime(2100),
                            //   //   builder: (context, child) {
                            //   //     return customTheme(context, child);
                            //   //   },
                            //   // ).then((value) {
                            //   //   if (value != null) {
                            //   //     setState(() {
                            //   //       var update = DateTime(
                            //   //         value.year,
                            //   //         value.month,
                            //   //         value.day,
                            //   //       );
                            //   //       widget.frDate = update;
                            //   //     });
                            //   //   }
                            //   // }),
                            //   child: Row(
                            //     mainAxisAlignment: MainAxisAlignment.start,
                            //     children: [
                            //       Text(
                            //         convertDateDateTime(widget.frDate),
                            //         style: GlobalStyles.normalStyle.copyWith(
                            //           color: ColorConstants().mainColor,
                            //           fontSize: 16,
                            //         ),
                            //       ),
                            //       const SizedBox(
                            //         width: 10,
                            //       ),
                            //       Icon(
                            //         Icons.calendar_month,
                            //         color: ColorConstants().mainColor,
                            //         size: 16,
                            //       )
                            //     ],
                            //   ),
                            // )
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

                            // GestureDetector(
                            // onTap: () => showDialog(
                            //   context: context,
                            //   builder: (context) => Dialog(
                            //     backgroundColor: Theme.of(context)
                            //         .dialogBackgroundColor
                            //         .withOpacity(0.5),
                            //     insetAnimationDuration:
                            //         Duration(microseconds: 500),
                            //     insetAnimationCurve: Curves.bounceInOut,
                            //     insetPadding: EdgeInsets.only(
                            //       top: 49,
                            //       left: 20,
                            //       right: 20,
                            //     ),
                            //     child: CalendarDatePicker2(
                            //       onValueChanged: (value) {
                            //         setState(() {
                            //           widget.tDate = value[0]!;
                            //         });
                            //         getInitIndex(widget.frDate, value[0]!);
                            //         Navigator.pop(context);
                            //       },
                            //       config: CalendarDatePicker2Config(
                            //           lastMonthIcon: Icon(
                            //             Icons.arrow_back_ios,
                            //             color: ColorConstants().mainColor,
                            //             size: 16,
                            //           ),
                            //           nextMonthIcon: Icon(
                            //             Icons.arrow_forward_ios,
                            //             color: ColorConstants().mainColor,
                            //             size: 16,
                            //           ),
                            //           weekdayLabelTextStyle:
                            //               GlobalStyles.normalStyle.copyWith(
                            //                   color: Colors.white,
                            //                   fontSize: 16),
                            //           selectedDayTextStyle:
                            //               GlobalStyles.normalStyle.copyWith(
                            //                   color: Colors.white,
                            //                   fontSize: 17),
                            //           disabledDayTextStyle:
                            //               TextStyle(color: Colors.white),
                            //           todayTextStyle: GlobalStyles.normalStyle
                            //               .copyWith(
                            //                   color: Colors.white,
                            //                   fontSize: 17),
                            //           yearTextStyle: GlobalStyles.normalStyle
                            //               .copyWith(
                            //                   color: Colors.white,
                            //                   fontSize: 17),
                            //           controlsTextStyle:
                            //               GlobalStyles.normalStyle.copyWith(
                            //                   color: Colors.white,
                            //                   fontSize: 17),
                            //           dayTextStyle: GlobalStyles.normalStyle
                            //               .copyWith(
                            //                   color: Colors.white,
                            //                   fontSize: 16)),
                            //       initialValue: [widget.tDate],
                            //     ),
                            //   ),
                            // ),
                            //   child: Row(
                            //     mainAxisAlignment: MainAxisAlignment.start,
                            //     children: [
                            //       Text(
                            // convertDateDateTime(widget.tDate),
                            //         style: GlobalStyles.normalStyle.copyWith(
                            //           color: ColorConstants().mainColor,
                            //           fontSize: 16,
                            //         ),
                            //       ),
                            //       const SizedBox(
                            //         width: 10,
                            //       ),
                            //       Icon(
                            //         Icons.calendar_month,
                            //         color: ColorConstants().mainColor,
                            //         size: 16,
                            //       )
                            //     ],
                            //   ),
                            // ),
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
              //Đợi API
              // SizedBox(
              //   child: Row(
              //     children: [
              //       Expanded(
              //         child: TextFormField(
              //           // controller: controller,
              //           onChanged: (value) {},
              //           style: GlobalStyles.normalStyle.copyWith(
              //             color: Theme.of(context).primaryColorDark,
              //           ),
              //           cursorColor: Theme.of(context).primaryColorDark,
              //           decoration: InputDecoration(
              //             labelStyle: GlobalStyles.normalStyle.copyWith(
              //               fontSize: 13,
              //               color: Colors.black,
              //             ),
              //             hintText: LocaleKeys.max_volume.tr(),
              //             hintStyle: GlobalStyles.normalStyle.copyWith(
              //               color: ColorConstants().grey1IDP,
              //               fontSize: 13,
              //             ),
              //             border: InputBorder.none,
              //             focusedBorder: UnderlineInputBorder(
              //               borderSide: BorderSide(
              //                 color: Colors.white,
              //                 width: 0.5,
              //               ),
              //               borderRadius: const BorderRadius.only(
              //                 topLeft: Radius.circular(4.0),
              //                 topRight: Radius.circular(4.0),
              //               ),
              //             ),
              //             errorBorder: UnderlineInputBorder(
              //               borderSide: BorderSide(
              //                 color: Colors.red,
              //                 width: 0.5,
              //               ),
              //               borderRadius: const BorderRadius.only(
              //                 topLeft: Radius.circular(4.0),
              //                 topRight: Radius.circular(4.0),
              //               ),
              //             ),
              //             enabledBorder: UnderlineInputBorder(
              //               borderSide: BorderSide(
              //                 color: Colors.white,
              //                 width: 0.5,
              //               ),
              //               borderRadius: const BorderRadius.only(
              //                 topLeft: Radius.circular(4.0),
              //                 topRight: Radius.circular(4.0),
              //               ),
              //             ),
              //             suffixIcon: SvgPicture.asset(
              //                 "assets/images/svg/dollar_icon.svg"),
              //             suffixIconConstraints: BoxConstraints(
              //               maxHeight: 15,
              //               maxWidth: 15,
              //             ),
              //           ),
              //         ),
              //       ),
              //       SizedBox(
              //         width: 15,
              //       ),
              //       Expanded(
              //         child: TextFormField(
              //           // controller: controller,
              //           onChanged: (value) {},
              //           style: GlobalStyles.normalStyle.copyWith(
              //             color: Theme.of(context).primaryColorDark,
              //           ),
              //           cursorColor: Theme.of(context).primaryColorDark,
              //           decoration: InputDecoration(
              //             labelStyle: GlobalStyles.normalStyle.copyWith(
              //               fontSize: 13,
              //               color: Colors.black,
              //             ),
              //             hintText: LocaleKeys.max_volume.tr(),
              //             hintStyle: GlobalStyles.normalStyle.copyWith(
              //               color: ColorConstants().grey1IDP,
              //               fontSize: 13,
              //             ),
              //             border: InputBorder.none,
              //             focusedBorder: UnderlineInputBorder(
              //               borderSide: BorderSide(
              //                 color: Colors.white,
              //                 width: 0.5,
              //               ),
              //               borderRadius: const BorderRadius.only(
              //                 topLeft: Radius.circular(4.0),
              //                 topRight: Radius.circular(4.0),
              //               ),
              //             ),
              //             errorBorder: UnderlineInputBorder(
              //               borderSide: BorderSide(
              //                 color: Colors.red,
              //                 width: 0.5,
              //               ),
              //               borderRadius: const BorderRadius.only(
              //                 topLeft: Radius.circular(4.0),
              //                 topRight: Radius.circular(4.0),
              //               ),
              //             ),
              //             enabledBorder: UnderlineInputBorder(
              //               borderSide: BorderSide(
              //                 color: Colors.white,
              //                 width: 0.5,
              //               ),
              //               borderRadius: const BorderRadius.only(
              //                 topLeft: Radius.circular(4.0),
              //                 topRight: Radius.circular(4.0),
              //               ),
              //             ),
              //             suffixIcon: SvgPicture.asset(
              //                 "assets/images/svg/dollar_icon.svg"),
              //             suffixIconConstraints: BoxConstraints(
              //               maxHeight: 15,
              //               maxWidth: 15,
              //             ),
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // )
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
            widget.onTap(widget.frDate, widget.tDate, onReset);
            Navigator.pop(context);
          }
        });
  }
}

Future<dynamic> showErrorAlertBVSC(
    BuildContext context, String title, String? retCode, Function()? onClose) {
  return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return ErrorAlert(
          title: title,
          retCode: retCode,
          onClose: onClose,
          colorButton: ColorConstants().mainColor,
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
