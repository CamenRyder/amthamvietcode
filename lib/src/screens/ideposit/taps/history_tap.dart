import 'dart:ui';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/config/size_screen.dart';
import 'package:msvn/src/screens/ideposit/widget/buildDialogFilter.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/screens/ideposit/widget/ideposit_card.dart';
import 'package:msvn/src/widgets/custombutton.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';
import 'package:shared/modules/ideposit/bloc/i_deposit_bloc.dart';

class HistoryTap extends StatefulWidget {
  IDepositBloc idepositBloc;
  HistoryTap({required this.idepositBloc});
  @override
  State<HistoryTap> createState() => _HistoryTapState();
}

// late IDepositBloc idepositBloc;

class _HistoryTapState extends State<HistoryTap> {
  DateTime value1 = DateTime.now();
  DateTime value2 = DateTime.now();
  @override
  void initState() {
    super.initState();

    widget.idepositBloc = IDepositBloc()
      ..add(GetListIDepositContractHistory(
          beginDate: DateFormat("yyyyMMdd").format(fromDate),
          endDate: DateFormat("yyyyMMdd").format(toDate),
          min: min,
          max: max,
          status: statusIDeposit == -2 ? -1 : statusIDeposit));
  }

  @override
  Widget build(BuildContext context) {
    final double width = GetSize().getWidth(context) * 0.9;
    final double height = GetSize().getHeight(context) * 0.15;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 25),
      child: Column(
        children: [
          Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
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
                            style: GlobalStyles2.normalStyle.copyWith(
                              color: ColorConstants().grey15MBKE,
                              fontWeight: FontWeight.w300,
                              fontSize: textSize,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => showSearchDate(
                              context,
                              (value) {
                                setState(() {
                                  value1 = value[0]!;
                                });
                              },
                              () {
                                if (value1 != null) {
                                  setState(() {
                                    fromDate = value1;
                                  });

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
                                      widget.idepositBloc = IDepositBloc()
                                        ..add(GetListIDepositContractHistory(
                                            beginDate: DateFormat("yyyyMMdd")
                                                .format(fromDate),
                                            endDate: DateFormat("yyyyMMdd")
                                                .format(toDate),
                                            min: min,
                                            max: max,
                                            status: statusIDeposit == -2
                                                ? -1
                                                : statusIDeposit));
                                    }
                                  }
                                }
                              },
                              fromDate,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  DateFormat('dd/MM/yyyy')
                                      .format(fromDate)
                                      .toString(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    color: ColorConstants().blue1MBKE,
                                    fontSize: textSize,
                                  ),
                                ),
                                Icon(
                                  Icons.calendar_month,
                                  color: ColorConstants().blue1MBKE,
                                  size: 16,
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    Container(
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
                            LocaleKeys.To_date.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                              color: ColorConstants().grey15MBKE,
                              fontSize: textSize,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => showSearchDate(context, (value) {
                              setState(() {
                                value2 = value[0]!;
                              });
                            }, () {
                              if (value2 != null) {
                                setState(() {
                                  toDate = value2;
                                });

                                var now = DateTime.now();
                                var minDate = DateTime(DateTime.now().year - 2,
                                    DateTime.now().month, DateTime.now().day);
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
                                    widget.idepositBloc = IDepositBloc()
                                      ..add(GetListIDepositContractHistory(
                                          beginDate: DateFormat("yyyyMMdd")
                                              .format(fromDate),
                                          endDate: DateFormat("yyyyMMdd")
                                              .format(toDate),
                                          min: min,
                                          max: max,
                                          status: statusIDeposit == -2
                                              ? -1
                                              : statusIDeposit));
                                  }
                                }
                              }
                            }, toDate),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  DateFormat('dd/MM/yyyy')
                                      .format(toDate)
                                      .toString(),
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    color: ColorConstants().blue1MBKE,
                                    fontSize: textSize,
                                  ),
                                ),
                                Icon(
                                  Icons.calendar_month,
                                  color: ColorConstants().blue1MBKE,
                                  size: 16,
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => showFilter(context),
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                    decoration: BoxDecoration(
                      color: ColorConstants().blue2MBKE,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset("assets/images/svg/filter_icon.svg"),
                          Text(
                            LocaleKeys.Filter.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().blue1MBKE,
                                fontSize: textSize - 1,
                                fontWeight: FontWeight.w500),
                          )
                        ]),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Expanded(
            child: Container(
              child: BlocBuilder<IDepositBloc, IDepositState>(
                bloc: widget.idepositBloc,
                builder: (context, state) {
                  if (state is IDepositInitial) {
                    return LoadIcon();
                  }
                  if (state is IDepositContractHistory) {
                    if (state.listHistory.length == 0) {
                      return Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Text(
                            LocaleKeys.No_data_to_display.tr(),
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                      );
                    }
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          for (int i = (state.listHistory.length - 1);
                              i >= 0;
                              i--)
                            iDepositCardHistory(
                              item: state.listHistory[i],
                              width: width,
                              height: height,
                              showReport: true,
                            ),
                        ],
                      ),
                    );
                  } else {
                    if (state is IDepositError) {
                      if (state.retCode == "9") {
                        MethodChannel _channel;
                        _channel = const MethodChannel('multiple-flutters');
                        _channel.invokeMethod<void>("turnBack");
                      }
                    }
                    return Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          LocaleKeys.No_data_to_display.tr(),
                          style: TextStyle(fontSize: 15),
                        ),
                      ),
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<dynamic> showSearchDate(BuildContext context, Function onChange,
      Function onSubmit, DateTime initalDate) {
    return showDialog(
        context: context,
        builder: (context) => Stack(
              children: [
                ClipRRect(
                  child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                      child: Container(
                        width: double.infinity,
                        height: double.infinity,
                      )),
                ),
                Dialog(
                  backgroundColor:
                      Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
                  insetAnimationDuration: Duration(microseconds: 500),
                  insetAnimationCurve: Curves.bounceInOut,
                  insetPadding: EdgeInsets.only(
                    left: 20,
                    right: 20,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CalendarDatePicker2(
                          onValueChanged: (value) {
                            onChange(value);
                          },
                          config: CalendarDatePicker2Config(
                              // calendarType: CalendarDatePicker2Type.,
                              currentDate: initalDate,
                              lastMonthIcon: Icon(
                                Icons.arrow_back_ios,
                                color: ColorConstants().blue1MBKE,
                                size: 16,
                              ),
                              nextMonthIcon: Icon(
                                Icons.arrow_forward_ios,
                                color: ColorConstants().blue1MBKE,
                                size: 16,
                              ),
                              weekdayLabelTextStyle: GlobalStyles2.normalStyle
                                  .copyWith(color: Colors.white, fontSize: 16),
                              selectedDayTextStyle: GlobalStyles2.normalStyle
                                  .copyWith(color: Colors.white, fontSize: 17),
                              disabledDayTextStyle:
                                  TextStyle(color: Colors.white),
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
                        Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 12,
                          ),
                          padding: EdgeInsets.only(top: 10, bottom: 20),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: CustomButton(
                                    color: Theme.of(context).shadowColor,
                                    title: LocaleKeys.CLOSE.tr(),
                                    function: () {
                                      Navigator.pop(context, 0);
                                    }),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                flex: 1,
                                child: CustomButton(
                                  color: ColorConstants().blue1MBKE,
                                  enable: true,
                                  title: LocaleKeys.Search.tr(),
                                  function: () {
                                    Navigator.pop(context);
                                    onSubmit();
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ));
  }

  Future<dynamic> showFilter(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) {
          return BuildDialogFilter();
        }).then((value) {
      setState(() {});
      if (value == 1) {
        widget.idepositBloc = IDepositBloc()
          ..add(GetListIDepositContractHistory(
              beginDate: DateFormat("yyyyMMdd").format(fromDate),
              endDate: DateFormat("yyyyMMdd").format(toDate),
              min: min,
              max: max,
              status: statusIDeposit == -2 ? -1 : statusIDeposit));
      }
    });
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
