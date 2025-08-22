import 'package:flutter/material.dart';
import 'package:msvn/src/screens/ideposit/widget/success_icon.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/screens/ideposit/widget/error_icon.dart';
import 'package:msvn/src/widgets/custombutton.dart';

import '../../main.dart';

class ErrorAlert extends StatefulWidget {
  ErrorAlert(
      {Key? key,
      required this.title,
      this.errorText = "",
      this.retCode,
      this.colorButton = const Color(0xFFFECF00),
      this.onClose})
      : super(key: key);
  final String title;
  String errorText;
  String? retCode;
  Color colorButton;
  Function()? onClose;
  @override
  State<ErrorAlert> createState() => _ErrorAlertState();
}

class _ErrorAlertState extends State<ErrorAlert>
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
    return ScaleTransition(
      scale: scaleAnimation,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          // insetAnimationDuration: Duration(milliseconds: 500),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).dialogBackgroundColor,
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 20,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const ErrorIcon(),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 20, bottom: 25),
                        child: Text(
                          widget.errorText == ""
                              ? LocaleKeys.ERROR_MESS.tr()
                              : widget.errorText,
                          style: GlobalStyles2.boldStyle.copyWith(
                              fontSize: textSize,
                              color: Theme.of(context).primaryColorDark,
                              fontWeight: FontWeight.w500),
                          softWrap: true,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.only(bottom: 30),
                        child: Text(
                          widget.title,
                          style: GlobalStyles2.boldStyle.copyWith(
                            fontSize: titleSize,
                            color: Theme.of(context).primaryColorDark,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: CustomButton(
                          title: LocaleKeys.CLOSE.tr(),
                          function: () {
                            print("nhận chưa: ");

                            Navigator.pop(context);
                            if (widget.onClose != null) {
                              widget.onClose!();
                            }
                          },
                          textColor: Colors.black,
                          color: widget.colorButton,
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
    )
        // Padding(
        //   padding: const EdgeInsets.symmetric(horizontal: 20),
        //   child:
        //   AlertDialog(
        //     insetPadding: EdgeInsets.zero,
        //     contentPadding: EdgeInsets.zero,
        //     backgroundColor: Theme.of(context).dialogBackgroundColor,
        //     clipBehavior: Clip.antiAliasWithSaveLayer,
        //     shape: ContinuousRectangleBorder(
        //       borderRadius: BorderRadius.circular(14),
        //     ),
        //     title: Column(
        //       children: [
        //         Row(
        //           mainAxisAlignment: MainAxisAlignment.center,
        //           children: [
        //             Padding(
        //               padding: const EdgeInsets.all(19),
        //               child: ErrorIcon(),
        //             ),
        //           ],
        //         ),
        //         Text(
        //           LocaleKeys.ERROR_MESS.tr().toUpperCase(),
        //           style: GlobalStyles2.boldStyle.copyWith(
        //             color: Theme.of(context).primaryColorDark,
        //           ),
        //         ),
        //       ],
        //     ),
        //     content: Container(
        //       decoration: BoxDecoration(
        //         border: Border(
        //           bottom: BorderSide(
        //             width: 0.5,
        //             color: Colors.grey,
        //           ),
        //         ),
        //       ),
        //       padding: const EdgeInsets.all(10),
        //       child: Text(
        //         title,
        //         style: GlobalStyles2.boldStyle.copyWith(
        //           fontSize: 14,
        //           color: Theme.of(context).primaryColorDark,
        //         ),
        //         textAlign: TextAlign.center,
        //       ),
        //     ),
        //     actions: <Widget>[
        //       InkWell(
        //         onTap: () {
        //           Navigator.pop(context);
        //         },
        //         child: Container(
        //           // width: double.infinity,
        //           height: 35,
        //           child: Center(
        //             child: Text(
        //               LocaleKeys.CLOSE.tr(),
        //               style: GlobalStyles2.boldStyle.copyWith(
        //                 color: ColorConstants().blue1MBKE,
        //                 fontSize: 18,
        //               ),
        //             ),
        //           ),
        //           decoration: BoxDecoration(
        //             // color: ColorConstants().red1MBKE.withOpacity(1),
        //             borderRadius: BorderRadius.circular(5),
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // )
        ;
  }
}

class SuccessAlert extends StatefulWidget {
  String title;
  Function function;
  SuccessAlert({super.key, required this.title, required this.function});

  @override
  State<SuccessAlert> createState() => _SuccessAlertState();
}

class _SuccessAlertState extends State<SuccessAlert>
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
      child: ScaleTransition(
        scale: scaleAnimation,
        child: Dialog(
          // insetAnimationDuration: Duration(milliseconds: 500),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).dialogBackgroundColor,
              borderRadius: BorderRadius.circular(14),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 20,
            ),
            child: SingleChildScrollView(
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
                        padding: const EdgeInsets.only(top: 20, bottom: 25),
                        child: Text(
                          LocaleKeys.notification.tr(),
                          style: GlobalStyles2.boldStyle.copyWith(
                              fontSize: textSize,
                              color: Theme.of(context).primaryColorDark,
                              fontWeight: FontWeight.w500),
                          softWrap: true,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.only(bottom: 30),
                        child: Text(
                          widget.title,
                          style: GlobalStyles2.boldStyle.copyWith(
                            fontSize: titleSize,
                            color: Theme.of(context).primaryColorDark,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: CustomButton(
                          title: LocaleKeys.Confirm.tr(),
                          function: () {
                            // if (widget.retCode != null) {
                            //   if (widget.retCode == 9 || widget.retCode == 30) {}
                            // }
                            widget.function();
                            Navigator.pop(context);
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
    );
  }
}
