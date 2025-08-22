import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market_news/model/news_tab_item_model.dart';
import 'package:msvn/src/screens/market_news/widget/news_tab_item.dart';
import 'package:msvn/src/widgets/constants.dart';

class OutstandingNewsScreen extends StatefulWidget {
  List<NewsTabItemModel> listNewsTabItemModel;
  NewsTabItemModel newsTabItemModel;
  OutstandingNewsScreen(
      {super.key,
      required this.listNewsTabItemModel,
      required this.newsTabItemModel});

  @override
  State<OutstandingNewsScreen> createState() => _OutstandingNewsScreenState();
}

class _OutstandingNewsScreenState extends State<OutstandingNewsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(
          Icons.arrow_back_ios,
          size: appBarSize,
          color: ColorConstants().blue1MBKE,
        ),
        title: Text(
          "Tin nổi bật",
          style: GlobalStyles2.normalStyle.copyWith(
              color: Theme.of(context).primaryColorDark,
              fontSize: appBarSize,
              fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(0),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 0.5,
                  color: Theme.of(context).hintColor,
                ),
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: CustomScrollView(
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  Text(
                    widget.newsTabItemModel.describe!,
                    style: GlobalStyles2.normalStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                        fontSize: appBarSize,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    "4h trước",
                    style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize, color: ColorConstants().grey20MBKE),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Image.memory(
                    widget.newsTabItemModel.image!,
                    height: 215,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    widget.newsTabItemModel.gist,
                    style: GlobalStyles2.normalStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                        fontSize: titleSize,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    padding: EdgeInsets.only(bottom: 15),
                    child: Text(
                      widget.newsTabItemModel.detail,
                      style: GlobalStyles2.normalStyle.copyWith(
                          color: ColorConstants().white1MBKE,
                          fontSize: titleSize,
                          fontWeight: FontWeight.w400),
                    ),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 0.5,
                          color: Theme.of(context).hintColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Text(
                    "Tin tức liên quan",
                    style: GlobalStyles2.normalStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                        fontSize: appBarSize,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                return HotNewsTabItem(
                  newsTabItemModel: widget.listNewsTabItemModel[index],
                );
              }, childCount: widget.listNewsTabItemModel.length),
            )
          ],
        ),
      ),
    );
  }
}
