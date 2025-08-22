import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/advance_money_msvn/widget/date_button.dart';
import 'package:msvn/src/widgets/error_alert.dart';

class DialogFilter extends StatefulWidget {
  Function(DateTime frDate, DateTime tDate) onTap;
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
  int index = 2;
  TextEditingController minController = TextEditingController();
  TextEditingController maxController = TextEditingController();
  int indexEvent = -1;
  int indexStatus = -1;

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
  Widget build(BuildContext context) {
    return Dialog(
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Container(
            height: 300,
            padding: EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).dialogBackgroundColor,
              borderRadius: BorderRadius.circular(
                8,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      LocaleKeys.Reset.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 13,
                        color: ColorConstants().mainColor,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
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
                                        child: CalendarDatePicker2(
                                          onValueChanged: (value) {
                                            print("Click");
                                            setState(() {
                                              widget.frDate = value[0]!;
                                            });
                                            Navigator.pop(context);
                                          },
                                          config: CalendarDatePicker2Config(
                                              lastMonthIcon: Icon(
                                                Icons.arrow_back_ios,
                                                color:
                                                    ColorConstants().mainColor,
                                                size: 16,
                                              ),
                                              nextMonthIcon: Icon(
                                                Icons.arrow_forward_ios,
                                                color:
                                                    ColorConstants().mainColor,
                                                size: 16,
                                              ),
                                              weekdayLabelTextStyle:
                                                  GlobalStyles.normalStyle.copyWith(
                                                      color: Colors.white,
                                                      fontSize: 16),
                                              selectedDayTextStyle: GlobalStyles
                                                  .normalStyle
                                                  .copyWith(
                                                      color: Colors.white,
                                                      fontSize: 17),
                                              disabledDayTextStyle: TextStyle(
                                                  color: Colors.white),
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
                                              controlsTextStyle: GlobalStyles
                                                  .normalStyle
                                                  .copyWith(
                                                      color: Colors.white,
                                                      fontSize: 17),
                                              dayTextStyle: GlobalStyles
                                                  .normalStyle
                                                  .copyWith(
                                                      color: Colors.white,
                                                      fontSize: 16)),
                                          initialValue: [widget.frDate],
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
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        DateFormat('dd/MM/yyyy')
                                            .format(widget.frDate),
                                        style:
                                            GlobalStyles.normalStyle.copyWith(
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
                          SizedBox(
                            width: 10,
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
                                      child: CalendarDatePicker2(
                                        onValueChanged: (value) {
                                          setState(() {
                                            widget.tDate = value[0]!;
                                          });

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
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        DateFormat('dd/MM/yyyy')
                                            .format(widget.tDate)
                                            .toString(),
                                        style:
                                            GlobalStyles.normalStyle.copyWith(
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
                        DateButton(
                          title: LocaleKeys.During_the_day.tr(),
                          textColor: index == 0
                              ? Theme.of(context).primaryColorDark
                              : ColorConstants().grey15MBKE,
                          backgroundColor: index == 0
                              ? ColorConstants().mainColor
                              : Theme.of(context).shadowColor,
                          function: () {
                            setState(() {
                              index = 0;
                              widget.frDate = DateTime.now();
                              widget.tDate = widget.frDate;
                            });
                          },
                        ),
                        DateButton(
                          title: "7 ${LocaleKeys.days.tr()}",
                          textColor: index == 1
                              ? Theme.of(context).primaryColorDark
                              : ColorConstants().grey15MBKE,
                          backgroundColor: index == 1
                              ? ColorConstants().mainColor
                              : Theme.of(context).shadowColor,
                          function: () {
                            setState(() {
                              widget.frDate = DateTime(DateTime.now().year,
                                  DateTime.now().month, DateTime.now().day - 7);
                              widget.tDate = DateTime.now();
                              index = 1;
                            });
                          },
                        ),
                        DateButton(
                          title: "30 ${LocaleKeys.days.tr()}",
                          textColor: index == 2
                              ? Theme.of(context).primaryColorDark
                              : ColorConstants().grey15MBKE,
                          backgroundColor: index == 2
                              ? ColorConstants().mainColor
                              : Theme.of(context).shadowColor,
                          function: () {
                            setState(() {
                              widget.frDate = DateTime(
                                  DateTime.now().year,
                                  DateTime.now().month,
                                  DateTime.now().day - 30);
                              widget.tDate = DateTime.now();
                              index = 2;
                            });
                          },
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
                //button confirm
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      width: GetSize().getWidth(context) * 0.3,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        color: Theme.of(context).shadowColor,
                      ),
                      child: MaterialButton(
                        height: 32,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          LocaleKeys.Cancel.tr(),
                          style: GlobalStyles.normalStyle.copyWith(
                            fontSize: 15,
                            color: Theme.of(context).primaryColorDark,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      width: GetSize().getWidth(context) * 0.3,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        color: ColorConstants().mainColor,
                      ),
                      child: MaterialButton(
                        height: 32,
                        onPressed: () {
                          var now = DateTime.now();
                          if (widget.frDate.compareTo(widget.tDate) > 0) {
                            showErrorAlert(
                                context, LocaleKeys.ECI251.tr(), null);
                          } else {
                            if (widget.frDate.compareTo(now) > 0 ||
                                widget.tDate.compareTo(now) > 0) {
                              showErrorAlert(
                                  context, LocaleKeys.ECI381.tr(), null);
                            } else {
                              // setState(() {
                              //   isLoad = true;
                              //   Timer(Duration(seconds: 3), () {
                              //     isLoad = false;
                              //   });
                              //   // widget.rightBloc.add(SearchRightPerform(
                              //   //   symbol: "",
                              //   // ));

                              //   fromDate = widget.frDate;
                              //   toDate = widget.tDate;
                              // });
                              widget.onTap(widget.frDate, widget.tDate);
                              Navigator.pop(context);
                            }
                          }
                        },
                        child: Text(
                          LocaleKeys.Search.tr(),
                          style: GlobalStyles.normalStyle.copyWith(
                            fontSize: 15,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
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
