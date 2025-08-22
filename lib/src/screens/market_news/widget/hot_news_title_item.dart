import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market_news/model/news_tab_item_model.dart';
import 'package:msvn/src/screens/market_news/sub_screen/outstanding_news_screen.dart';
import 'package:msvn/src/widgets/constants.dart';

class HotNewsTitleItem extends StatelessWidget {
  NewsTabItemModel newsTabItemModel;
  HotNewsTitleItem({super.key, required this.newsTabItemModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => OutstandingNewsScreen(
                      listNewsTabItemModel: [],
                      newsTabItemModel: newsTabItemModel,
                    )));
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              width: 0.5,
              color: Theme.of(context).hintColor,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.memory(
              newsTabItemModel.image!,
              width: double.infinity,
              height: 215,
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              newsTabItemModel.describe!,
              style: GlobalStyles2.normalStyle
                  .copyWith(fontSize: appBarSize, fontWeight: FontWeight.w500),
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
            )
          ],
        ),
      ),
    );
  }
}
