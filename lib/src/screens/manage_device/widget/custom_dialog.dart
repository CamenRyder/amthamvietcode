import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/dialog/dialog_noti_close.dart';
import 'package:shared/modules/manage_device/bloc/manage_device/manage_device_bloc_public.dart';
import 'package:shared/modules/user_information/models/user_information_model.dart';
import 'package:flutter_udid/flutter_udid.dart';

Future<void> showDialogImportPin(
    BuildContext context,
    // MARKET_STATUS marketStatus,
    String conPrice,
    Function(String pin, bool savePin)? ontap) async {
  return showDialog<void>(
      context: context,
      useSafeArea: false,
      // barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return SizedBox(
          child: AcceptCodeDialog(
            conPrice: conPrice,
            ontap: ontap,
          ),
        );
      });
}

class AcceptCodeDialog extends StatefulWidget {
  // MARKET_STATUS marketStatus;
  String conPrice;
  Function(String pin, bool saveAcceptCode)? ontap;
  AcceptCodeDialog({
    super.key,
    this.ontap,
    required this.conPrice,
  });

  @override
  State<AcceptCodeDialog> createState() => _AcceptCodeDialogState();
}

class _AcceptCodeDialogState extends State<AcceptCodeDialog> {
  @override
  late Widget styleButtton;

  TextEditingController textEditingController = new TextEditingController();
  bool saveAcceptCode = false;
  String accountNo = "";
  String email = "";
  String mobile = "";
  late ManageDeviceBloc manageDeviceBloc;
  @override
  void initState() {
    manageDeviceBloc = ManageDeviceController().manageDeviceBloc;
    manageDeviceBloc.add(ManageDeviceGetUserData());
    // TODO: implement initState

    super.initState();
  }

  Future<String?> _getId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      // import 'dart:io'
      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.identifierForVendor; // unique ID on iOS
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      return androidDeviceInfo.id; // unique ID on Android
    }
  }

  s() async {
    String udid;
    try {
      udid = await FlutterUdid.udid;
    } on PlatformException {
      udid = 'Failed to get UDID.';
    }

    if (!mounted) return;

    print("udid: " + udid);
  }

  initPlatformState() async {
    String? deviceId;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      deviceId = "123321";
    } on PlatformException {
      deviceId = 'Failed to get deviceId.';
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    setState(() {
      print("deviceId->$deviceId");
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ManageDeviceBloc, ManageDeviceState>(
      bloc: manageDeviceBloc,
      listener: (context, state) {
        print("ManageDeviceState2: " + state.toString());
        if (state is ManageDeviceGetUserDataDone) {
          setState(() {
            accountNo = state.userInformationResponse.result!.customerID!;
            email = state.userInformationResponse.result!.email!;
            mobile = state.userInformationResponse.result!.mktPhone!;
          });
          manageDeviceBloc.emit(ManageDeviceInitial());
        }
      },
      child: Container(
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
                LocaleKeys.Confirm.tr() + "",
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().yellow2MBKE, fontSize: 16),
              ),
            ),
          ),
          content: SizedBox(
            height: 120,
            width: GetSize().getWidth(context),
            child: Padding(
              padding: const EdgeInsets.only(left: 30, right: 30, top: 10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        LocaleKeys.account_No.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                      Text(
                        accountNo,
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14),
                      )
                    ],
                  ),
                  // SizedBox(
                  //   height: 8,
                  // ),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Text(
                  //       LocaleKeys.fullName.tr(),
                  //       style: GlobalStyles.boldStyle.copyWith(
                  //           fontSize: 14, color: ColorConstants().grey1MBKE),
                  //     ),
                  //     Expanded(
                  //       child: Text(
                  //         widget.subAccountItem.customerName ?? "-",
                  //         overflow: TextOverflow.clip,
                  //         textAlign: TextAlign.end,
                  //         style: GlobalStyles.boldStyle.copyWith(
                  //             color: ColorConstants().white1MBKE, fontSize: 14),
                  //       ),
                  //     )
                  //   ],
                  // ),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        LocaleKeys.email.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                      Text(
                        email,
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Text(
                  //       LocaleKeys.price_Type.tr(),
                  //       style: GlobalStyles.boldStyle.copyWith(
                  //           fontSize: 14, color: ColorConstants().grey1MBKE),
                  //     ),
                  //     Text(
                  //       widget.conPrice,
                  //       style: GlobalStyles.boldStyle.copyWith(
                  //           color: ColorConstants().white1MBKE, fontSize: 14),
                  //     )
                  //   ],
                  // ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Mobile",
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                      Text(
                        mobile == "" ? "-" : mobile,
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().yellow1MBKE, fontSize: 14),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Thiết bị",
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                      Text(
                        "Android",
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: <Widget>[
            Padding(
              padding: const EdgeInsets.only(
                left: 30,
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
                        hintText: LocaleKeys.Pincode.tr(),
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
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    LocaleKeys.Save_Pin.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 14, color: ColorConstants().grey1MBKE),
                  ),
                  SizedBox(
                    width: 15,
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
                      value: saveAcceptCode,
                      borderRadius: 30.0,
                      padding: 8.0,
                      showOnOff: false,
                      onToggle: (val) {
                        setState(() {
                          saveAcceptCode = val;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                          borderRadius: BorderRadius.circular(14),
                          color: Theme.of(context).shadowColor,
                        ),
                        child: Text(
                          LocaleKeys.Back.tr(),
                          style: GlobalStyles2.boldStyle.copyWith(
                            fontSize: textSize - 1,
                            color: Theme.of(context).primaryColorDark,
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
                    child:
                        //  isLoading
                        //     ? SizedBox(
                        //         height: 50,
                        //         width: 40,
                        //         child: Center(
                        //           child:
                        //               CircularProgressIndicator(
                        //             color: ColorConstants()
                        //                 .mainColor,
                        //           ),
                        //         ))
                        //     :
                        GestureDetector(
                      onTap: () {
                        initPlatformState();
                        // widget.onAdd(
                        //     textEditingController
                        //         .text);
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
                          borderRadius: BorderRadius.circular(14),
                          color: ColorConstants().mainColor,
                        ),
                        child: Text(
                          LocaleKeys.agree.tr(),
                          style: GlobalStyles2.boldStyle.copyWith(
                            fontSize: textSize - 1,
                            color: ColorConstants().black1MBKE,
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
    );
  }
}
