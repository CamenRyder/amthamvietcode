import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/screens/orderHistory/model/order_history_model.dart';
import 'package:msvn/src/screens/orderHistory/widget/card/agreement_order_card.dart';
import 'package:msvn/src/screens/orderHistory/widget/filter/build_filter_agreement_order.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/translations/locate_keys.g.dart';

class AgreementTap extends StatefulWidget {
  @override
  State<AgreementTap> createState() => _AgreementTapState();
}

// late IDepositBloc idepositBloc;

class _AgreementTapState extends State<AgreementTap> {
  DateTime value1 = DateTime.now();
  DateTime value2 = DateTime.now();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        child: Column(children: [
          Column(
            children: [
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //Search
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                            color: Theme.of(context).shadowColor,
                            borderRadius: BorderRadius.circular(10)),
                        child: Theme(
                          data: Theme.of(context).copyWith(
                              textSelectionTheme: TextSelectionThemeData(
                                  selectionColor: Colors.blue)),
                          child: TextFormField(
                            onEditingComplete: () {
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                            style: GlobalStyles2.normalStyle.copyWith(
                              color: Theme.of(context).primaryColorDark,
                              fontSize: titleSize,
                            ),
                            cursorColor: Theme.of(context).primaryColorDark,
                            decoration: InputDecoration(
                              labelStyle: GlobalStyles2.normalStyle.copyWith(
                                fontSize: textSize,
                                color: Theme.of(context).primaryColorDark,
                              ),
                              hintText: LocaleKeys.Search.tr(),
                              hintStyle: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().grey1IDP,
                                fontSize: textSize,
                              ),
                              border: InputBorder.none,
                              icon: GestureDetector(
                                onTap: () {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                                child: SvgPicture.asset(
                                  'assets/images/svg/search.svg',
                                  color: ColorConstants().grey1IDP,
                                ),
                              ),
                              // suffixIcon: SvgPicture.asset(
                              //   'assets/images/svg/microphone.svg',
                              //   color: ColorConstants().grey1IDP,
                              // ),
                              suffixIconConstraints: const BoxConstraints(
                                maxHeight: 16,
                                maxWidth: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    //
                    SizedBox(
                      width: 20,
                    ),
                    //  Filter
                    GestureDetector(
                      onTap: () => showFilter(context),
                      child: Container(
                        alignment: Alignment.center,
                        padding:
                            EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                        decoration: BoxDecoration(
                          color: Theme.of(context).shadowColor,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                "assets/images/svg/filter_icon.svg",
                                color: ColorConstants.yellow2MBKED,
                              ),
                              Text(
                                LocaleKeys.Filter.tr(),
                                style: GlobalStyles2.normalStyle.copyWith(
                                  color: ColorConstants.yellow2MBKED,
                                  fontSize: 15,
                                ),
                              )
                            ]),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
          // Expanded(
          //     child: SingleChildScrollView(
          //   child: Column(
          //     children: [
          //       for (int i = 0; i < data.length; i++)
          //         AgreementOrderCard(
          //           index: i,
          //           item: data[0],
          //         )
          //     ],
          //   ),
          // )),
        ]),
      ),
    );
  }

  Future<dynamic> showFilter(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) {
          return BuildFilterAgreementOrder();
        }).then((value) {
      setState(() {});
    });
  }
}

Future<dynamic> showErrorAlert(BuildContext context, String title) {
  return showDialog(
      context: context,
      builder: (context) {
        return ErrorAlert(
          title: title,
        );
      });
}
