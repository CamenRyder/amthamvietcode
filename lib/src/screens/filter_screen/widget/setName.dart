import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';

class SetNameFilter extends StatefulWidget {
  // MARKET_STATUS marketStatus;
  Function(String name)? ontap;
  SetNameFilter({
    super.key,
    // required this.marketStatus,
    this.ontap,
  });

  @override
  State<SetNameFilter> createState() => _PinDialogState();
}

class _PinDialogState extends State<SetNameFilter> {
  @override
  Widget styleButtton = Container(
    // width: double.infinity,
    height: 40,
    child: Center(
        child: Text(LocaleKeys.Confirm.tr(),
            style: GlobalStyles.boldStyle
                .copyWith(color: ColorConstants().white1MBKE))),
    decoration: BoxDecoration(
      color: ColorConstants().green2MBKE.withOpacity(1),
      borderRadius: BorderRadius.circular(5),
    ),
  );
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  TextEditingController textEditingController = new TextEditingController();

  String changePrice(String conPrice, String price) {
    if (conPrice == "LO") {
      return price.toString() + " ${LocaleKeys.VND.tr()}";
    } else {
      return conPrice;
    }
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
              "Tên bộ lọc",
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().yellow2MBKE, fontSize: 16),
            ),
          ),
        ),
        content: Padding(
          padding: EdgeInsets.only(left: 30, right: 30, top: 10),
          child: SizedBox(
            height: 60,
            width: GetSize().getWidth(context),
            child: SizedBox(
              height: 30,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: GetSize().getWidth(context) / 3 - 60,
                    child: Text(
                      "Tên bộ lọc",
                      style: GlobalStyles.normalStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      maxLength: 24,
                      controller: textEditingController,
                      // autofocus: true,
                      // obscureText: true,
                      // textAlign: TextAlign.end,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(
                            left: 15, right: 15, top: 15, bottom: 15),
                        isCollapsed: true,
                        hintText: "Tên bộ lọc",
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
                  )
                ],
              ),
            ),
          ),
        ),
        actions: <Widget>[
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
                            showErrorDialog(context, LocaleKeys.ECI422.tr(),
                                () {
                              Navigator.pop(context);
                            });
                          } else {
                            widget.ontap!(textEditingController.text);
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
}
