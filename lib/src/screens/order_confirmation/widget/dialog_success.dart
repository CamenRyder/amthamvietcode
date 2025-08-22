import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/screens/ideposit/widget/success_icon.dart';
import 'package:msvn/src/screens/order_confirmation/model/order_confirmation_model.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/custombutton.dart';
import 'package:shared/modules/order_confirm/model/order_confirmation_view_model.dart';

class DialogSuccess extends StatefulWidget {
  List<OrderConfirmationViewModel> list;
  Function onTabDone;
  DialogSuccess({super.key, required this.list, required this.onTabDone});

  @override
  State<DialogSuccess> createState() => _DialogSuccessState();
}

class _DialogSuccessState extends State<DialogSuccess>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scaleAnimation;
  @override
  void initState() {
    super.initState();
    controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    scaleAnimation =
        CurvedAnimation(parent: controller, curve: Curves.elasticInOut);

    controller.addListener(() {
      setState(() {});
    });

    controller.forward();
  }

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

  int getStringSide(String side) {
    print("widget.selectStatus: " + side.toString());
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
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.list.length == 1) {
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
            ScaleTransition(
              scale: scaleAnimation,
              child: Dialog(
                insetPadding: EdgeInsets.only(
                  left: 18,
                  right: 18,
                  // bottom: 188,
                ),
                backgroundColor:
                    Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
                // insetAnimationDuration: Duration(milliseconds: 500),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                    child: SingleChildScrollView(
                      child: Container(
                        padding: EdgeInsets.all(20),
                        constraints: BoxConstraints(
                          minWidth: 400,
                          maxWidth: 1500,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SuccessIcon(),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 20, bottom: 25),
                                  child: Text(
                                    LocaleKeys.Order_confirmation_successful
                                        .tr(),
                                    style: GlobalStyles2.boldStyle.copyWith(
                                        fontSize: titleSize,
                                        color:
                                            Theme.of(context).primaryColorDark,
                                        fontWeight: FontWeight.w600),
                                    softWrap: true,
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      LocaleKeys.transaction_type.tr(),
                                      style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: titleSize,
                                          color: ColorConstants().grey15MBKE,
                                          fontWeight: FontWeight.w400),
                                      // softWrap: true,
                                      // maxLines: 2,
                                    ),
                                    Text(
                                      listStatusAdvance[getStringSide(
                                              widget.list[0].side)]
                                          .toUpperCase(),
                                      style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: titleSize,
                                          color: widget.list[0].colorSide,
                                          fontWeight: FontWeight.w400),
                                      // softWrap: true,
                                      // maxLines: 2,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      LocaleKeys.stock_Symbol.tr(),
                                      style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: titleSize,
                                          color: ColorConstants().grey15MBKE,
                                          fontWeight: FontWeight.w400),
                                      // softWrap: true,
                                      // maxLines: 2,
                                    ),
                                    Text(
                                      widget.list[0].symbol,
                                      style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: titleSize,
                                          color: ColorConstants().white1MBKE,
                                          fontWeight: FontWeight.w400),
                                      // softWrap: true,
                                      // maxLines: 2,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      LocaleKeys.price.tr(),
                                      style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: titleSize,
                                          color: ColorConstants().grey15MBKE,
                                          fontWeight: FontWeight.w400),
                                      // softWrap: true,
                                      // maxLines: 2,
                                    ),
                                    Text(
                                      widget.list[0].price
                                          .convertDoubleNumberUS(),
                                      style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: titleSize,
                                          color: ColorConstants().white1MBKE,
                                          fontWeight: FontWeight.w400),
                                      // softWrap: true,
                                      // maxLines: 2,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      LocaleKeys.volume.tr(),
                                      style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: titleSize,
                                          color: ColorConstants().grey15MBKE,
                                          fontWeight: FontWeight.w400),
                                      // softWrap: true,
                                      // maxLines: 2,
                                    ),
                                    Text(
                                      widget.list[0].volumn.convertNumberUS(),
                                      style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: titleSize,
                                          color: ColorConstants().white1MBKE,
                                          fontWeight: FontWeight.w400),
                                      // softWrap: true,
                                      // maxLines: 2,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      LocaleKeys.Transaction_date.tr(),
                                      style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: titleSize,
                                          color: ColorConstants().grey15MBKE,
                                          fontWeight: FontWeight.w400),
                                      // softWrap: true,
                                      // maxLines: 2,
                                    ),
                                    Text(
                                      convertDateDateTime(widget.list[0].date),

                                      style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: titleSize,
                                          color: ColorConstants().white1MBKE,
                                          fontWeight: FontWeight.w400),
                                      // softWrap: true,
                                      // maxLines: 2,
                                    ),
                                  ],
                                ),
                                // SizedBox(
                                //   height: 10,
                                // ),
                              ],
                            ),
                            // Row(
                            //   children: [
                            //     Expanded(
                            //         child: sss(
                            //             SvgPicture.asset(
                            //               "assets/images/svg/dowload_icon.svg",
                            //               color: Colors.white,
                            //             ),
                            //             LocaleKeys.Download.tr(),
                            //             () {})),
                            //     SizedBox(
                            //       width: 15,
                            //     ),
                            //     Expanded(
                            //         child: sss(
                            //             SvgPicture.asset(
                            //               "assets/images/svg/share_icon.svg",
                            //               color: Colors.white,
                            //             ),
                            //             LocaleKeys.share.tr(),
                            //             () {}))
                            //   ],
                            // ),

                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: CustomButton(
                                    title: LocaleKeys.Done.tr(),
                                    function: () {
                                      // if (widget.retCode != null) {
                                      //   if (widget.retCode == 9 || widget.retCode == 30) {}
                                      // }
                                      // widget.function();
                                      widget.onTabDone();
                                    },
                                    color: ColorConstants().mainColor,
                                  ),
                                ),
                              ],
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
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ScaleTransition(
              scale: scaleAnimation,
              child: Dialog(
                insetPadding: EdgeInsets.only(
                  left: 18,
                  right: 18,
                  // bottom: 188,
                ),
                backgroundColor:
                    Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
                // insetAnimationDuration: Duration(milliseconds: 500),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                    child: SingleChildScrollView(
                      child: Container(
                        padding: EdgeInsets.all(20),
                        constraints: BoxConstraints(
                          minWidth: 400,
                          maxWidth: 1500,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SuccessIcon(),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 20, bottom: 25),
                                  child: Text(
                                    LocaleKeys.Order_confirmation_successful
                                        .tr(),
                                    style: GlobalStyles2.boldStyle.copyWith(
                                        fontSize: textSize,
                                        color:
                                            Theme.of(context).primaryColorDark,
                                        fontWeight: FontWeight.w500),
                                    softWrap: true,
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.only(bottom: 30),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        LocaleKeys.number_of_confirmation_orders
                                            .tr(),
                                        style:
                                            GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: Theme.of(context)
                                              .primaryColorDark,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      Text(
                                        widget.list.length.convertNumberUS(),
                                        style:
                                            GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: Theme.of(context)
                                              .primaryColorDark,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            // Row(
                            //   children: [
                            //     Expanded(
                            //         child: sss(
                            //             SvgPicture.asset(
                            //               "assets/images/svg/dowload_icon.svg",
                            //               color: Colors.white,
                            //             ),
                            //             LocaleKeys.Download.tr(),
                            //             () {})),
                            //     SizedBox(
                            //       width: 15,
                            //     ),
                            //     Expanded(
                            //         child: sss(
                            //             SvgPicture.asset(
                            //               "assets/images/svg/share_icon.svg",
                            //               color: Colors.white,
                            //             ),
                            //             LocaleKeys.share.tr(),
                            //             () {}))
                            //   ],
                            // ),

                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: CustomButton(
                                    title: LocaleKeys.Done.tr(),
                                    function: () {
                                      widget.onTabDone();
                                      // if (widget.retCode != null) {
                                      //   if (widget.retCode == 9 || widget.retCode == 30) {}
                                      // }
                                      // widget.function();
                                    },
                                    color: ColorConstants().mainColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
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

  Widget sss(Widget icon, String text, Function onTap) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          // margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          width: double.infinity,
          alignment: Alignment.center,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Theme.of(context).shadowColor,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              SizedBox(
                width: 15,
              ),
              Text(
                text,
                style: GlobalStyles2.normalStyle.copyWith(
                  fontSize: appBarSize,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
