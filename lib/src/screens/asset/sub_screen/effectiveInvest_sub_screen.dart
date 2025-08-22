import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/config/size_screen.dart';
import 'package:msvn/src/screens/asset/widget/chart_combie.dart';
import 'package:msvn/src/screens/asset/widget/cutoms_button_time.dart';

class EffectiveInvest extends StatefulWidget {
  const EffectiveInvest({super.key});

  @override
  State<EffectiveInvest> createState() => _EffectiveInvestState();
}

class _EffectiveInvestState extends State<EffectiveInvest> {
  DateTime dateTo = DateTime.now();
  DateTime dateFrom = DateTime.now();
  void _showDemoPicker({
    required BuildContext context,
    required Widget child,
  }) {
    final themeData = CupertinoTheme.of(context);
    final dialogBody = CupertinoTheme(
      data: themeData,
      child: child,
    );

    showCupertinoModalPopup<void>(
      context: context,
      builder: (context) => dialogBody,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // child: ChartCompie(),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 0, 0, 20),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // InkWell(
                    //   onTap: () {
                    //     _showDemoPicker(
                    //       context: context,
                    //       child: _BottomPicker(
                    //         child: CupertinoDatePicker(
                    //           backgroundColor: CupertinoColors.systemBackground
                    //               .resolveFrom(context),
                    //           mode: CupertinoDatePickerMode.date,
                    //           initialDateTime: dateFrom,
                    //           onDateTimeChanged: (newDateTime) {
                    //             setState(() => dateFrom = newDateTime);
                    //           },
                    //         ),
                    //       ),
                    //     );
                    //   },
                    //   child: Container(
                    //     padding: EdgeInsets.all(5),
                    //     child: Center(
                    //         child: Text(
                    //       "So sánh",
                    //       style: GlobalStyles.boldStyle
                    //           .copyWith(color: Colors.white),
                    //     )),
                    //     decoration: BoxDecoration(
                    //         border: Border.all(
                    //             width: 2, color: ColorConstants.grey6MBKED),
                    //         color: Color.fromRGBO(43, 46, 55, 0.51),
                    //         borderRadius: BorderRadius.circular(4)),
                    //   ),
                    // ),
                    // SizedBox(
                    //   width: 5,
                    // ),
                    Text("From"),
                    SizedBox(
                      width: 3,
                    ),
                    InkWell(
                      onTap: () {
                        _showDemoPicker(
                          context: context,
                          child: _BottomPicker(
                            child: CupertinoDatePicker(
                              backgroundColor: CupertinoColors.systemBackground
                                  .resolveFrom(context),
                              mode: CupertinoDatePickerMode.date,
                              initialDateTime: dateFrom,
                              onDateTimeChanged: (newDateTime) {
                                setState(() => dateFrom = newDateTime);
                              },
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(5),
                        child: Center(
                            child: Text(
                          DateFormat.yMMMMd().format(dateFrom),
                          style: GlobalStyles.boldStyle
                              .copyWith(color: Colors.white),
                        )),
                        decoration: BoxDecoration(
                            border: Border.all(
                                width: 2, color: ColorConstants.grey6MBKED),
                            color: Color.fromRGBO(43, 46, 55, 0.51),
                            borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text("To"),
                    SizedBox(
                      width: 3,
                    ),
                    InkWell(
                      onTap: () {
                        _showDemoPicker(
                          context: context,
                          child: _BottomPicker(
                            child: CupertinoDatePicker(
                              backgroundColor: CupertinoColors.systemBackground
                                  .resolveFrom(context),
                              mode: CupertinoDatePickerMode.date,
                              initialDateTime: dateTo,
                              onDateTimeChanged: (newDateTime) {
                                setState(() => dateTo = newDateTime);
                              },
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(5),
                        child: Center(
                            child: Text(
                          DateFormat.yMMMMd().format(dateTo),
                          style: GlobalStyles.boldStyle
                              .copyWith(color: Colors.white),
                        )),
                        decoration: BoxDecoration(
                            border: Border.all(
                                width: 2, color: ColorConstants.grey6MBKED),
                            color: Color.fromRGBO(43, 46, 55, 0.51),
                            borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                    SizedBox(
                      width: 20,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: CustomButtonTime(),
            ),
            Container(
              height: 400,
              width: GetSize().getWidth(context),
              child: ChartCombie(),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomPicker extends StatelessWidget {
  const _BottomPicker({
    Key? key,
    required this.child,
  }) : super(key: key);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 216,
      padding: const EdgeInsets.only(top: 6),
      margin: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      color: CupertinoColors.systemBackground.resolveFrom(context),
      child: DefaultTextStyle(
        style: TextStyle(
          color: CupertinoColors.label.resolveFrom(context),
          fontSize: 22,
        ),
        child: GestureDetector(
          // Blocks taps from propagating to the modal sheet and popping.
          onTap: () {},
          child: SafeArea(
            top: false,
            child: child,
          ),
        ),
      ),
    );
  }
}
