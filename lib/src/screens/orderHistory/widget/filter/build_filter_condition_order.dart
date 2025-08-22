import 'dart:ui';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';

class BuildFilterConditionOrder extends StatefulWidget {
  BuildFilterConditionOrder({
    Key? key,
  }) : super(key: key);

  @override
  State<BuildFilterConditionOrder> createState() =>
      _BuildFilterConditionOrderState();
}

class _BuildFilterConditionOrderState extends State<BuildFilterConditionOrder> {
  int indexDate = -2;
  late DateTime fromD;
  late DateTime toD;

  @override
  void initState() {
    super.initState();
    fromD = DateTime(fromDateConditionOrder.year, fromDateConditionOrder.month,
        fromDateConditionOrder.day);
    toD = DateTime(toDateConditonOrder.year, toDateConditonOrder.month,
        toDateConditonOrder.day);
    DateTime now =
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

    setState(() {
      if (fromD.compareTo(now) == 0 && toD.compareTo(now) == 0) {
        indexDate = 0;
      } else if (toD.compareTo(now) == 0 &&
          fromD.compareTo(DateTime(now.year, now.month, now.day - 7)) == 0) {
        indexDate = 1;
      } else if (toD.compareTo(now) == 0 &&
          fromD.compareTo(DateTime(now.year, now.month, now.day - 30)) == 0) {
        indexDate = 2;
      } else {
        indexDate = -1;
      }
    });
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
                                  resetFilter();
                                  print("reset");
                                  setState(() {});
                                },
                                child: Text(
                                  LocaleKeys.Reset.tr(),
                                  style: GlobalStyles2.boldStyle.copyWith(
                                    fontSize: titleSize,
                                    color: ColorConstants.yellow2MBKED,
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
                                  //select status
                                  Padding(
                                    padding: const EdgeInsets.only(top: 20),
                                    child: selectStatus(),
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
                                                      color: ColorConstants
                                                          .yellow2MBKED,
                                                      fontSize: textSize,
                                                    ),
                                                  ),
                                                  Icon(
                                                    Icons.calendar_month,
                                                    color: ColorConstants
                                                        .yellow2MBKED,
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
                                                      color: ColorConstants
                                                          .yellow2MBKED,
                                                      fontSize: textSize,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 5,
                                                  ),
                                                  Icon(
                                                    Icons.calendar_month,
                                                    color: ColorConstants
                                                        .yellow2MBKED,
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
                                          indexDate = 0;
                                          fromD = DateTime(
                                              DateTime.now().year,
                                              DateTime.now().month,
                                              DateTime.now().day);
                                          toD = fromD;
                                        });
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        width: double.infinity,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: indexDate == 0
                                              ? ColorConstants.yellow2MBKED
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
                                          fromD = DateTime(
                                              DateTime.now().year,
                                              DateTime.now().month,
                                              DateTime.now().day - 7);
                                          toD = DateTime(
                                              DateTime.now().year,
                                              DateTime.now().month,
                                              DateTime.now().day);
                                          indexDate = 1;
                                        });
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: indexDate == 1
                                              ? ColorConstants.yellow2MBKED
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
                                          fromD = DateTime(
                                              DateTime.now().year,
                                              DateTime.now().month,
                                              DateTime.now().day - 30);
                                          toD = DateTime(
                                              DateTime.now().year,
                                              DateTime.now().month,
                                              DateTime.now().day);
                                          indexDate = 2;
                                        });
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        width: double.infinity,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: indexDate == 2
                                              ? ColorConstants.yellow2MBKED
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
                                      // saveDate();
                                      Navigator.pop(context);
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
                                SizedBox(
                                  width: 15,
                                ),
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      var now = DateTime.now();
                                      var minDate = DateTime(
                                          DateTime.now().year - 2,
                                          DateTime.now().month,
                                          DateTime.now().day);
                                      if (fromD.compareTo(minDate) < 0 ||
                                          toD.compareTo(minDate) < 0) {
                                        showErrorAlert(
                                          context,
                                          LocaleKeys.ECI774.tr(),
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
                                          Navigator.pop(context, 1);
                                        }
                                        saveDate();
                                      }
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 50,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: ColorConstants.yellow2MBKED,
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

  Widget selectStatus() {
    List<String> statusList = [
      LocaleKeys.all.tr(),
      "Kích hoạt lệnh lỗi",
      LocaleKeys.Done.tr(),
      "Chờ lệnh mua",
      LocaleKeys.processing.tr(),
      LocaleKeys.matched.tr(),
      LocaleKeys.cancelled.tr(),
      "Đã kích hoạt",
      LocaleKeys.Pending.tr(),
      "Đang chia lệnh",
      LocaleKeys.Expire.tr(),
    ];
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              width: 1,
              color: ColorConstants.yellow2MBKED,
            ),
          ),
        ),
        child: PullDownButton(
          onCanceled: () {},
          itemBuilder: (context) => [
            for (int i = 0; i < statusList.length; i++)
              PullDownMenuItem.selectable(
                selected: statusIDeposit == -1 ? true : false,
                onTap: () {
                  setState(() {
                    statusCondition = i - 1;
                  });
                },
                title: statusList[i],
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
                  statusCondition == -2
                      ? LocaleKeys.Status_selection.tr()
                      : statusList[statusCondition + 1],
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

  Widget selectType() {
    List<String> typeOrder = [LocaleKeys.all.tr(), "GTC", "STO", "SEO", "SO"];
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              width: 1,
              color: ColorConstants.yellow2MBKED,
            ),
          ),
        ),
        child: PullDownButton(
          onCanceled: () {},
          itemBuilder: (context) => [
            PullDownMenuItem.selectable(
              selected: statusIDeposit == -1 ? true : false,
              onTap: () {
                setState(() {
                  typeConditionOrderHistory = -1;
                });
              },
              title: typeOrder[0],
            ),
            const PullDownMenuDivider(),
            PullDownMenuItem.selectable(
              selected: statusIDeposit == 1 ? true : false,
              onTap: () {
                setState(() {
                  typeConditionOrderHistory = 0;
                });
              },
              title: typeOrder[1],
            ),
            PullDownMenuItem.selectable(
              selected: statusIDeposit == 2 ? true : false,
              onTap: () {
                setState(() {
                  typeConditionOrderHistory = 1;
                });
              },
              title: typeOrder[2],
            ),
            const PullDownMenuDivider(),
            PullDownMenuItem.selectable(
              selected: statusIDeposit == 2 ? true : false,
              onTap: () {
                setState(() {
                  typeConditionOrderHistory = 2;
                });
              },
              title: typeOrder[3],
            ),
            const PullDownMenuDivider(),
            PullDownMenuItem.selectable(
              selected: statusIDeposit == 2 ? true : false,
              onTap: () {
                setState(() {
                  typeConditionOrderHistory = 3;
                });
              },
              title: typeOrder[4],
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
                  typeConditionOrderHistory == -2
                      ? LocaleKeys.Select_order_type.tr()
                      : typeOrder[typeConditionOrderHistory + 1],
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

//SAVE BEGIN-END DATE
  void saveDate() {
    setState(() {
      fromDateConditionOrder = fromD;
      toDateConditonOrder = toD;
    });
  }

//RESET FILLTER
  void resetFilter() {
    setState(() {
      fromDateConditionOrder = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
      toDateConditonOrder = DateTime.now();
      statusCondition = -2;
      typeConditionOrderHistory = -2;
      indexDate = -1;
    });
  }

//SELECT END DATE
  Future<dynamic> _selectToDate(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) => Dialog(
              insetPadding: const EdgeInsets.only(
                left: 18,
                right: 18,
                // bottom: 188,
              ),
              child: CalendarDatePicker2(
                onValueChanged: (value) {
                  Navigator.pop(context);
                  setState(() {
                    toD = value[0]!;
                  });
                },
                config: CalendarDatePicker2Config(
                    selectedDayHighlightColor: ColorConstants.yellow2MBKED,
                    currentDate: toD,
                    lastMonthIcon: Icon(
                      Icons.arrow_back_ios,
                      color: ColorConstants.yellow2MBKED,
                      size: 16,
                    ),
                    nextMonthIcon: Icon(
                      Icons.arrow_forward_ios,
                      color: ColorConstants.yellow2MBKED,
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
                initialValue: [],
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
              child: CalendarDatePicker2(
                onValueChanged: (value) {
                  Navigator.pop(context);
                  setState(() {
                    fromD = value[0]!;
                  });
                },
                config: CalendarDatePicker2Config(
                    selectedDayHighlightColor: ColorConstants.yellow2MBKED,
                    currentDate: fromD,
                    lastMonthIcon: Icon(
                      Icons.arrow_back_ios,
                      color: ColorConstants.yellow2MBKED,
                      size: 16,
                    ),
                    nextMonthIcon: Icon(
                      Icons.arrow_forward_ios,
                      color: ColorConstants.yellow2MBKED,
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
                initialValue: [],
              ),
            ));
  }
}

void showErrorAlert(BuildContext context, String title) {
  showErrorDialog(context, title, null);
}
