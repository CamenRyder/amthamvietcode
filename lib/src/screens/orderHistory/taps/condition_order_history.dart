import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/screens/orderHistory/orderHistoryScreen.dart';
import 'package:msvn/src/screens/orderHistory/widget/card/condition_order_card.dart';
import 'package:msvn/src/screens/orderHistory/widget/filter/build_filter_condition_order.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:shared/modules/order_history/model/order_history_model.dart';

class ConditionTap extends StatefulWidget {
  @override
  State<ConditionTap> createState() => _ConditionTapState();
}

// late IDepositBloc idepositBloc;

class _ConditionTapState extends State<ConditionTap> {
  DateTime value1 = DateTime.now();
  DateTime value2 = DateTime.now();
  List<OrderHistoryModel> data = [
    OrderHistoryModel(
      symbol: "ABC",
      volume: 0,
      price: 0,
      orderStatus: "",
    ),
    OrderHistoryModel(
      symbol: "ABC",
      volume: 0,
      price: 0,
      orderStatus: "",
    ),
    OrderHistoryModel(
      symbol: "ABC",
      volume: 0,
      price: 0,
      orderStatus: "",
    ),
    OrderHistoryModel(
      symbol: "ABC",
      volume: 0,
      price: 0,
      orderStatus: "",
    ),
    OrderHistoryModel(
      symbol: "ABC",
      volume: 0,
      price: 0,
      orderStatus: "",
    ),
    OrderHistoryModel(
      symbol: "ABC",
      volume: 0,
      price: 0,
      orderStatus: "",
    ),
  ];
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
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
                            textSelectionTheme: const TextSelectionThemeData(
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
        //     child: ListView.builder(
        //   itemCount: data.length,
        //   itemBuilder: (context, index) {
        //     return ConditionOrderCard(
        //       index: index,
        //       item: data[index],
        //     );
        //   },
        // )),
      ]),
    );
  }

  Future<dynamic> showFilter(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) {
          return BuildFilterConditionOrder();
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
