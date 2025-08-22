import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

showDialogAddListStock(
    {required BuildContext context, required void Function(String) onAdd}) {
  showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return DialogPin1(onAdd: onAdd);
      });
}

class DialogPin1 extends StatefulWidget {
  void Function(String) onAdd;
  DialogPin1({super.key, required this.onAdd});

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
                      LocaleKeys.add_watch_list.tr(),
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
                              Center(
                                child: Text(
                                  LocaleKeys.watchlist_name.tr(),
                                  style: GlobalStyles.boldStyle.copyWith(
                                      color: ColorConstants().grey1MBKE,
                                      fontSize: 14),
                                ),
                              ),

                              SizedBox(
                                height: 10,
                              ),
                              TextFormField(
                                controller: textEditingController,
                                // autofocus: true,
                                // obscureText: true,
                                // textAlign: TextAlign.end,

                                onChanged: (value) {
                                  if (value == "") {
                                    setState(() {
                                      isPnNotNull = false;
                                    });
                                  } else {
                                    setState(() {
                                      isPnNotNull = true;
                                    });
                                  }
                                },
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.all(10),
                                  isCollapsed: true,
                                  // hintText: LocaleKeys.Pincode.tr(),
                                  labelStyle: GlobalStyles.normalStyle,
                                  hintStyle: GlobalStyles.boldStyle.copyWith(
                                      color: ColorConstants().grey1MBKE,
                                      fontSize: 12),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.white,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.white,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(5),
                                  ),

                                  // errorBorder: OutlineInputBorder(
                                  //   borderSide: BorderSide(
                                  //     color: Color(0x00000000),
                                  //     width: 2,
                                  //   ),
                                  //   borderRadius: BorderRadius.circular(2),
                                  // ),
                                  // focusedErrorBorder: OutlineInputBorder(
                                  //   borderSide: BorderSide(
                                  //     color: Color(0x00000000),
                                  //     width: 2,
                                  //   ),
                                  //   borderRadius: BorderRadius.circular(2),
                                  // ),
                                  // // filled: true,
                                ),

                                style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().white1MBKE,
                                    fontSize: 14),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 30, bottom: 20),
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
                                              onTap: isPnNotNull == false
                                                  ? null
                                                  : () {
                                                      widget.onAdd(
                                                          textEditingController
                                                              .text);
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
                                                  color: isPnNotNull == false
                                                      ? ColorConstants()
                                                          .mainColor
                                                          .withOpacity(0.3)
                                                      : ColorConstants()
                                                          .mainColor,
                                                ),
                                                child: Text(
                                                  LocaleKeys.agree.tr(),
                                                  style: GlobalStyles2.boldStyle
                                                      .copyWith(
                                                    fontSize: textSize - 1,
                                                    color: ColorConstants()
                                                        .black1MBKE,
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
