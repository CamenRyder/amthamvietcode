import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/price_register.dart';
import 'package:msvn/src/widgets/dialog/dialog_noti_error.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PriceRegisterDialog extends StatefulWidget {
  Function(bool notify)? ontap;
  String? symbol;
  int? selectPrice;
  int? selectVolume;
  double? price;
  PriceRegisterDialog(
      {super.key,
      this.ontap,
      this.symbol,
      this.selectPrice,
      this.selectVolume,
      this.price
      });

  @override
  State<PriceRegisterDialog> createState() => _PriceRegisterDialogState();
}

class  _PriceRegisterDialogState extends State<PriceRegisterDialog> {

  late Widget styleButtton;

  List subPriceType = [PriceType.HIGHPRICE, PriceType.LOWPRICE];
  List subVolumeType = [VolumeType.BIG, VolumeType.SMALL];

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
    // _getPin();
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
        // title: Container(
        //   height: 40,
        //   color: ColorConstants.grey1MBKED.withOpacity(0.2),
        //   child: Center(
        //     child: Text(
        //       LocaleKeys.Confirm.tr(),
        //       style: GlobalStyles.boldStyle
        //           .copyWith(color: ColorConstants().yellow2MBKE, fontSize: 16),
        //     ),
        //   ),
        // ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(
              left: 16,
              top: 8,
              right: 16,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Mã chứng khoán",
                style: GlobalStyles.normalStyle.copyWith(
                    fontSize: 14, color: ColorConstants().yellow2MBKE),
              ),
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.symbol ?? "",
                style: GlobalStyles.normalStyle.copyWith(
                    fontSize: 24, color: ColorConstants().grey1MBKE),
              ),
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Cảnh báo khi",
                style: GlobalStyles.normalStyle.copyWith(
                    fontSize: 14, color: ColorConstants().yellow2MBKE),
              ),
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                getTextPriceType(subPriceType[widget.selectPrice ?? 0])
                + " "
                + getTextVolumeType(subVolumeType[widget.selectVolume ?? 0])
                + " "
                + widget.price.toString(),
                style: GlobalStyles.normalStyle.copyWith(
                    fontSize: 14, color: ColorConstants().grey1MBKE),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16),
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
                    padding: const EdgeInsets.only(left: 16, right: 16),
                    child: InkWell(
                        onTap: () {
                          // if (textEditingController.text == "") {
                          //   dialogNotificationError(
                          //       context,
                          //       LocaleKeys.notification.tr(),
                          //       Container(
                          //         padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                          //         height: 40,
                          //         child: Center(
                          //             child: Text(
                          //           LocaleKeys.ECI422.tr(),
                          //           textAlign: TextAlign.center,
                          //           style: GlobalStyles.normalStyle.copyWith(
                          //             color: ColorConstants().grey6MBKE,
                          //             fontWeight: FontWeight.w400,
                          //             fontSize: 14,
                          //           ),
                          //         )),
                          //       ),
                          //      null,true);
                          // } else {
                          //   widget.ontap!(true);
                          // }
                          widget.ontap!(true);
                          Navigator.pop(context);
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

Future<void> showDialogPriceRegister(
    BuildContext context,
    symbol,
    selectPrice,
    selectVolume,
    price,
    Function(bool notify)? ontap) async {
  return showDialog<void>(
      context: context,
      useSafeArea: false,
      // barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return PriceRegisterDialog(
          ontap: ontap,
          symbol: symbol,
          selectPrice: selectPrice,
          selectVolume: selectVolume,
          price: price,
        );
      });
}