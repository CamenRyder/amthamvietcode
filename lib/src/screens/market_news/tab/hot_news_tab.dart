import 'package:flutter/material.dart';
import 'package:msvn/src/screens/market_news/widget/news_tab_item.dart';
import 'package:msvn/src/screens/market_news/widget/hot_news_title_item.dart';

import '../model/news_tab_item_model.dart';

class HotNewsTab extends StatefulWidget {
  List<NewsTabItemModel> listNewsTabItemModel;
  NewsTabItemModel newsTitleTabItemModel;
  HotNewsTab(
      {super.key,
      required this.listNewsTabItemModel,
      required this.newsTitleTabItemModel});

  @override
  State<HotNewsTab> createState() => _HotNewsTabState();
}

class _HotNewsTabState extends State<HotNewsTab> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildListDelegate(
            [
              HotNewsTitleItem(
                newsTabItemModel: widget.newsTitleTabItemModel,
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
    );
  }
}
