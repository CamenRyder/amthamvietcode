import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/ideposit/widget/success_icon.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/custombutton.dart';

class DialogDelete extends StatefulWidget {
  Function onTabDone;
  DialogDelete({super.key, required this.onTabDone});

  @override
  State<DialogDelete> createState() => _DialogDeleteState();
}

class _DialogDeleteState extends State<DialogDelete>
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                //Tiểu khoản đặt lệnh
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Tiểu khoản đặt lệnh",
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: ColorConstants().mainColor),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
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
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Số lượng lệnh xóa khỏi nhóm lệnh",
                                      style: GlobalStyles2.normalStyle.copyWith(
                                          fontSize: textSize,
                                          color: ColorConstants().mainColor), 
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "001218999",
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
                                        LocaleKeys.Cancel.tr(),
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
                                        LocaleKeys.Confirm.tr(),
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
