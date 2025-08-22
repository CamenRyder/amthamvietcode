import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/dialog/dialog_noti_error.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthenDialog extends StatefulWidget {
  Function(String pin, bool savePin)? ontap;
  AuthenDialog(
      {super.key,
      this.ontap,
      });

  @override
  State<AuthenDialog> createState() => _AuthenDialogState();
}

class  _AuthenDialogState extends State<AuthenDialog> {

  TextEditingController textEditingController = new TextEditingController();
  bool savePin = false;
  late Widget styleButtton;

  @override
  void initState() {
    styleButtton = Container(
        // width: double.infinity,
        height: 40,
        child: Center(
            child: Text(LocaleKeys.Confirm.tr(),
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE))),
        decoration: BoxDecoration(
          color: ColorConstants().yellow2MBKE.withOpacity(1),
          borderRadius: BorderRadius.circular(5),
        ),
    );
    _getPin();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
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
              LocaleKeys.Confirm.tr(),
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().yellow2MBKE, fontSize: 16),
            ),
          ),
        ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(
              left: 30,
              top: 30,
              right: 30,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "PIN",
                  style: GlobalStyles.normalStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                SizedBox(
                  width: GetSize().getWidth(context) / 2,
                  child: TextFormField(
                    controller: textEditingController,
                    // autofocus: true,
                    obscureText: true,
                    // textAlign: TextAlign.end,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(10),
                      isCollapsed: true,
                      // hintText: LocaleKeys.Pincode.tr(),
                      hintText: LocaleKeys.confirmcode_static_pin_code.tr(),
                      labelStyle: GlobalStyles.normalStyle,
                      hintStyle: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().grey1MBKE, fontSize: 12),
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
                        color: ColorConstants().white1MBKE, fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 30,
              right: 30,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.Save_Pin.tr(),
                  style: GlobalStyles.normalStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                SizedBox(
                  // width: GetSize().getWidth(context) / 2,
                  child: FlutterSwitch(
                    toggleColor: ColorConstants().white1MBKE,
                    activeColor: ColorConstants().yellow1MBKE,
                    inactiveColor: ColorConstants().grey4MBKE,
                    width: 60.0,
                    height: 35.0,
                    valueFontSize: 25.0,
                    toggleSize: 20.0,
                    value: savePin,
                    borderRadius: 30.0,
                    padding: 8.0,
                    showOnOff: false,
                    onToggle: (val) {
                      setState(() {
                        savePin = val;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: Padding(
                    padding: const EdgeInsets.only(left: 30, right: 30),
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        // width: double.infinity,
                        height: 40,
                        child: Center(
                            child: Text(LocaleKeys.Back.tr(),
                                style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().black1MBKE))),
                        decoration: BoxDecoration(
                          color: ColorConstants().grey7MBKE.withOpacity(1),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    )),
              ),
              Expanded(
                child: Padding(
                    padding: const EdgeInsets.only(left: 30, right: 30),
                    child: InkWell(
                        onTap: () {
                          if (textEditingController.text == "") {
                            dialogNotificationError(
                                context,
                                LocaleKeys.notification.tr(),
                                Container(
                                  padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                                  height: 40,
                                  child: Center(
                                      child: Text(
                                    LocaleKeys.ECI422.tr(),
                                    textAlign: TextAlign.center,
                                    style: GlobalStyles.normalStyle.copyWith(
                                      color: ColorConstants().grey6MBKE,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  )),
                                ),
                               null,true);
                          } else {
                            widget.ontap!(textEditingController.text, savePin);
                          }
                        },
                        child: styleButtton)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  _getPin() async {
    final SharedPreferences sharedPreferences = await prefs;

    String text = sharedPreferences.getString('staticPIN') ?? "";

    if (text != "" && text != null) {
      setState(() {
        savePin = true;
        textEditingController.text = text;
      });
    } else {
      setState(() {
        textEditingController.text = text;
      });
    }
  }
}

Future<void> showDialogAuthenPin(
    BuildContext context,
    Function(String pin, bool savePin)? ontap) async {
  return showDialog<void>(
      context: context,
      useSafeArea: false,
      // barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AuthenDialog(
          ontap: ontap,
        );
      });
}