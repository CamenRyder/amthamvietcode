import 'dart:ui';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import '../../../widgets/custombutton.dart';

Future<dynamic> showDialogCalendar(BuildContext context, Function onChange,
    Function onSubmit, DateTime initDate) {
  return showDialog(
      context: context,
      builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
            child: Stack(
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
                    top: 49,
                    left: 20,
                    right: 20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CalendarDatePicker2(
                        onValueChanged: (value) {
                          onChange(value[0]);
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
                            selectedDayHighlightColor:
                                ColorConstants().mainColor,
                            weekdayLabelTextStyle: GlobalStyles.normalStyle
                                .copyWith(color: Colors.white, fontSize: 16),
                            selectedDayTextStyle: GlobalStyles.normalStyle
                                .copyWith(color: Colors.white, fontSize: 17),
                            disabledDayTextStyle:
                                TextStyle(color: Colors.white),
                            todayTextStyle: GlobalStyles.normalStyle
                                .copyWith(color: Colors.white, fontSize: 17),
                            yearTextStyle: GlobalStyles.normalStyle
                                .copyWith(color: Colors.white, fontSize: 17),
                            controlsTextStyle: GlobalStyles.normalStyle
                                .copyWith(color: Colors.white, fontSize: 17),
                            dayTextStyle: GlobalStyles.normalStyle
                                .copyWith(color: Colors.white, fontSize: 16)),
                        initialValue: [initDate],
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
                                color: ColorConstants().mainColor,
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
              ],
            ),
          ));
}
