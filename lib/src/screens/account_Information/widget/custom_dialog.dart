import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/change_authentication_type/widget/text_field_custom.dart';

Future<void> showMyDialog(
    {required BuildContext context,
    required String type,
    required String newType,
    required String hint,
    required String initValue,
    required void Function(String, int) onTap}) async {
  return showDialog<void>(
    context: context, useSafeArea: false,
    // barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return DialogEditInformation(
          type: type,
          newType: newType,
          hint: hint,
          initValue: initValue,
          onTap: onTap);
    },
  );
}

class DialogEditInformation extends StatefulWidget {
  String type;
  String newType;
  String hint;
  String initValue;
  void Function(String, int) onTap;
  DialogEditInformation(
      {super.key,
      required this.type,
      required this.newType,
      required this.hint,
      required this.initValue,
      required this.onTap});

  @override
  State<DialogEditInformation> createState() => _DialogEditInformationState();
}

class _DialogEditInformationState extends State<DialogEditInformation> {
  TextEditingController textEditingController = new TextEditingController();
  int sendOTPType = 4;
  @override
  Widget build(BuildContext context) {
    return Padding(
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
              LocaleKeys.account_information_change.tr(),
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().yellow2MBKE, fontSize: 16),
            ),
          ),
        ),
        content: SizedBox(
          height: 150,
          width: GetSize().getWidth(context),
          child: Padding(
            padding: const EdgeInsets.only(left: 15, right: 15, top: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.type,
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Text(
                      widget.initValue,
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    )
                  ],
                ),
                // SizedBox(
                //   height: 8,
                // ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        widget.newType,
                        maxLines: 2,
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    SizedBox(
                      width: GetSize().getWidth(context) / 2 - 50,
                      child: TextFormField(
                        cursorColor: ColorConstants.white1MBKED,
                        controller: textEditingController,
                        // autofocus: true,
                        obscureText: false,
                        textAlign: TextAlign.end,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.all(10),
                          isCollapsed: true,
                          // hintText: widget.hint,
                          hintStyle: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().grey1MBKE, fontSize: 14),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0xFF2A303A),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color.fromARGB(255, 69, 74, 84),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(2),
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

                SizedBox(child: GetVerificationCode(
                  onChanged: (value) {
                    setState(() {
                      sendOTPType = value;
                    });
                  },
                ))
              ],
            ),
          ),
        ),
        actions: <Widget>[
          Padding(
              padding: const EdgeInsets.only(left: 30, right: 30),
              child: InkWell(
                onTap: () {
                  widget.onTap(textEditingController.text, sendOTPType);
                },
                child: Container(
                  width: double.infinity,
                  height: 40,
                  child: Center(
                      child: Text("Send verification code",
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().black1MBKE,
                              fontSize: 15))),
                  decoration: BoxDecoration(
                    color: ColorConstants().yellow2MBKE.withOpacity(1),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

enum SingingCharacter { email, sms }

class GetVerificationCode extends StatefulWidget {
  Function(int) onChanged;
  GetVerificationCode({super.key, required this.onChanged});

  @override
  State<GetVerificationCode> createState() => _MyStatefulWidgetState();
}

class _MyStatefulWidgetState extends State<GetVerificationCode> {
  SingingCharacter? _character = SingingCharacter.email;
  int sendOTPType = 4;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: AutoSizeText("Get verification code via",
              minFontSize: 12,
              maxFontSize: 14,
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().grey1MBKE)),
        ),
        Expanded(
          child: Row(
            children: [
              Radio<SingingCharacter>(
                activeColor: ColorConstants().yellow2MBKE,
                value: SingingCharacter.sms,
                groupValue: _character,
                onChanged: (SingingCharacter? value) {
                  setState(() {
                    _character = value;
                  });
                  widget.onChanged(2);
                },
              ),
              AutoSizeText('SMS',
                  minFontSize: 12,
                  maxFontSize: 14,
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE)),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              Radio<SingingCharacter>(
                activeColor: ColorConstants().yellow2MBKE,
                value: SingingCharacter.email,
                groupValue: _character,
                onChanged: (SingingCharacter? value) {
                  setState(() {
                    _character = value;
                  });
                  widget.onChanged(4);
                },
              ),
              AutoSizeText('Email',
                  minFontSize: 12,
                  maxFontSize: 14,
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE)),
            ],
          ),
        ),
      ],
    );
  }
}

Future<void> showDialogInputPin(
    {required BuildContext context,
    required void Function(String pinCode) onTap,
    required void Function() onRefect}) async {
  TextEditingController textController = new TextEditingController();
  return showDialog<void>(
    context: context, useSafeArea: false,
    // barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        insetPadding: EdgeInsets.zero,
        contentPadding: EdgeInsets.zero,
        backgroundColor: ColorConstants.darkScaffoldBackgroundColor,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        shape: ContinuousRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        title: Column(
          children: [
            Text(
              "Nhập mã PIN",
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().yellow2MBKE),
            ),
            SizedBox(
              height: 10,
            )
          ],
        ),
        content: SizedBox(
          height: 80,
          width: GetSize().getWidth(context),
          child: Padding(
              padding: const EdgeInsets.only(left: 30, right: 30, top: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Nhập mã pin",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    ),
                  ),
                  SizedBox(
                    width: GetSize().getWidth(context) / 2,
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFiledCustom(
                              obscureText: false,
                              textController: textController,
                              onChanged: (text) {},
                              text: "PIN"),
                        ),
                        InkWell(
                          onTap: onRefect,
                          child: Icon(
                            Icons.refresh,
                            size: 30,
                            color: ColorConstants().grey6MBKE,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              )),
        ),
        actions: <Widget>[
          Padding(
              padding: const EdgeInsets.only(left: 30, right: 30),
              child: InkWell(
                onTap: () {
                  onTap(textController.text);
                },
                child: Container(
                  width: double.infinity,
                  height: 40,
                  child: Center(
                      child: Text("Send verification code",
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().black1MBKE,
                              fontSize: 15))),
                  decoration: BoxDecoration(
                    color: ColorConstants().yellow2MBKE.withOpacity(1),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              )),
        ],
      );
    },
  );
}

Future<void> showDoneDialog(BuildContext context, Function()? onTap) async {
  AuthenticationBloc authenticationBloc =
      AuthenticationBlocController().authenticationBloc;
  TextEditingController textEditingController = new TextEditingController();

  return showDialog<void>(
    context: context, useSafeArea: false,
    // barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        insetPadding: EdgeInsets.fromLTRB(20, 0, 20, 0),
        contentPadding: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        backgroundColor: Color(0xFF171E26),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        shape: ContinuousRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        title: Container(
          height: 40,
          color: ColorConstants.grey1MBKED.withOpacity(0.2),
          child: Center(
            // padding: const EdgeInsets.only(left: 20),
            child: Text(
              "Thông báo",
              textAlign: TextAlign.center,
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().yellow2MBKE, fontSize: 16),
            ),
          ),
        ),
        content: SizedBox(
          height: 150,
          width: GetSize().getWidth(context),
          child: Padding(
              padding: const EdgeInsets.only(left: 30, right: 30, top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.check_circle_outline_rounded,
                    color: ColorConstants().green1MBKE,
                    size: 50,
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        "Đã thay đổi thông tin thành công",
                        textAlign: TextAlign.center,
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                    ),
                  ),
                ],
              )),
        ),
        actions: <Widget>[
          // Container(
          //   height: 1,
          //   width: double.infinity,
          //   color: ColorConstants.yellow2MBKED,
          // ),
          Container(height: 1, color: ColorConstants().green1MBKE),
          InkWell(
            onTap: () {
              if (onTap == null) {
                Navigator.pop(context);
              } else {
                onTap();
              }
            },
            child: Container(
              // width: double.infinity,
              height: 40,
              child: Center(
                  child: Text(LocaleKeys.close.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().green1MBKE, fontSize: 14))),
              decoration: BoxDecoration(
                // color: ColorConstants().red1MBKE.withOpacity(1),
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),
          // Container(
          //   height: 1,
          //   width: double.infinity,
          //   color: ColorConstants.yellow2MBKED,
          // ),
          // Container(
          //   height: 1,
          //   width: double.infinity,
          //   color: ColorConstants.yellow2MBKED,
          // ),
        ],
      );
    },
  );
}
