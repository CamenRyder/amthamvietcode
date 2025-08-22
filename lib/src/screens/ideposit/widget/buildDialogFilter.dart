import 'dart:ui';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';

class BuildDialogFilter extends StatefulWidget {
  BuildDialogFilter({Key? key}) : super(key: key);

  @override
  State<BuildDialogFilter> createState() => _BuildDialogFilterState();
}

int min = 100000;
int max = 10000000000;

class _BuildDialogFilterState extends State<BuildDialogFilter> {
  TextEditingController minController = TextEditingController();
  TextEditingController maxController = TextEditingController();

  List<String> statusList = [
    LocaleKeys.all.tr(),
    "",
    LocaleKeys.Unpaid.tr(),
    LocaleKeys.Completed.tr(),
  ];
  @override
  void initState() {
    super.initState();
    DateTime now =
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    DateTime fromD = DateTime(fromDate.year, fromDate.month, fromDate.day);
    DateTime toD = DateTime(toDate.year, toDate.month, toDate.day);
    setState(() {
      if (fromD.compareTo(now) == 0 && toD.compareTo(now) == 0) {
        indexDateIDeposit = 0;
      } else if (toD.compareTo(now) == 0 &&
          fromD.compareTo(DateTime(now.year, now.month, now.day - 7)) == 0) {
        indexDateIDeposit = 1;
      } else if (toD.compareTo(now) == 0 &&
          fromD.compareTo(DateTime(now.year, now.month, now.day - 30)) == 0) {
        indexDateIDeposit = 2;
      } else {
        indexDateIDeposit = -1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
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
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  fromDate = DateTime(DateTime.now().year - 1,
                                      DateTime.now().month, DateTime.now().day);
                                  toDate = DateTime.now();
                                  statusIDeposit = -2;
                                  indexDateIDeposit = -1;
                                });
                              },
                              child: Text(
                                LocaleKeys.Reset.tr(),
                                style: GlobalStyles2.boldStyle.copyWith(
                                  fontSize: titleSize,
                                  color: ColorConstants().blue1MBKE,
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.only(top: 20, bottom: 15),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  //Begin date
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                            width: 0.25,
                                            color: ColorConstants().grey16MBKE,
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
                                              color:
                                                  ColorConstants().grey15MBKE,
                                              fontSize: textSize,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () => showDialog(
                                                context: context,
                                                builder: (context) => Dialog(
                                                      insetPadding:
                                                          EdgeInsets.only(
                                                        left: 18,
                                                        right: 18,
                                                        // bottom: 188,
                                                      ),
                                                      child:
                                                          CalendarDatePicker2(
                                                        onValueChanged:
                                                            (value) {
                                                          Navigator.pop(
                                                              context);
                                                          setState(() {
                                                            fromDate =
                                                                value[0]!;
                                                          });
                                                        },
                                                        config:
                                                            CalendarDatePicker2Config(
                                                                currentDate:
                                                                    fromDate,
                                                                lastMonthIcon:
                                                                    Icon(
                                                                  Icons
                                                                      .arrow_back_ios,
                                                                  color: ColorConstants()
                                                                      .blue1MBKE,
                                                                  size: 16,
                                                                ),
                                                                nextMonthIcon:
                                                                    Icon(
                                                                  Icons
                                                                      .arrow_forward_ios,
                                                                  color: ColorConstants()
                                                                      .blue1MBKE,
                                                                  size: 16,
                                                                ),
                                                                weekdayLabelTextStyle: GlobalStyles
                                                                    .normalStyle
                                                                    .copyWith(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            16),
                                                                selectedDayTextStyle: GlobalStyles
                                                                    .normalStyle
                                                                    .copyWith(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            17),
                                                                disabledDayTextStyle: TextStyle(
                                                                    color: Colors
                                                                        .white),
                                                                todayTextStyle: GlobalStyles
                                                                    .normalStyle
                                                                    .copyWith(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            17),
                                                                yearTextStyle: GlobalStyles
                                                                    .normalStyle
                                                                    .copyWith(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            17),
                                                                controlsTextStyle: GlobalStyles2.normalStyle.copyWith(color: Colors.white, fontSize: 17),
                                                                dayTextStyle: GlobalStyles2.normalStyle.copyWith(color: Colors.white, fontSize: 16)),
                                                        initialValue: [],
                                                      ),
                                                    )),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  DateFormat('dd/MM/yyyy')
                                                      .format(fromDate),
                                                  style: GlobalStyles
                                                      .normalStyle
                                                      .copyWith(
                                                    color: ColorConstants()
                                                        .blue1MBKE,
                                                    fontSize: textSize,
                                                  ),
                                                ),
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: ColorConstants()
                                                      .blue1MBKE,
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            LocaleKeys.To_date.tr(),
                                            style: GlobalStyles2.normalStyle
                                                .copyWith(
                                              color:
                                                  ColorConstants().grey15MBKE,
                                              fontSize: textSize,
                                              fontWeight: FontWeight.w300,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () => showDialog(
                                                context: context,
                                                builder: (context) => Dialog(
                                                      insetPadding:
                                                          EdgeInsets.only(
                                                        left: 18,
                                                        right: 18,
                                                        // bottom: 188,
                                                      ),
                                                      child:
                                                          CalendarDatePicker2(
                                                        onValueChanged:
                                                            (value) {
                                                          Navigator.pop(
                                                              context);
                                                          setState(() {
                                                            toDate = value[0]!;
                                                          });
                                                        },
                                                        config:
                                                            CalendarDatePicker2Config(
                                                                currentDate:
                                                                    toDate,
                                                                lastMonthIcon:
                                                                    Icon(
                                                                  Icons
                                                                      .arrow_back_ios,
                                                                  color: ColorConstants()
                                                                      .blue1MBKE,
                                                                  size: 16,
                                                                ),
                                                                nextMonthIcon:
                                                                    Icon(
                                                                  Icons
                                                                      .arrow_forward_ios,
                                                                  color: ColorConstants()
                                                                      .blue1MBKE,
                                                                  size: 16,
                                                                ),
                                                                weekdayLabelTextStyle: GlobalStyles
                                                                    .normalStyle
                                                                    .copyWith(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            16),
                                                                selectedDayTextStyle: GlobalStyles
                                                                    .normalStyle
                                                                    .copyWith(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            17),
                                                                disabledDayTextStyle: TextStyle(
                                                                    color: Colors
                                                                        .white),
                                                                todayTextStyle: GlobalStyles
                                                                    .normalStyle
                                                                    .copyWith(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            17),
                                                                yearTextStyle: GlobalStyles
                                                                    .normalStyle
                                                                    .copyWith(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            17),
                                                                controlsTextStyle: GlobalStyles2.normalStyle.copyWith(color: Colors.white, fontSize: 17),
                                                                dayTextStyle: GlobalStyles2.normalStyle.copyWith(color: Colors.white, fontSize: 16)),
                                                        initialValue: [],
                                                      ),
                                                    )),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  DateFormat('dd/MM/yyyy')
                                                      .format(toDate)
                                                      .toString(),
                                                  style: GlobalStyles
                                                      .normalStyle
                                                      .copyWith(
                                                    color: ColorConstants()
                                                        .blue1MBKE,
                                                    fontSize: textSize,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: 5,
                                                ),
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: ColorConstants()
                                                      .blue1MBKE,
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
                            // InputMinMaxAmount(minController: minController, maxController: maxController),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        indexDateIDeposit = 0;
                                        fromDate = DateTime(
                                            DateTime.now().year,
                                            DateTime.now().month,
                                            DateTime.now().day);
                                        toDate = fromDate;
                                      });
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      width: double.infinity,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color: indexDateIDeposit == 0
                                            ? ColorConstants().blue1MBKE
                                            : Theme.of(context).shadowColor,
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                      child: Text(
                                        LocaleKeys.During_the_day.tr(),
                                        style:
                                            GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize - 3,
                                          color: indexDateIDeposit == 0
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
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        fromDate = DateTime(
                                            DateTime.now().year,
                                            DateTime.now().month,
                                            DateTime.now().day - 7);
                                        toDate = DateTime(
                                            DateTime.now().year,
                                            DateTime.now().month,
                                            DateTime.now().day);
                                        indexDateIDeposit = 1;
                                      });
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: indexDateIDeposit == 1
                                            ? ColorConstants().blue1MBKE
                                            : Theme.of(context).shadowColor,
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                      alignment: Alignment.center,
                                      width: double.infinity,
                                      height: 30,
                                      child: Text(
                                        "7 ${LocaleKeys.days.tr()}",
                                        style:
                                            GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize - 3,
                                          color: indexDateIDeposit == 1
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
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        fromDate = DateTime(
                                            DateTime.now().year,
                                            DateTime.now().month,
                                            DateTime.now().day - 30);
                                        toDate = DateTime(
                                            DateTime.now().year,
                                            DateTime.now().month,
                                            DateTime.now().day);
                                        indexDateIDeposit = 2;
                                      });
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      width: double.infinity,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color: indexDateIDeposit == 2
                                            ? ColorConstants().blue1MBKE
                                            : Theme.of(context).shadowColor,
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                      child: Text(
                                        "30 ${LocaleKeys.days.tr()}",
                                        style:
                                            GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize - 3,
                                          color: indexDateIDeposit == 2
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
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: selectStatus(),
                        ),
                        //Row button submit
                        Padding(
                          padding: const EdgeInsets.only(top: 30, bottom: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                flex: 1,
                                child: GestureDetector(
                                  onTap: () {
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
                                      style: GlobalStyles2.boldStyle.copyWith(
                                        fontSize: textSize - 1,
                                        color:
                                            Theme.of(context).primaryColorDark,
                                      ),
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
                                    if (fromDate.compareTo(minDate) < 0 ||
                                        toDate.compareTo(minDate) < 0) {
                                      showErrorAlert(
                                        context,
                                        LocaleKeys.ECI774.tr(),
                                      );
                                    } else if (fromDate.compareTo(toDate) > 0) {
                                      showErrorAlert(
                                        context,
                                        LocaleKeys.ECI251.tr(),
                                      );
                                    } else {
                                      if (fromDate.compareTo(now) > 0 ||
                                          toDate.compareTo(now) > 0) {
                                        showErrorAlert(
                                          context,
                                          LocaleKeys.ECI381.tr(),
                                        );
                                      } else {
                                        setState(() {
                                          fromDate = fromDate;
                                          toDate = toDate;
                                          max = maxController.text == ""
                                              ? 0
                                              : int.parse(maxController.text
                                                  .toString()
                                                  .replaceAll(",", ""));
                                          min = minController.text == ""
                                              ? 0
                                              : int.parse(minController.text
                                                  .toString()
                                                  .replaceAll(",", ""));
                                        });

                                        Navigator.pop(context, 1);
                                      }
                                    }
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    height: 50,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: ColorConstants().blue1MBKE,
                                    ),
                                    child: Text(
                                      LocaleKeys.Search.tr(),
                                      style: GlobalStyles2.boldStyle.copyWith(
                                        fontSize: textSize - 1,
                                        color: Colors.white,
                                      ),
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
    );
  }

  Container selectStatus() {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: 1,
            color: ColorConstants().blue1MBKE,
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
                statusIDeposit = -1;
              });
            },
            title: statusList[0],
          ),
          const PullDownMenuDivider(),
          PullDownMenuItem.selectable(
            selected: statusIDeposit == 1 ? true : false,
            onTap: () {
              setState(() {
                statusIDeposit = 1;
              });
            },
            title: statusList[2],
          ),
          PullDownMenuItem.selectable(
            selected: statusIDeposit == 2 ? true : false,
            onTap: () {
              setState(() {
                statusIDeposit = 2;
              });
            },
            title: statusList[3],
          ),
          const PullDownMenuDivider(),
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
                statusIDeposit == -2
                    ? LocaleKeys.Status_selection.tr()
                    : statusList[statusIDeposit + 1],
                style: GlobalStyles2.boldStyle.copyWith(
                  color: Theme.of(context).primaryColorDark,
                  fontSize: textSize - 2,
                  fontWeight: FontWeight.w300,
                ),
              ),
              Icon(
                Icons.arrow_right,
                size: 25,
                color: Theme.of(context).primaryColorDark,
              )
            ],
          ),
        ),
      ),
    );
  }
}

Future<dynamic> showErrorAlert(BuildContext context, String title) {
  return showDialog(
      context: context,
      builder: (context) {
        return ErrorAlert(
          title: title,
        );
      });
}
