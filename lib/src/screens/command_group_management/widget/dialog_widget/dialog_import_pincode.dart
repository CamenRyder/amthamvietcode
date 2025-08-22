import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/load_icon.dart';

import 'dialog_success.dart';

class DialogImportPin extends StatefulWidget {
  String pinSave;
  Function onTabCancel;

  DialogImportPin({
    super.key,
    required this.pinSave,
    required this.onTabCancel,
  });

  @override
  State<DialogImportPin> createState() => _SuccessAlertState();
}

class _SuccessAlertState extends State<DialogImportPin>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scaleAnimation;
  bool isPassword = true;

  bool isPnNotNull = false;
  bool savePin = false;
  bool isLoading = false;
  String error = "";
  @override
  void initState() {
    super.initState();

    controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    scaleAnimation =
        CurvedAnimation(parent: controller, curve: Curves.elasticInOut);
    if (widget.pinSave.length > 0) {
      savePin = true;
      isPnNotNull = true;
      textEditingController.text = widget.pinSave;
    }
    controller.addListener(() {
      setState(() {});
    });

    controller.forward();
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
          Dialog(
            insetPadding: EdgeInsets.only(
              left: 18,
              right: 18,
              // bottom: 188,
            ),
            backgroundColor:
                Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
            child: GestureDetector(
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Tiểu khoản
                          Text(
                            "Tiểu khoản đặt lệnh:",
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontSize: textSize,
                                color: ColorConstants().mainColor),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "001218999",
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontSize: titleSize,
                                color: ColorConstants().white1MBKE),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          //Giá trị đặt mua
                          Text(
                            "Giá trị đặt mua:",
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontSize: textSize,
                                color: ColorConstants().mainColor),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            1115555151.convertNumberUS() + LocaleKeys.VND.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontSize: titleSize,
                                color: ColorConstants().white1MBKE),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          //Giá trị đặt bán
                          Text(
                            "Giá trị đặt bán:",
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontSize: textSize,
                                color: ColorConstants().mainColor),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            5151515156.convertNumberUS() + LocaleKeys.VND.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontSize: titleSize,
                                color: ColorConstants().white1MBKE),
                          ),
                          SizedBox(
                            height: 10,
                          ),

                          Text(
                            LocaleKeys.code1.tr() +
                                "PINCODE" +
                                LocaleKeys.code2.tr(),
                            style: GlobalStyles2.boldStyle.copyWith(
                                fontSize: textSize,
                                fontStyle: FontStyle.italic,
                                color: ColorConstants().blue1MBKE,
                                fontWeight: FontWeight.w400),
                            softWrap: true,
                            maxLines: 2,
                            textAlign: TextAlign.start,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              // Text(
                              //   "PIN",
                              //   style: GlobalStyles.normalStyle.copyWith(
                              //       fontSize: 14, color: ColorConstants().grey1MBKE),
                              // ),
                              Expanded(
                                child: SizedBox(
                                  // width: GetSize().getWidth(context) / 2,
                                  child: TextFormField(
                                    controller: textEditingController,
                                    readOnly: isLoading,
                                    // autofocus: true,
                                    // obscureText: true,
                                    // textAlign: TextAlign.end,
                                    keyboardType: TextInputType.number,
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
                                    obscureText: isPassword,
                                    decoration: InputDecoration(
                                      contentPadding: EdgeInsets.all(10),
                                      isCollapsed: true,
                                      // hintText: LocaleKeys.Pincode.tr(),
                                      labelStyle: GlobalStyles.normalStyle,
                                      hintStyle: GlobalStyles.boldStyle
                                          .copyWith(
                                              color: ColorConstants().grey1MBKE,
                                              fontSize: 12),
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.white,
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Colors.white,
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      suffixIcon: InkWell(
                                        onTap: () => setState(
                                          () => isPassword = !isPassword,
                                        ),
                                        focusNode:
                                            FocusNode(skipTraversal: true),
                                        child: Icon(
                                          isPassword
                                              ? Icons.visibility_off_outlined
                                              : Icons.visibility_outlined,
                                          color: Color(0xFF757575),
                                          size: 22,
                                        ),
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
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Row(
                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    LocaleKeys.Save_Pin.tr(),
                                    style: GlobalStyles.normalStyle.copyWith(
                                        fontSize: 14,
                                        color: ColorConstants().white1MBKE),
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  CupertinoSwitch(
                                      activeColor: ColorConstants().blue1MBKE,
                                      value: savePin,
                                      onChanged: isLoading
                                          ? null
                                          : (value) {
                                              setState(() {
                                                savePin = value;
                                              });
                                              FocusManager.instance.primaryFocus
                                                  ?.unfocus();
                                            }),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          if (error != "") ...[
                            SizedBox(
                              width: double.infinity,
                              child: Text(
                                error,
                                style: GlobalStyles2.boldStyle.copyWith(
                                    fontSize: textSize,
                                    color: ColorConstants().red1MBKE,
                                    fontWeight: FontWeight.w400),
                                softWrap: true,
                                maxLines: 2,
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ],
                          //Row button submit
                          Padding(
                            padding: const EdgeInsets.only(top: 30, bottom: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                if (isLoading == true) ...[
                                  LoadIcon(),
                                ] else ...[
                                  Expanded(
                                    flex: 1,
                                    child: GestureDetector(
                                      onTap: () {
                                        widget.onTabCancel();
                                        Navigator.pop(context);
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        height: 50,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          color: Theme.of(context).shadowColor,
                                        ),
                                        child: Text(
                                          LocaleKeys.Cancel.tr(),
                                          style:
                                              GlobalStyles2.boldStyle.copyWith(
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
                                    child: GestureDetector(
                                      onTap: isPnNotNull == false
                                          ? null
                                          : () {
                                              FocusManager.instance.primaryFocus
                                                  ?.unfocus();
                                              showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return DialogSuccess(
                                                      onTabDone: () {
                                                        Navigator.pop(context);
                                                      },
                                                    );
                                                  });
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
                                                  .blue1MBKE
                                                  .withOpacity(0.3)
                                              : ColorConstants().blue1MBKE,
                                        ),
                                        child: Text(
                                          LocaleKeys.Confirm.tr(),
                                          style:
                                              GlobalStyles2.boldStyle.copyWith(
                                            fontSize: textSize - 1,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ]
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
