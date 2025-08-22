import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/ideposit/widget/success_icon.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/custombutton.dart';

class DialogSuccess extends StatefulWidget {
  Function onTabDone;
  DialogSuccess({super.key, required this.onTabDone});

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
                                    top: 20,
                                  ),
                                  child: Text(
                                    LocaleKeys.utilities.tr(),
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
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 10, bottom: 25),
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
                                //Tiểu khoản đặt lệnh
                                Row(
                                  children: [
                                    Text(
                                      "Tiểu khoản đặt lệnh",
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: ColorConstants().grey6MBKE),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Spacer(),
                                    Text(
                                      "001218999",
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: ColorConstants().white1MBKE),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                //Giá trị đặt mua
                                Row(
                                  children: [
                                    Text(
                                      "Giá trị đặt mua",
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: ColorConstants().grey6MBKE),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Spacer(),
                                    Text(
                                      12115155.convertNumberUS() +
                                          LocaleKeys.VND.tr(),
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: ColorConstants().white1MBKE),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                //Giá trị đặt bán
                                Row(
                                  children: [
                                    Text(
                                      "Giá trị đặt bán",
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: ColorConstants().grey6MBKE),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Spacer(),
                                    Text(
                                      6626262.convertNumberUS() +
                                          LocaleKeys.VND.tr(),
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: ColorConstants().white1MBKE),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 30,
                                )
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
                                        color: ColorConstants().white1MBKE,
                                      ),
                                      child: Text(
                                        LocaleKeys.Back.tr(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: textSize - 1,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 15,
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      widget.onTabDone();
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
                                        LocaleKeys.orderBook.tr(),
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
