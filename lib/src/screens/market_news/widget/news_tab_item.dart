import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

import '../model/news_tab_item_model.dart';

class HotNewsTabItem extends StatelessWidget {
  NewsTabItemModel newsTabItemModel;
  HotNewsTabItem({super.key, required this.newsTabItemModel});

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        height: 124,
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.memory(
                  newsTabItemModel.image!,
                  height: 75,
                  width: 110,
                ),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Text(
                    newsTabItemModel.describe!,
                    style: GlobalStyles2.normalStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                        fontSize: titleSize,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 120, top: 5),
              child: Text(
                convertDateDateTime(newsTabItemModel.timeItem!),
                style: GlobalStyles2.normalStyle
                    .copyWith(fontSize: titleSize, fontWeight: FontWeight.w400),
              ),
            )
          ],
        ),
      ),
    );
  }
}
