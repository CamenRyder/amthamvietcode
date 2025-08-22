import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/noutification/model/notification_model.dart';
import 'package:msvn/src/screens/noutification/tab/Recommendations_tab.dart';
import 'tab/notice_order_matching_tab.dart';
import 'tab/noutification_MBKE_tab.dart';
import 'tab/price_alerts_tab.dart';

class NoutificationScreen extends StatefulWidget {
  const NoutificationScreen({super.key});

  @override
  State<NoutificationScreen> createState() => _NoutificationScreenState();
}

class _NoutificationScreenState extends State<NoutificationScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: AutoSizeText(
            "Notification",
            maxFontSize: 25,
            style: GlobalStyles.boldStyle
                .copyWith(color: ColorConstants.white1MBKED),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    viewAll();
                  });
                },
                child: SvgPicture.asset(
                  "assets/images/svg/check_all_icon.svg",
                  color: Colors.white,
                  height: 25,
                  width: 25,
                ),
              ),
            )
          ],
          bottom: TabBar(
            enableFeedback: false,
            indicatorColor: Color(0xFFFECF00),
            isScrollable: true,
            onTap: (index) {},
            padding:
                EdgeInsets.only(right: GetSize().getWidth(context) * 1 / 3),
            indicatorSize: TabBarIndicatorSize.label,
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(width: 3.0, color: Color(0xFFFECF00)),
              insets: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            ),
            labelStyle: GlobalStyles.boldStyle.copyWith(
              fontSize: 14,
            ),
            labelColor: Color(0xFFFECF00),
            unselectedLabelColor: ColorConstants.grey6MBKED,
            tabs: <Widget>[
              Tab(
                text: "Thông báo MSVN",
              ),
              Tab(
                text: "Khuyến nghị",
              ),
              Tab(
                text: "Thông báo khớp lệnh",
              ),
              Tab(
                text: "Cảnh báo giá",
              ),
            ],
          ),
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: TabBarView(
            children: <Widget>[
              NoutificationMBKETab(),
              RecommendationsTab(),
              PriceAlertsTab(),
              NoticeOrderMatching(),
            ],
          ),
        ),
      ),
    );
  }
}
