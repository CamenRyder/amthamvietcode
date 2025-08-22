import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/utils/index_list_state_.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:provider/provider.dart';

class DetailOrderHistoryCard extends StatefulWidget {
  final int index;
  DetailOrderHistoryCard({required this.index});
  @override
  State<DetailOrderHistoryCard> createState() => _DetailOrderHistoryCardState();
}

class _DetailOrderHistoryCardState extends State<DetailOrderHistoryCard> {
  Widget _renderWidget1() {
    return Container(
      key: Key('first'),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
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
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Text(
                      "01/11/2022",
                      style: GlobalStyles2.boldStyle.copyWith(
                        fontSize: titleSize,
                        color: ColorConstants().grey14MBKE,
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                width: 124,
                height: 20,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(
                      width: 1.5,
                      color: ColorConstants().grey18MBKE.withOpacity(0.8)),
                  color: ColorConstants().red3MBKE,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "Hết hiệu lực",
                  style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize,
                    color: Colors.white,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 5,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Text(
                      "${LocaleKeys.Order.tr()}:",
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize - 1,
                        color: ColorConstants().grey20MBKE,
                      ),
                    ),
                  ),
                  Text(
                    "23,000x60.3",
                    style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: textSize,
                      color: Theme.of(context).primaryColorDark,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Text(
                      "${LocaleKeys.Order.tr()}:",
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize - 1,
                        color: ColorConstants().grey20MBKE,
                      ),
                    ),
                  ),
                  Text(
                    "23,000x60.3",
                    style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: textSize,
                      color: Theme.of(context).primaryColorDark,
                    ),
                  ),
                ],
              ),
            ],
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
        ),
      ),
      padding: EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Column(
        children: [
          Column(
            children: [
              //Row 1
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text(
                          "01/11/2022",
                          style: GlobalStyles2.boldStyle.copyWith(
                            fontSize: titleSize,
                            color: ColorConstants().grey14MBKE,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 124,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(
                          width: 1.5,
                          color: ColorConstants().grey18MBKE.withOpacity(0.8)),
                      color: ColorConstants().red3MBKE,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "Hết hiệu lực",
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 5,
              ),
              //Row 2
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text(
                          "${LocaleKeys.Order.tr()}:",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize - 1,
                            color: ColorConstants().grey20MBKE,
                          ),
                        ),
                      ),
                      Text(
                        "23,000x60.3",
                        style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: Theme.of(context).primaryColorDark,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text(
                          "${LocaleKeys.Order.tr()}:",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize - 1,
                            color: ColorConstants().grey20MBKE,
                          ),
                        ),
                      ),
                      Text(
                        "23,000x60.3",
                        style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: Theme.of(context).primaryColorDark,
                        ),
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: "Số hiệu lệnh",
              text: "001138",
            ),
          ),
          BuildRow(
            title: LocaleKeys.matched_Price.tr(),
            text: "60.3",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: "Loại lệnh",
              text: "GTC",
            ),
          ),
          BuildRow(
            title: "KL còn lại",
            text: "0",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: "KL đã hủy",
              text: "1,850",
            ),
          ),
          BuildRow(
            title: "Kênh",
            text: "Internet",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: "Mô tả lỗi",
              text: "Không kết nối được với sở",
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
                .updateIndexDetailOrder(widget.index);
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
            child: widget.index == indexDetailOrder
                ? _renderWidget2()
                : _renderWidget1(),
          ),
        ),
      ),
    );
  }
}
