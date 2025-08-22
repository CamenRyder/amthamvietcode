import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/flash_deal/widget/checkbox_custom.dart';

class FlashDealDialogUtils {
  static void banerDialog(BuildContext context, Function onTap) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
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
                    LocaleKeys.sign_up_for_Flash_Deal_service.tr(),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.clip,
                    style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 16,
                      color: ColorConstants().yellow2MBKE,
                    ),
                  ),
                ),
              ),
              content: Row(children: [
                CheckBoxCustom(),
                SizedBox(
                  width: GetSize().getWidth(context) / 2,
                  height: 100,
                  child: Center(
                    child: RichText(
                      overflow: TextOverflow.clip,
                      text: TextSpan(
                        text: LocaleKeys.I_agree_to.tr(),
                        style: GlobalStyles.normalStyle
                            .copyWith(color: ColorConstants().white1MBKE),
                        children: <TextSpan>[
                          TextSpan(
                              text: LocaleKeys.Flash_Deal_conditions.tr(),
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: ColorConstants().yellow1MBKE)),
                        ],
                      ),
                    ),
                  ),
                )
              ]),
              actions: [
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
                                color:
                                    ColorConstants().grey7MBKE.withOpacity(1),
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
                                onTap();
                              },
                              child: Container(
                                // width: double.infinity,
                                height: 40,
                                child: Center(
                                    child: Text(LocaleKeys.Confirm.tr(),
                                        style: GlobalStyles.boldStyle.copyWith(
                                            color:
                                                ColorConstants().black1MBKE))),
                                decoration: BoxDecoration(
                                  color: ColorConstants()
                                      .yellow1MBKE
                                      .withOpacity(1),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ))),
                    ),
                  ],
                ),
              ],
            ),
          );
        });
  }
}
