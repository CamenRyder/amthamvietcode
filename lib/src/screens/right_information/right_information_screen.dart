import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/constants.dart';

import 'model/right_information_model.dart';
import 'tab/right_information_tab.dart';

class RightInformationScreen extends StatefulWidget {
  const RightInformationScreen({super.key});

  @override
  State<RightInformationScreen> createState() => _RightInformationScreenState();
}

class _RightInformationScreenState extends State<RightInformationScreen>
    with TickerProviderStateMixin {
  late TabController tabController;
  @override
  void initState() {
    // TODO: implement initState
    tabController = TabController(initialIndex: 0, length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: DefaultTabController(
        initialIndex: 0,
        length: 3,
        child: Scaffold(
            resizeToAvoidBottomInset: false,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: Row(
                children: [
                  Text(
                    LocaleKeys.rightInformation.tr(),
                    style: GlobalStyles.normalStyle
                        .copyWith(color: Colors.white, fontSize: 20),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  ChangeAccout(spaceBetween: false, onChange: (i) {}),
                ],
              ),
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(40),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TabBar(
                    labelStyle: GlobalStyles2.boldStyle
                        .copyWith(fontSize: 14, fontWeight: FontWeight.w500),
                    padding: const EdgeInsets.only(left: 18),
                    indicatorSize: TabBarIndicatorSize.label,
                    indicator: UnderlineTabIndicator(
                      borderSide: BorderSide(
                        width: 3.0,
                        color: ColorConstants().mainColor,
                      ),
                      insets: const EdgeInsets.symmetric(vertical: 5),
                    ),
                    labelColor: ColorConstants().mainColor,
                    unselectedLabelColor: ColorConstants.grey6MBKED,

                    tabs: [
                      Tab(
                        iconMargin: EdgeInsets.all(0),
                        text: " " + LocaleKeys.rightInformation.tr() + " ",
                      ),
                      Tab(
                        iconMargin: EdgeInsets.all(0),
                        text: " " + LocaleKeys.stock.tr() + " ",
                      ),
                      Tab(
                        iconMargin: EdgeInsets.all(0),
                        text: " " + LocaleKeys.stock.tr() + " ",
                      ),
                    ],
                    // padding: EdgeInsets.only(left: ),
                    indicatorPadding: const EdgeInsets.only(right: 5),
                    labelPadding: const EdgeInsets.only(right: 5),

                    // indicatorPadding: const EdgeInsets.only(right: 5),
                    // labelPadding: const EdgeInsets.only(right: 5),
                    isScrollable: true,
                    controller: tabController,
                  ),
                ),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
              child: TabBarView(
                controller: tabController,
                // controller: _tabController,
                children: [
                  RightInformationTab(
                    listRightInformationModel: _listDemo,
                  ),
                  Container(
                    color: Colors.yellow,
                  ),
                  Container(
                    color: Colors.orange,
                  ),
                ],
              ),
            )),
      ),
    );
  }

  List<RightInformationModel> _listDemo = [
    RightInformationModel(
        detail:
            "Stock purchase right, (Additional Issued Stock /Convertible Bonds) (Customers have to register for right implementation)",
        stockCode: "ACB",
        executeRate: "1:1",
        offeringPrice: 32.34,
        rightDate: DateTime(
            DateTime.now().year, DateTime.now().month, DateTime.now().day - 3),
        deadline: DateTime.now(),
        holdingVol: 200,
        registerableVol: 200),
    RightInformationModel(
        detail: "",
        stockCode: "TCB",
        executeRate: "2:1",
        offeringPrice: 30.34,
        rightDate: DateTime(
            DateTime.now().year, DateTime.now().month, DateTime.now().day - 4),
        deadline: DateTime.now(),
        holdingVol: 500,
        registerableVol: 250),
    RightInformationModel(
        detail:
            "Cash Dividend, Stock Dividend, Stock Bonus (Customers do not need to register for right implementation)",
        stockCode: "PRUBF1",
        executeRate: "1:1",
        offeringPrice: 0,
        rightDate: DateTime(
            DateTime.now().year, DateTime.now().month, DateTime.now().day - 2),
        deadline: DateTime.now(),
        holdingVol: 500,
        registerableVol: 500),
  ];
}
