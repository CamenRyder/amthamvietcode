import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/constants.dart';

import 'tab/history_tab.dart';
import 'tab/transfer_tab.dart';

class StockTransfetScreen extends StatefulWidget {
  TabController tabController;
  StockTransfetScreen({super.key, required this.tabController});

  @override
  State<StockTransfetScreen> createState() => _StockTransfetScreenState();
}

class _StockTransfetScreenState extends State<StockTransfetScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Row(
            children: [
              Text(
                "Stock Transfer",
                style: GlobalStyles.normalStyle.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 22,
                    color: Colors.white),
              ),
              SizedBox(
                width: 10,
              ),
              Expanded(child: ChangeAccout(spaceBetween: false)),
            ],
          ),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(40),
            child: Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: TabBar(
                onTap: (value) {
                  widget.tabController.animateTo(value);
                },
                physics: NeverScrollableScrollPhysics(),
                controller: widget.tabController,
                indicatorColor: ColorConstants().mainColor,
                indicatorSize: TabBarIndicatorSize.label,
                labelPadding: EdgeInsets.all(0),
                padding:
                    EdgeInsets.only(right: GetSize().getWidth(context) * 1 / 3),
                labelStyle: GlobalStyles2.boldStyle.copyWith(
                  fontSize: titleSize,
                ),
                indicator: UnderlineTabIndicator(
                  borderSide: BorderSide(
                    width: 3.0,
                    color: ColorConstants().mainColor,
                  ),
                  insets: EdgeInsets.symmetric(vertical: 5),
                ),
                labelColor: ColorConstants().mainColor,
                unselectedLabelColor: ColorConstants.grey6MBKED,
                tabs: <Widget>[
                  Tab(
                    iconMargin: EdgeInsets.all(0),
                    text: " " + "Transfer" + " ",
                  ),
                  Tab(
                    iconMargin: EdgeInsets.all(0),
                    text: " " + "Status" + " ",
                  ),
                  Tab(
                    iconMargin: EdgeInsets.all(0),
                    text: " " + "History" + " ",
                  ),
                ],
              ),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: TabBarView(
            controller: widget.tabController,
            // physics: NeverScrollableScrollPhysics(),
            children: [
              TransferTab(),
              Container(
                  child: Container(
                color: Colors.red,
              )),
              HistoryTab(),
            ],
          ),
        ));
  }
}
