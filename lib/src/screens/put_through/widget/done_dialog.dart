import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:shared/modules/sub_account/model/sub_account_model.dart';

Future<void> showDoneDialog(BuildContext context, SubAccountItem subAccountItem,
    String idStock, double price, double vol, Function()? onTap) async {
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

enum SingingCharacter { email, sms }

class MyStatefulWidget extends StatefulWidget {
  const MyStatefulWidget({super.key});

  @override
  State<MyStatefulWidget> createState() => _MyStatefulWidgetState();
}

class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  SingingCharacter? _character = SingingCharacter.email;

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
