import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

import 'model/news_tab_item_model.dart';
import 'tab/hot_news_tab.dart';

class MarketNewsScreen extends StatefulWidget {
  List<NewsTabItemModel> listNewsTabItemModel;
  MarketNewsScreen({super.key, required this.listNewsTabItemModel});

  @override
  State<MarketNewsScreen> createState() => _MarketNewsScreenState();
}

class _MarketNewsScreenState extends State<MarketNewsScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 4,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: Scaffold(
            appBar: AppBar(
              elevation: 0,
              shadowColor: Colors.transparent,
              automaticallyImplyLeading: false,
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
                    Padding(
                      padding: const EdgeInsets.only(left: 4, right: 3),
                      child: GestureDetector(
                        onTap: (() {
                          Navigator.pop(context);
                        }),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.arrow_back_ios,
                                size: appBarSize,
                                color: ColorConstants().blue1MBKE,
                              ),
                              Text(
                                LocaleKeys.Extend.tr(),
                                style: GlobalStyles2.normalStyle.copyWith(
                                    color: ColorConstants().blue1MBKE,
                                    fontSize: appBarSize),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        "Tin tức",
                        style: GlobalStyles2.boldStyle.copyWith(
                            color: Theme.of(context).primaryColorDark,
                            fontSize: appBarSize,
                            fontWeight: FontWeight.w700),
                      ),
                    )
                  ],
                ),
              ),
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(40),
                child: Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: TabBar(
                    onTap: (value) {
                      // widget.tabController.animateTo(value);
                    },
                    physics: NeverScrollableScrollPhysics(),
                    // controller: widget.tabController,
                    indicatorColor: ColorConstants().blue1MBKE,
                    indicatorSize: TabBarIndicatorSize.label,
                    labelPadding: EdgeInsets.all(0),

                    labelStyle: GlobalStyles2.boldStyle.copyWith(
                      fontSize: titleSize,
                    ),
                    indicator: UnderlineTabIndicator(
                      borderSide: BorderSide(
                        width: 3.0,
                        color: ColorConstants().blue1MBKE,
                      ),
                      insets: EdgeInsets.symmetric(vertical: 5),
                    ),
                    labelColor: ColorConstants().blue1MBKE,
                    unselectedLabelColor: ColorConstants.grey6MBKED,
                    tabs: <Widget>[
                      Tab(
                        iconMargin: EdgeInsets.all(0),
                        text: " " + "Tin nổi bật" + " ",
                      ),
                      Tab(
                        iconMargin: EdgeInsets.all(0),
                        text: " " + "Ngành" + " ",
                      ),
                      Tab(
                        iconMargin: EdgeInsets.all(0),
                        text: " " + "Thế giới" + " ",
                      ),
                      Tab(
                        iconMargin: EdgeInsets.all(0),
                        text: " " + "Tổng hợp" + " ",
                      ),
                    ],
                  ),
                ),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: TabBarView(
                // controller: widget.tabController,
                // physics: NeverScrollableScrollPhysics(),
                children: [
                  Container(
                    child: HotNewsTab(
                      listNewsTabItemModel: widget.listNewsTabItemModel,
                      newsTitleTabItemModel: widget.listNewsTabItemModel[0],
                    ),
                  ),
                  Container(
                    color: Colors.yellow,
                  ),
                  Container(
                    color: Colors.orange,
                  ),
                  Container(
                    color: Colors.red,
                  )
                ],
              ),
            )),
      ),
    );
  }
}
