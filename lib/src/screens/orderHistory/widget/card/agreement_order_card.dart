import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/utils/index_list_state_.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:provider/provider.dart';

class AgreementOrderCard extends StatefulWidget {
  final int index;
  dynamic item;
  AgreementOrderCard({required this.item, required this.index});

  @override
  State<AgreementOrderCard> createState() => _AgreementOrderCardState();
}

class _AgreementOrderCardState extends State<AgreementOrderCard> {
  Widget _renderWidget1() {
    return Container(
      key: Key('first'),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            width: 0.5,
            color: ColorConstants.yellow2MBKED,
          ),
          bottom: BorderSide(
            width: 0.5,
            color: ColorConstants.yellow2MBKED,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Text(
                      widget.item.type,
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: Theme.of(context).primaryColorDark,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                  Text(
                    widget.item.action,
                    style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize,
                        color: ColorConstants.green1MBKED,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(top: 5),
                child: Text(
                  "22/09/2022",
                  style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize,
                    color: ColorConstants().grey14MBKE,
                  ),
                  textAlign: TextAlign.start,
                ),
              )
            ],
          ),
          Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${LocaleKeys.price.tr()}:",
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize,
                        color: ColorConstants().grey14MBKE,
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      "${LocaleKeys.vol.tr()}:",
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize,
                        color: ColorConstants().grey14MBKE,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 20,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "60.3",
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize,
                        color: Theme.of(context).primaryColorDark,
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      "23,700",
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize,
                        color: Theme.of(context).primaryColorDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _renderWidget2() {
    return Container(
      key: Key('second'),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            width: 0.5,
            color: ColorConstants.yellow2MBKED,
          ),
          bottom: BorderSide(
            width: 0.5,
            color: ColorConstants.yellow2MBKED,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text(
                          widget.item.type,
                          style: GlobalStyles2.normalStyle.copyWith(
                              fontSize: textSize,
                              color: Theme.of(context).primaryColorDark,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                      Text(
                        widget.item.action,
                        style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize,
                            color: ColorConstants.green1MBKED,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 5),
                    child: Text(
                      "22/09/2022",
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize,
                        color: ColorConstants().grey14MBKE,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  )
                ],
              ),
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${LocaleKeys.matched_Price.tr()}:",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize,
                            color: ColorConstants().grey14MBKE,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          "${LocaleKeys.Matched_volume.tr()}:",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize,
                            color: ColorConstants().grey14MBKE,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "60.3",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize,
                            color: Theme.of(context).primaryColorDark,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          "23,700",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize,
                            color: Theme.of(context).primaryColorDark,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
          //
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: LocaleKeys.Matched_price.tr(),
              text: "1,206,000,000",
            ),
          ),
          BuildRow(
            title: LocaleKeys.Fee.tr(),
            text: "9,333,750",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: LocaleKeys.Tax_.tr(),
              text: "0",
            ),
          ),
          BuildRow(
            title: LocaleKeys.market.tr(),
            text: "HSX",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: LocaleKeys.Root_Order_ID.tr(),
              text: "8000090922012140",
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Consumer<IndexListState>(
        builder: (context, value, child) => GestureDetector(
          onTap: () async {
            await Provider.of<IndexListState>(context, listen: false)
                .updateIndexAgreementOrder(widget.index);
          },
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 100),
            reverseDuration: const Duration(milliseconds: 1),
            switchInCurve: Curves.fastLinearToSlowEaseIn,
            switchOutCurve: Curves.slowMiddle,
            transitionBuilder: (Widget child, Animation<double> animation) {
              return ScaleTransition(scale: animation, child: child);
            },
            layoutBuilder:
                (Widget? currentChild, List<Widget> previousChildren) {
              return Column(
                children: <Widget>[
                  ...previousChildren,
                  if (currentChild != null) currentChild,
                ],
              );
            },
            child: widget.index == indexAgreementOrder
                ? _renderWidget2()
                : _renderWidget1(),
          ),
        ),
      ),
    );
  }
}
