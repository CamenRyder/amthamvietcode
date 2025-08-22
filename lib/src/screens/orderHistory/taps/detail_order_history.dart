import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/screens/orderHistory/widget/card/detail_order_history_card.dart';
import 'package:msvn/src/utils/index_list_state_.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:provider/provider.dart';

class DetailOrderHistory extends StatefulWidget {
  @override
  State<DetailOrderHistory> createState() => _DetailOrderHistoryState();
}

class _DetailOrderHistoryState extends State<DetailOrderHistory> {
  void resetIndex() async {
    await Provider.of<IndexListState>(context, listen: false)
        .updateIndexDetailOrder(-1);
  }

  @override
  void initState() {
    // TODO: implement initState
    resetIndex();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              title: Container(
                width: double.infinity,
                height: 40,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 0.5,
                      color: Theme.of(context).hintColor,
                    ),
                  ),
                ),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: (() => Navigator.pop(context)),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.arrow_back_ios,
                                  size: appBarSize,
                                  color: ColorConstants.yellow2MBKED,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        LocaleKeys.Order_detail.tr(),
                        style: GlobalStyles2.boldStyle.copyWith(
                            color: Theme.of(context).primaryColorDark,
                            fontSize: appBarSize,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
              elevation: 10.0,
              automaticallyImplyLeading: false,
              expandedHeight: 50,
              floating: true,
              snap: true,
            )
          ];
        },
        body: Container(
          margin: EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 18,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "SSI",
                    style: GlobalStyles2.boldStyle.copyWith(
                      fontSize: appBarSize + 10,
                      color: Theme.of(context).primaryColorDark,
                    ),
                  ),
                  SizedBox(
                    width: 25,
                  ),
                  Text(
                    "MUA",
                    style: GlobalStyles2.boldStyle.copyWith(
                      fontSize: appBarSize + 10,
                      color: ColorConstants().green1MBKE,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 60),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "KL đặt:",
                            style: GlobalStyles2.normalStyle.copyWith(
                              fontSize: appBarSize,
                              color: ColorConstants().grey14MBKE,
                            ),
                          ),
                          Text(
                            "23,700",
                            style: GlobalStyles2.normalStyle.copyWith(
                              fontSize: appBarSize,
                              color: Theme.of(context).primaryColorDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "KL đã khớp:",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: appBarSize,
                            color: ColorConstants().grey14MBKE,
                          ),
                        ),
                        Text(
                          "3,000",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontSize: appBarSize,
                            color: Theme.of(context).primaryColorDark,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      for (int i = 0; i < 3; i++)
                        DetailOrderHistoryCard(index: i)
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
