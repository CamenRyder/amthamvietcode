import 'dart:ui';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/screens/advance_money_msvn/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';

class BuildFilterTradingHistory extends StatefulWidget {
  BuildFilterTradingHistory({
    Key? key,
  }) : super(key: key);

  @override
  State<BuildFilterTradingHistory> createState() =>
      _BuildFilterTradingHistoryState();
}

class _BuildFilterTradingHistoryState extends State<BuildFilterTradingHistory> {
  int indexDate = -2;
  late DateTime fromD;
  late DateTime toD;
  int typeTrading = -2;
  String type = "";

  checkIndexDate() {
    setState(() {
      DateTime now = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day);
      DateTime range_7 = DateTime(now.year, now.month, now.day - 7);
      DateTime range_30 = DateTime(now.year, now.month, now.day - 30);
      if (toD.compareTo(now) == 0) {
        if (fromD.compareTo(now) == 0) {
          indexDate = 0;
        } else if (fromD.compareTo(range_7) == 0) {
          indexDate = 1;
        } else if (fromD.compareTo(range_30) == 0) {
          indexDate = 2;
        } else {
          indexDate = -1;
        }
      } else {
        indexDate = -1;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    typeTrading = indexTradingType;
    type = tradingType;
    fromD = DateTime(fromDateTradingHistory.year, fromDateTradingHistory.month,
        fromDateTradingHistory.day);
    toD = DateTime(toDateTradingHistory.year, toDateTradingHistory.month,
        toDateTradingHistory.day);

    checkIndexDate();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Stack(
        children: [
          ClipRRect(
            child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                )),
          ),
          Dialog(
            insetPadding: EdgeInsets.only(
              left: 18,
              right: 18,
              // bottom: 188,
            ),
            backgroundColor:
                Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
            child: GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                  child: Container(
                    padding: EdgeInsets.all(20),
                    constraints: BoxConstraints(
                      minWidth: 400,
                      maxWidth: 1500,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              //Reset button
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    resetFilter();
                                  });
                                },
                                child: Text(
                                  LocaleKeys.Reset.tr(),
                                  style: GlobalStyles2.boldStyle.copyWith(
                                    fontSize: titleSize,
                                    color: ColorConstants().mainColor,
                                  ),
                                ),
                              ),
                              //Child
                              Column(
                                children: [
                                  //select type
                                  Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: selectType(),
                                  ),
                                ],
                              ),
                              //Select date
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 10, bottom: 20),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    //Begin date
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 4),
                                        decoration: BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(
                                              width: 0.25,
                                              color:
                                                  ColorConstants().grey16MBKE,
                                            ),
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              LocaleKeys.From_date.tr(),
                                              style: GlobalStyles2.normalStyle
                                                  .copyWith(
                                                      color: ColorConstants()
                                                          .grey15MBKE,
                                                      fontSize: textSize,
                                                      fontWeight:
                                                          FontWeight.w300),
                                            ),
                                            GestureDetector(
                                              onTap: () =>
                                                  _selectFromDate(context),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    DateFormat('dd/MM/yyyy')
                                                        .format(fromD),
                                                    style: GlobalStyles
                                                        .normalStyle
                                                        .copyWith(
                                                      color: ColorConstants()
                                                          .mainColor,
                                                      fontSize: textSize,
                                                    ),
                                                  ),
                                                  Icon(
                                                    Icons.calendar_month,
                                                    color: ColorConstants()
                                                        .mainColor,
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
                                      width: 15,
                                    ),
                                    //End date
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 4),
                                        decoration: BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(
                                              width: 0.25,
                                              color:
                                                  ColorConstants().grey16MBKE,
                                            ),
                                          ),
                                        ),
                                        // height: 39,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              LocaleKeys.To_date.tr(),
                                              style: GlobalStyles2.normalStyle
                                                  .copyWith(
                                                      color: ColorConstants()
                                                          .grey15MBKE,
                                                      fontSize: textSize,
                                                      fontWeight:
                                                          FontWeight.w300),
                                            ),
                                            GestureDetector(
                                              onTap: () =>
                                                  _selectToDate(context),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    DateFormat('dd/MM/yyyy')
                                                        .format(toD)
                                                        .toString(),
                                                    style: GlobalStyles
                                                        .normalStyle
                                                        .copyWith(
                                                      color: ColorConstants()
                                                          .mainColor,
                                                      fontSize: textSize,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 5,
                                                  ),
                                                  Icon(
                                                    Icons.calendar_month,
                                                    color: ColorConstants()
                                                        .mainColor,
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
                              //Option date
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  //During_the_day
                                  Expanded(
                                    flex: 1,
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          if (indexDate == 0) {
                                            indexDate = -1;
                                            fromD = DateTime(
                                                DateTime.now().year,
                                                DateTime.now().month,
                                                DateTime.now().day - 30);
                                            toD = DateTime(
                                                DateTime.now().year,
                                                DateTime.now().month,
                                                DateTime.now().day);
                                          } else {
                                            indexDate = 0;
                                            fromD = DateTime(
                                                DateTime.now().year,
                                                DateTime.now().month,
                                                DateTime.now().day);
                                            toD = fromD;
                                          }
                                        });
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        width: double.infinity,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: indexDate == 0
                                              ? ColorConstants().mainColor
                                              : Theme.of(context).shadowColor,
                                          borderRadius:
                                              BorderRadius.circular(3),
                                        ),
                                        child: Text(
                                          LocaleKeys.During_the_day.tr(),
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
                                            fontSize: textSize - 3,
                                            color: indexDate == 0
                                                ? Theme.of(context)
                                                    .primaryColorDark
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
                                          if (indexDate == 1) {
                                            indexDate = -1;
                                            fromD = DateTime(
                                                DateTime.now().year,
                                                DateTime.now().month,
                                                DateTime.now().day - 30);
                                            toD = DateTime(
                                                DateTime.now().year,
                                                DateTime.now().month,
                                                DateTime.now().day);
                                          } else {
                                            indexDate = 1;
                                            fromD = DateTime(
                                                DateTime.now().year,
                                                DateTime.now().month,
                                                DateTime.now().day - 7);
                                            toD = DateTime(
                                                DateTime.now().year,
                                                DateTime.now().month,
                                                DateTime.now().day);
                                          }
                                        });
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: indexDate == 1
                                              ? ColorConstants().mainColor
                                              : Theme.of(context).shadowColor,
                                          borderRadius:
                                              BorderRadius.circular(3),
                                        ),
                                        alignment: Alignment.center,
                                        width: double.infinity,
                                        height: 30,
                                        child: Text(
                                          "7 ${LocaleKeys.days.tr()}",
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
                                            fontSize: textSize - 3,
                                            color: indexDate == 1
                                                ? Theme.of(context)
                                                    .primaryColorDark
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
                                          if (indexDate == 2) {
                                            indexDate = -1;
                                            fromD = DateTime(
                                                DateTime.now().year,
                                                DateTime.now().month,
                                                DateTime.now().day - 30);
                                            toD = DateTime(
                                                DateTime.now().year,
                                                DateTime.now().month,
                                                DateTime.now().day);
                                          } else {
                                            indexDate = 2;
                                            fromD = DateTime(
                                                DateTime.now().year,
                                                DateTime.now().month,
                                                DateTime.now().day - 30);
                                            toD = DateTime(
                                                DateTime.now().year,
                                                DateTime.now().month,
                                                DateTime.now().day);
                                          }
                                        });
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        width: double.infinity,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: indexDate == 2
                                              ? ColorConstants().mainColor
                                              : Theme.of(context).shadowColor,
                                          borderRadius:
                                              BorderRadius.circular(3),
                                        ),
                                        child: Text(
                                          "30 ${LocaleKeys.days.tr()}",
                                          style: GlobalStyles2.normalStyle
                                              .copyWith(
                                            fontSize: textSize - 3,
                                            color: indexDate == 2
                                                ? Theme.of(context)
                                                    .primaryColorDark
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
                          //Row button submit
                          Padding(
                            padding: const EdgeInsets.only(top: 40, bottom: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      // saveSelection();
                                      Navigator.pop(context, [-1]);
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 50,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: Theme.of(context).shadowColor,
                                      ),
                                      child: Text(
                                        LocaleKeys.Cancel.tr(),
                                        style: GlobalStyles2.normalStyle
                                            .copyWith(
                                                fontSize: textSize - 1,
                                                color: Theme.of(context)
                                                    .primaryColorDark,
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 15,
                                ),
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      var now = DateTime.now();
                                      var minDate = DateTime(
                                          toD.year, toD.month - 6, toD.day);
                                      if (fromD.compareTo(minDate) < 0) {
                                        showErrorAlert(
                                          context,
                                          LocaleKeys.ECI380_2.tr(),
                                        );
                                      } else if (fromD.compareTo(toD) > 0) {
                                        showErrorAlert(
                                          context,
                                          LocaleKeys.ECI251.tr(),
                                        );
                                      } else {
                                        if (fromD.compareTo(now) > 0 ||
                                            toD.compareTo(now) > 0) {
                                          showErrorAlert(
                                            context,
                                            LocaleKeys.ECI381.tr(),
                                          );
                                        } else {
                                          Navigator.pop(context, [1, type]);
                                        }
                                        saveSelection();
                                      }
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 50,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: ColorConstants().mainColor,
                                      ),
                                      child: Text(
                                        LocaleKeys.Search.tr(),
                                        style: GlobalStyles2.normalStyle
                                            .copyWith(
                                                fontSize: textSize - 1,
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

//SAVE BEGIN-END DATE
  void saveSelection() {
    setState(() {
      fromDateTradingHistory = fromD;
      toDateTradingHistory = toD;
    });
  }

//RESET FILLTER
  void resetFilter() {
    setState(() {
      fromD = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
      toD = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day);
      fromDateTradingHistory = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
      toDateTradingHistory = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day);
      statusOrderHistory = -2;
      typeTrading = -2;
      indexTradingType = -2;
      type = "";
      indexFillNormal = -1;
      indexDate = 2;
      checkIndexDate();
    });
  }

//SELECT END DATE
  Future<dynamic> _selectToDate(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) => Dialog(
              insetPadding: EdgeInsets.only(
                left: 18,
                right: 18,
                // bottom: 188,
              ),
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                child: CalendarDatePicker2(
                  initialValue: [toD],
                  onValueChanged: (value) {
                    Navigator.pop(context);
                    setState(() {
                      toD = value[0]!;
                      checkIndexDate();
                    });
                  },
                  config: CalendarDatePicker2Config(
                      selectedDayHighlightColor: ColorConstants.yellow2MBKED,
                      currentDate: DateTime.now(),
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
                      weekdayLabelTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 16),
                      selectedDayTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 17),
                      disabledDayTextStyle: TextStyle(color: Colors.white),
                      todayTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 17),
                      yearTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 17),
                      controlsTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 17),
                      dayTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 16)),
                ),
              ),
            ));
  }

//SELECT BEGIN DATE
  Future<dynamic> _selectFromDate(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) => Dialog(
              insetPadding: const EdgeInsets.only(
                left: 18,
                right: 18,
                // bottom: 188,
              ),
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                child: CalendarDatePicker2(
                  initialValue: [fromD],
                  onValueChanged: (value) {
                    Navigator.pop(context);
                    setState(() {
                      fromD = value[0]!;
                      checkIndexDate();
                    });
                  },
                  config: CalendarDatePicker2Config(
                      selectedDayHighlightColor: ColorConstants.yellow2MBKED,
                      currentDate: DateTime.now(),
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
                      weekdayLabelTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 16),
                      selectedDayTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 17),
                      disabledDayTextStyle: TextStyle(color: Colors.white),
                      todayTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 17),
                      yearTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 17),
                      controlsTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 17),
                      dayTextStyle: GlobalStyles2.normalStyle
                          .copyWith(color: Colors.white, fontSize: 16)),
                ),
              ),
            ));
  }

  Widget selectType() {
    List<String> listSide = [
      LocaleKeys.all.tr(),
      LocaleKeys.Buy.tr(),
      LocaleKeys.Sell.tr(),
      LocaleKeys.Sell_pledge.tr()
    ];
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              width: 0.25,
              color: Theme.of(context).primaryColorDark,
            ),
          ),
        ),
        child: PullDownButton(
          onCanceled: () {},
          itemBuilder: (context) => [
            BuildPullDownMenuItem(
              selected: typeTrading == -1 ? true : false,
              onTap: () {
                setState(() {
                  typeTrading = -1;
                  indexTradingType = -1;
                  tradingType = "";
                  type = "";
                });
              },
              title: listSide[0],
            ),
            const PullDownMenuDivider(),
            BuildPullDownMenuItem(
              selected: typeTrading == 0 ? true : false,
              onTap: () {
                setState(() {
                  typeTrading = 0;
                  indexTradingType = 0;
                  tradingType = "B";
                  type = "B";
                });
              },
              title: listSide[1],
            ),
            BuildPullDownMenuItem(
              selected: typeTrading == 1 ? true : false,
              onTap: () {
                setState(() {
                  typeTrading = 1;
                  indexTradingType = 1;
                  tradingType = "S";
                  type = "S";
                });
              },
              title: listSide[2],
            ),
          ],
          position: PullDownMenuPosition.automatic,
          buttonBuilder: (context, showMenu) => CupertinoButton(
            onPressed: () {
              FocusManager.instance.primaryFocus?.unfocus();
              showMenu();
            },
            padding: EdgeInsets.zero,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  typeTrading == -2
                      ? LocaleKeys.Order_type.tr()
                      : listSide[typeTrading + 1],
                  style: GlobalStyles2.boldStyle.copyWith(
                    color: Theme.of(context).primaryColorDark,
                    fontSize: titleSize,
                  ),
                ),
                Icon(
                  Icons.arrow_drop_down,
                  size: 25,
                  color: Theme.of(context).primaryColorDark,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<dynamic> showErrorAlert(BuildContext context, String title) {
  return showErrorDialog(context, title, () {
    Navigator.pop(context);
  });
}
