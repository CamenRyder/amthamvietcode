import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/authentication_type.dart';
import 'package:msvn/src/screens/change_authentication_type/widget/text_field_custom.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/dialog/dialog_custom_fomt.dart';
import 'package:shared/modules/user_information/bloc/user_information/user_information_event.dart';

class StaticPinPage extends StatefulWidget {
  AuthenticationType authenticationType;
  UserInformationBloc userInformationBloc;
  String authenTransactionId;
  int index;
  bool changeDone;
  StaticPinPage(
      {super.key,
      required this.authenticationType,
      required this.index,
      required this.userInformationBloc,
      required this.changeDone,
      required this.authenTransactionId});

  @override
  State<StaticPinPage> createState() => _StaticPinPageState();
}

class _StaticPinPageState extends State<StaticPinPage> {
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  TextEditingController oldPinController = new TextEditingController();
  TextEditingController newPinController = new TextEditingController();
  TextEditingController confimNewPinController = new TextEditingController();
  TextEditingController textController = new TextEditingController();
  String token = "";
  String oldPin = "";
  String newPin = "";
  String confimPin = "";
  bool changePIN = false;
  clearAll() {
    setState(() {
      oldPin = "";
      token = "";
      newPin = "";
      confimPin = "";
    });
    textController.clear();
    oldPinController.clear();
    newPinController.clear();
    confimNewPinController.clear();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.changeDone == true) {
      print("changePin: " + widget.changeDone.toString());
      clearAll();
      setState(() {
        widget.changeDone = false;
      });
    }
    return Form(
      key: _key,
      child: Column(
        children: [
          if (widget.authenticationType == AuthenticationType.STATIC_PIN &&
              changePIN == false) ...[
            InkWell(
              borderRadius: BorderRadius.circular(5),
              onTap: () {
                setState(() {
                  changePIN = true;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: ColorConstants().buttonColor,
                ),
                width: double.infinity,
                height: 40,
                child: Center(
                  child: Text(
                    LocaleKeys.change_PIN_code.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 15,
                        color: ColorConstants().yellow2MBKE,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            InkWell(
              borderRadius: BorderRadius.circular(5),
              onTap: () {
                dialogCustomFomt(
                    context,
                    null,
                    LocaleKeys.confirm_forgot_your_PIN.tr(),
                    SizedBox(
                      height: 150,
                      child: Center(
                        child: Text(
                          LocaleKeys.forgot_your_PIN.tr() + " ?",
                          style: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
                        ),
                      ),
                    ), () {
                  widget.userInformationBloc.add(UserInformationForgotPin());
                  Navigator.pop(context);
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: ColorConstants().buttonColor,
                ),
                width: double.infinity,
                height: 40,
                child: Center(
                  child: Text(
                    LocaleKeys.forgot_your_PIN.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 15,
                        color: ColorConstants().yellow2MBKE,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ] else

          //màng hình đổi mã PIN

          if (widget.authenticationType == AuthenticationType.STATIC_PIN &&
              changePIN == true) ...[
            SizedBox(
              height: 15,
            ),
            Text(
              LocaleKeys.confirm_to_change_the_selected_authentication_type
                  .tr(),
              style: GlobalStyles.normalStyle
                  .copyWith(color: ColorConstants().grey6MBKE, fontSize: 14),
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    LocaleKeys.old_pin.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().white1MBKE),
                  ),
                ),
                Expanded(
                    child: TextFiledCustom(
                  textController: oldPinController,
                  text: LocaleKeys.old_pin.tr(),
                  onChanged: (value) {
                    setState(() {
                      oldPin = value;
                    });
                  },
                )),
              ],
            ),
            // Text(
            //   "Mã GD:",
            //   style: GlobalStyles.normalStyle
            //       .copyWith(color: ColorConstants().white1MBKE, fontSize: 14),
            // ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    LocaleKeys.new_pin.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().white1MBKE),
                  ),
                ),
                Expanded(
                    child: TextFiledCustom(
                  textController: newPinController,
                  text: LocaleKeys.new_pin.tr(),
                  onChanged: (value) {
                    setState(() {
                      newPin = value;
                    });
                  },
                )),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    LocaleKeys.Re_enter_new_PIN.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().white1MBKE),
                  ),
                ),
                Expanded(
                    child: TextFiledCustom(
                  textController: confimNewPinController,
                  text: LocaleKeys.confirm_PIN.tr(),
                  onChanged: (value) {
                    setState(() {
                      confimPin = value;
                    });
                  },
                )),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.only(left: 0, right: 0),
                      child: InkWell(
                        onTap: () {
                          print("voooo " + oldPin + " aaaaa");
                          if (oldPin == "") {
                            showErrorDialog(context, LocaleKeys.ECI405.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (newPin == "") {
                            showErrorDialog(context, LocaleKeys.ECI056.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (confimPin == "") {
                            showErrorDialog(context, LocaleKeys.ECI057.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (confimPin != newPin) {
                            showErrorDialog(context, LocaleKeys.ECI058.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (newPin.length < 8 ||
                              confimPin.length < 8 ||
                              newPin.length > 50 ||
                              confimPin.length > 50) {
                            showErrorDialog(context, LocaleKeys.ECI431.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else {
                            widget.userInformationBloc.add(
                                UserInformationChangePin(
                                    oldPin: oldPin, newPin: newPin));
                          }

                          // ontap!(textEditingController.text);
                        },
                        child: Container(
                          // width: double.infinity,
                          height: 40,
                          child: Center(
                              child: Text(LocaleKeys.agree.tr(),
                                  style: GlobalStyles.boldStyle.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: ColorConstants().black1MBKE))),
                          decoration: BoxDecoration(
                            color: ColorConstants().yellow2MBKE.withOpacity(1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      )),
                ),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.only(left: 0, right: 0),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            oldPin = "";
                            newPin = "";
                            confimPin = "";

                            oldPinController.clear();
                            newPinController.clear();
                            confimNewPinController.clear();
                          });
                        },
                        child: Container(
                          // width: double.infinity,
                          height: 40,
                          child: Center(
                              child: Text(LocaleKeys.reset.tr(),
                                  style: GlobalStyles.boldStyle.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: ColorConstants().black1MBKE))),
                          decoration: BoxDecoration(
                            color: ColorConstants().grey7MBKE.withOpacity(1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      )),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      child: Container(
                    padding: const EdgeInsets.only(left: 0, right: 0),
                  )),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Padding(
                        padding: const EdgeInsets.only(left: 0, right: 0),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              changePIN = false;
                            });
                          },
                          child: Container(
                            // width: double.infinity,
                            height: 40,
                            child: Center(
                                child: Text(LocaleKeys.Back.tr(),
                                    style: GlobalStyles.boldStyle.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: ColorConstants().black1MBKE))),
                            decoration: BoxDecoration(
                              color: ColorConstants().grey7MBKE.withOpacity(1),
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        )),
                  ),
                ],
              ),
            ),
          ]

          //màng hình xét thành PIN tĩnh khi tài khoản đang ở Dạng PIN động hoặc OTP
          else ...[
            SizedBox(
              height: 15,
            ),
            Text(
              LocaleKeys.confirm_to_change_the_selected_authentication_type
                  .tr(),
              style: GlobalStyles.normalStyle
                  .copyWith(color: ColorConstants().grey6MBKE, fontSize: 14),
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.authenticationType == AuthenticationType.OTP
                        ? LocaleKeys.confirmation_code.tr() + " (OTP)"
                        : LocaleKeys.confirmation_code.tr() +
                            " (" +
                            LocaleKeys.dynamic_PIN.tr() +
                            ")",
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().white1MBKE),
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFiledCustom(
                            obscureText: false,
                            textController: textController,
                            onChanged: (text) {
                              setState(() {
                                token = text;
                              });
                            },
                            text: widget.authenticationType ==
                                    AuthenticationType.OTP
                                ? "OTP"
                                : "PIN"),
                      ),
                      InkWell(
                        onTap: () {
                          widget.userInformationBloc
                              .add(UserInformationGetValidateAuthen(
                            accountNo: subAccoutList[0].accountNo!,
                          ));
                        },
                        child: Icon(
                          Icons.refresh,
                          size: 30,
                          color: ColorConstants().grey6MBKE,
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
            if (widget.authenTransactionId != "") ...[
              SizedBox(
                width: double.infinity,
                child: Text(
                  "Mã GD:" + widget.authenTransactionId,
                  textAlign: TextAlign.end,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants().white1MBKE, fontSize: 14),
                ),
              ),
            ],
            if (widget.authenTransactionId != "") ...[
              SizedBox(
                height: 15,
              ),
              Text(
                widget.authenticationType == AuthenticationType.DYNAMIC_PIN
                    ? LocaleKeys.authentication_code_dynamic.tr()
                    : widget.authenticationType == AuthenticationType.OTP
                        ? LocaleKeys.authentication_code_OTP.tr()
                        : "",
                // "Authentication Code (OTP) was sent successfully via registered Email/SMS",
                style: GlobalStyles.normalStyle
                    .copyWith(color: ColorConstants().red1MBKE, fontSize: 14),
              ),
            ],
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    LocaleKeys.new_pin.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().white1MBKE),
                  ),
                ),
                Expanded(
                  child: TextFiledCustom(
                    onChanged: (text) {
                      setState(() {
                        newPin = text;
                      });
                    },
                    textController: newPinController,
                    text: LocaleKeys.new_pin.tr(),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    LocaleKeys.Re_enter_new_PIN.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().white1MBKE),
                  ),
                ),
                Expanded(
                  child: TextFiledCustom(
                    onChanged: (text) {
                      setState(() {
                        confimPin = text;
                      });
                    },
                    textController: confimNewPinController,
                    text: LocaleKeys.confirm_PIN.tr(),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.only(left: 0, right: 0),
                      child: InkWell(
                        onTap: () {
                          if (token == "") {
                            showErrorDialog(context, LocaleKeys.ECI422.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (newPin == "") {
                            showErrorDialog(context, LocaleKeys.ECI056.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (confimPin == "") {
                            showErrorDialog(context, LocaleKeys.ECI057.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (confimPin != newPin) {
                            showErrorDialog(context, LocaleKeys.ECI058.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else if (newPin.length < 8 ||
                              confimPin.length < 8 ||
                              newPin.length > 50 ||
                              confimPin.length > 50) {
                            showErrorDialog(context, LocaleKeys.ECI431.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else {
                            widget.userInformationBloc.add(
                                UserInformationChangeAuthenticate(
                                    authenTransactionId:
                                        widget.authenTransactionId,
                                    type: 0,
                                    tokenCode: token,
                                    newPin: newPin));
                          }
                          // setState(() {
                          //   token = "";
                          //   newPin = "";
                          //   confimPin = "";
                          // });
                          // textController.clear();
                          // // oldPinController.clear();
                          // newPinController.clear();
                          // confimNewPinController.clear();
                          // if (oldPin == "" || newPin == "" || confimPin == "") {
                          //   showErrorDialog(context, LocaleKeys.ECI422.tr(),
                          //       () {
                          //     Navigator.pop(context);
                          //   });
                          // } else if (oldPin == newPin) {
                          //   showErrorDialog(context, LocaleKeys.ECI434.tr(),
                          //       () {
                          //     Navigator.pop(context);
                          //   });
                          // } else {
                          //   if (newPin.length < 8) {
                          //     showErrorDialog(context, LocaleKeys.ECI431.tr(),
                          //         () {
                          //       Navigator.pop(context);
                          //     });
                          //   } else {
                          //     if (newPin != confimPin) {
                          //       showErrorDialog(context, LocaleKeys.ECI283.tr(),
                          //           () {
                          //         Navigator.pop(context);
                          //       });
                          //     } else {
                          // widget.userInformationBloc.add(
                          //    (
                          //         authenTransactionId:
                          //             widget.authenTransactionId,
                          //         type: 0,
                          //         tokenCode: token,
                          //         newPin: newPin));
                          // textController.clear();
                          //     }
                          //   }
                          // }
                          // ontap!(textEditingController.text);
                        },
                        child: Container(
                          // width: double.infinity,
                          height: 40,
                          child: Center(
                              child: Text(LocaleKeys.agree.tr(),
                                  style: GlobalStyles.boldStyle.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: ColorConstants().black1MBKE))),
                          decoration: BoxDecoration(
                            color: ColorConstants().yellow2MBKE.withOpacity(1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      )),
                ),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Padding(
                      padding: const EdgeInsets.only(left: 0, right: 0),
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          // width: double.infinity,
                          height: 40,
                          child: Center(
                              child: Text(LocaleKeys.reset.tr(),
                                  style: GlobalStyles.boldStyle.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: ColorConstants().black1MBKE))),
                          decoration: BoxDecoration(
                            color: ColorConstants().grey7MBKE.withOpacity(1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      )),
                ),
              ],
            ),
          ]
        ],
      ),
    );
  }
}
