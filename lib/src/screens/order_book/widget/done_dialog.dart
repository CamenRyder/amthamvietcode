import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:msvn/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> orderBookDPinDialog(
    BuildContext context, Function(String pin, bool savePin) onTap) async {
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  return showDialog<void>(
    context: context, useSafeArea: false,
    // barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return Form(
          key: _key,
          child: SizedBox(
            child: DialogPinCanCel(
              onTap: onTap,
              formKey: _key,
            ),
          ));
    },
  );
}

class DialogPinCanCel extends StatefulWidget {
  Function(String pin, bool savePin) onTap;
  GlobalKey<FormState> formKey;
  DialogPinCanCel({super.key, required this.onTap, required this.formKey});

  @override
  State<DialogPinCanCel> createState() => _DialogState();
}

class _DialogState extends State<DialogPinCanCel> {
  @override
  void initState() {
    // TODO: implement initState
    _getPin();

    super.initState();
  }

  @override
  TextEditingController textEditingController = new TextEditingController();
  bool savePin = false;

  _getPin() async {
    final SharedPreferences sharedPreferences = await prefs;

    String text = sharedPreferences.getString('PIN') ?? "";

    if (text != "" && text != null) {
      print("khác null");
      setState(() {
        savePin = true;
        textEditingController.text = text;
      });
    } else {
      setState(() {
        textEditingController.text = text;
      });
      print("Không khác");
    }
  }

  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.zero,
      backgroundColor: ColorConstants.darkScaffoldBackgroundColor,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      titlePadding: EdgeInsets.zero,
      shape: ContinuousRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      title: Container(
        height: 40,
        color: ColorConstants.grey1MBKED.withOpacity(0.2),
        child: Center(
          child: Text(
            "Xác nhận mã pin",
            style: GlobalStyles.boldStyle
                .copyWith(color: ColorConstants().yellow2MBKE),
          ),
        ),
      ),
      content: SizedBox(
        height: 150,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(30, 30, 30, 0),
          child: Column(
            children: [
              TextFormField(
                obscureText: true,
                controller: textEditingController,
                // autofocus: true,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Pin code is required.';
                  }
                  return null;
                },
                // textAlign: TextAlign.end,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Nhập mã pin',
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
                  //     width: 1,
                  //   ),
                  //   borderRadius: BorderRadius.circular(2),
                  // ),
                  // focusedErrorBorder: OutlineInputBorder(
                  //   borderSide: BorderSide(
                  //     color: Color(0x00000000),
                  //     width: 1,
                  //   ),
                  //   borderRadius: BorderRadius.circular(2),
                  // ),
                  // // filled: true,
                ),

                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().white1MBKE, fontSize: 14),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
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
            ],
          ),
        ),
      ),
      actions: <Widget>[
        InkWell(
          onTap: () {
            if (widget.formKey.currentState?.validate() ?? true) {
              widget.onTap(textEditingController.text, savePin);
              Navigator.pop(context);
            }
          },
          child: Container(
            // width: double.infinity,
            height: 40,
            child: Center(
                child: Text(LocaleKeys.Confirm.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 14))),
            decoration: BoxDecoration(
              // color: ColorConstants().yellow2MBKE.withOpacity(1),
              borderRadius: BorderRadius.circular(5),
            ),
          ),
        ),
        // Container(
        //   height: 1,
        //   width: double.infinity,
        //   color: ColorConstants.yellow2MBKED,
        // ),
        InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Container(
            // width: double.infinity,
            height: 40,
            child: Center(
                child: Text("Đóng",
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().red1MBKE, fontSize: 14))),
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
  }
}

enum SingingCharacter { email, sms }

Future<void> showImportPinDialog(
  BuildContext context,
) async {
  TextEditingController textEditingController = new TextEditingController();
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
              "Thông báo",
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().yellow2MBKE),
            ),
            SizedBox(
              height: 10,
            )
          ],
        ),
        content: SizedBox(
          // height: GetSize().getHeight(context) * 1 / 4,
          // width: GetSize().getWidth(context),
          child: Padding(
            padding: const EdgeInsets.only(left: 30, right: 30, top: 10),
            child: Text(
              "Đã nhận lệnh của quý khách. Xin vui lòng xem sổ lệnh.",
              style: GlobalStyles.boldStyle
                  .copyWith(fontSize: 14, color: ColorConstants().grey1MBKE),
            ),
          ),
        ),
        actions: <Widget>[
          InkWell(
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                  context, '/home', arguments: [2, 0], (route) => false);
            },
            child: Container(
              // width: double.infinity,
              height: 40,
              child: Center(
                  child: Text("Sổ lệnh",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14))),
              decoration: BoxDecoration(
                // color: ColorConstants().yellow2MBKE.withOpacity(1),
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(
                  context, '/home', arguments: [1, 0], (route) => false);
            },
            child: Container(
              // width: double.infinity,
              height: 40,
              child: Center(
                  child: Text("Mua+",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14))),
              decoration: BoxDecoration(
                // color: ColorConstants().green1MBKE.withOpacity(1),
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),

          // Container(
          //   height: 1,
          //   width: double.infinity,
          //   color: ColorConstants.yellow2MBKED,
          // ),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              // width: double.infinity,
              height: 40,
              child: Center(
                  child: Text("Đóng",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().red1MBKE, fontSize: 14))),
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
