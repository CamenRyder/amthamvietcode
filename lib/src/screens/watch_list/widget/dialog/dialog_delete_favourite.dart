import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

showDialogDeleteFavouriteStock(
    {required BuildContext context, required void Function() onConfirm}) {
  showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return DialogPin1(onConfirm: onConfirm);
      });
}

class DialogPin1 extends StatefulWidget {
  void Function() onConfirm;
  DialogPin1({super.key, required this.onConfirm});

  @override
  State<DialogPin1> createState() => _SuccessAlertState();
}

class _SuccessAlertState extends State<DialogPin1>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scaleAnimation;
  bool isPassword = true;
  bool isLoading = false;
  bool isPnNotNull = false;
  bool savePin = false;
  String error = "";
  @override
  void initState() {
    super.initState();
    controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    scaleAnimation =
        CurvedAnimation(parent: controller, curve: Curves.elasticInOut);
  }

  TextEditingController textEditingController = new TextEditingController();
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
            color: Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: AlertDialog(
                insetPadding: EdgeInsets.zero,
                titlePadding: EdgeInsets.zero,
                contentPadding: EdgeInsets.zero,
                backgroundColor: Color(0xFF171E26),
                shape: ContinuousRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                title: Container(
                  height: 40,
                  color: ColorConstants.grey1MBKED.withOpacity(0.2),
                  child: Center(
                    child: Text(
                      "Xác nhận xoá danh sách",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().yellow2MBKE, fontSize: 16),
                    ),
                  ),
                ),
                content: GestureDetector(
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
                              //Row button submit
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 10, bottom: 10),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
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
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            color:
                                                Theme.of(context).shadowColor,
                                          ),
                                          child: Text(
                                            LocaleKeys.Back.tr(),
                                            style: GlobalStyles2.boldStyle
                                                .copyWith(
                                              fontSize: textSize - 1,
                                              color: Theme.of(context)
                                                  .primaryColorDark,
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
                                      child: isLoading
                                          ? SizedBox(
                                              height: 50,
                                              width: 40,
                                              child: Center(
                                                child:
                                                    CircularProgressIndicator(
                                                  color: ColorConstants()
                                                      .mainColor,
                                                ),
                                              ))
                                          : GestureDetector(
                                              onTap: () {
                                                widget.onConfirm();
                                                // ;    widget.function();
                                                //    orderConfirmBloc.emit(
                                                //         OrderConfirmCodeDone(
                                                //             countItem: widget
                                                //                 .list.length))
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                height: 50,
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(14),
                                                  color: ColorConstants()
                                                      .mainColor,
                                                ),
                                                child: Text(
                                                  LocaleKeys.Confirm.tr(),
                                                  style: GlobalStyles2.boldStyle
                                                      .copyWith(
                                                    fontSize: textSize - 1,
                                                    color: Colors.black,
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
            ),
          ),
        ],
      ),
    );
  }

  bool pinCodeCondition(String pinCode) {
    if (pinCode == "") {
      setState(() {
        error = LocaleKeys.ECS507.tr();
      });
      return false;
    } else if (pinCode.length < 6) {
      setState(() {
        error = LocaleKeys.ECI059.tr();
      });
      return false;
    } else {
      setState(() {
        error = "";
      });
      return true;
    }
  }
}
