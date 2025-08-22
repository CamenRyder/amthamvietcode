import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:pull_down_button/pull_down_button.dart';

class ConPrice {
  String code;
  String name;
  ConPrice({required this.code, required this.name});
}

List<ConPrice> listConPrice = [
  ConPrice(name: 'LO', code: ""),
  ConPrice(name: 'ATO', code: "A"),
  ConPrice(name: 'ATC', code: "C"),
  ConPrice(name: 'MP', code: "M"),
  ConPrice(name: 'MTL', code: "M"),
  ConPrice(name: 'MOK', code: "O"),
  ConPrice(name: 'MAK', code: "K"),
  ConPrice(name: 'PLO', code: "P")
];

ConPrice searchConPrice(String textSearch) {
  ConPrice con = listConPrice[0];
  for (int i = 0; i < listConPrice.length; i++) {
    if (listConPrice[i].code == textSearch ||
        listConPrice[i].name == textSearch) {
      con = listConPrice[i];
    }
  }
  return con;
}

class MarketModel {
  String market;
  String marketName;
  String marketFullName;
  String marketCode;
  String webTradingStatus;
  List<ConPrice> orderType;
  Widget pullDownButton;
  MarketModel(
      this.market,
      this.marketName,
      this.marketFullName,
      this.marketCode,
      this.webTradingStatus,
      this.orderType,
      this.pullDownButton);
}

int select = 0;
List<MarketModel> listMarketModel = [
  MarketModel(
    "O",
    "HSX",
    "VNIndex",
    "VN",
    "",
    [
      ConPrice(name: 'LO', code: ""),
      ConPrice(name: 'ATO', code: "A"),
      ConPrice(name: 'ATC', code: "C"),
      ConPrice(name: 'MP', code: "M"),
    ],
    Container(
        height: 50,
        width: 200,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.white,
          ),
        ),
        child: PullDownButton(
          itemBuilder: (context) => [
            // PullDownMenuTitle(title: Text(LocaleKeys.language.tr())),
            // const PullDownMenuDivider(),
            PullDownMenuItem.selectable(
              title: 'LO',
              // textStyle: GlobalStyles.normalStyle,
              selected: select == 0 ? true : false,
              onTap: () async {
                select = 0;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'ATO',
              selected: select == 1 ? true : false,
              onTap: () async {
                select = 1;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'ATC',
              selected: select == 2 ? true : false,
              onTap: () async {
                select = 2;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'MP',
              selected: select == 3 ? true : false,
              onTap: () async {
                select = 3;
              },
            ),
            // SelectablePullDownMenuItem(
            //   title: 'PLO',
            //   textStyle: GlobalStyles.normalStyle,
            //   selected: select == 4 ? true : false,
            //   onTap: () async {
            //     select = 4;
            //   },
            // ),
            // // const PullDownMenuDivider(),
          ],
          position: PullDownMenuPosition.automatic,
          buttonBuilder: (context, showMenu) => CupertinoButton(
              onPressed: showMenu,
              padding: EdgeInsets.zero,
              child: Text(
                listMarketModel[0].orderType[select].name,
                style: GlobalStyles.normalStyle.copyWith(color: Colors.white),
              )),
        )),
  ),
  MarketModel(
    "V",
    "HSX",
    "VN30",
    "VN30",
    "",
    [
      ConPrice(name: 'LO', code: ""),
      ConPrice(name: 'ATO', code: "A"),
      ConPrice(name: 'ATC', code: "C"),
      ConPrice(name: 'MP', code: "M")
    ],
    Container(
        height: 50,
        width: 200,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.white,
          ),
        ),
        child: PullDownButton(
          itemBuilder: (context) => [
            // PullDownMenuTitle(title: Text(LocaleKeys.language.tr())),
            // const PullDownMenuDivider(),
            PullDownMenuItem.selectable(
              title: 'LO',
              selected: select == 0 ? true : false,
              onTap: () async {
                select = 0;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'ATO',
              selected: select == 1 ? true : false,
              onTap: () async {
                select = 1;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'ATC',
              selected: select == 2 ? true : false,
              onTap: () async {
                select = 2;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'MP',
              selected: select == 3 ? true : false,
              onTap: () async {
                select = 3;
              },
            ),
            // SelectablePullDownMenuItem(
            //   title: 'PLO',
            //   textStyle: GlobalStyles.normalStyle,
            //   selected: select == 4 ? true : false,
            //   onTap: () async {
            //     select = 4;
            //   },
            // ),
            // // const PullDownMenuDivider(),
          ],
          position: PullDownMenuPosition.automatic,
          buttonBuilder: (context, showMenu) => CupertinoButton(
              onPressed: showMenu,
              padding: EdgeInsets.zero,
              child: Text(
                listMarketModel[0].orderType[select].name,
                style: GlobalStyles.normalStyle.copyWith(color: Colors.white),
              )),
        )),
  ),
  MarketModel(
    "N",
    "HNX",
    "HNXIndex",
    "HNXIndex",
    "",
    [
      ConPrice(name: 'LO', code: ""),
      ConPrice(name: 'ATC', code: "C"),
      ConPrice(name: 'MTL', code: "M"),
      ConPrice(name: 'MOK', code: "O"),
      ConPrice(name: 'MAK', code: "K"),
      ConPrice(name: 'PLO', code: "P")
    ],
    Container(
        height: 50,
        width: 200,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.white,
          ),
        ),
        child: PullDownButton(
          itemBuilder: (context) => [
            // PullDownMenuTitle(title: Text(LocaleKeys.language.tr())),
            // const PullDownMenuDivider(),
            PullDownMenuItem.selectable(
              title: 'LO',
              selected: select == 0 ? true : false,
              onTap: () async {
                select = 0;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'ATC',
              selected: select == 1 ? true : false,
              onTap: () async {
                select = 1;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'MTL',
              selected: select == 2 ? true : false,
              onTap: () async {
                select = 2;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'MOK',
              selected: select == 3 ? true : false,
              onTap: () async {
                select = 3;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'MAK',
              selected: select == 4 ? true : false,
              onTap: () async {
                select = 4;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'PLO',
              selected: select == 5 ? true : false,
              onTap: () async {
                select = 5;
              },
            ),
            // const PullDownMenuDivider(),
          ],
          position: PullDownMenuPosition.automatic,
          buttonBuilder: (context, showMenu) => CupertinoButton(
              onPressed: showMenu,
              padding: EdgeInsets.zero,
              child: Text(
                listMarketModel[0].orderType[select].name,
                style: GlobalStyles.normalStyle.copyWith(color: Colors.white),
              )),
        )),
  ),
  MarketModel(
    "H",
    "HNX",
    "HNX30",
    "HNX30",
    "",
    [
      ConPrice(name: 'LO', code: ""),
      ConPrice(name: 'ATC', code: "C"),
      ConPrice(name: 'MTL', code: "M"),
      ConPrice(name: 'MOK', code: "O"),
      ConPrice(name: 'MAK', code: "K"),
      ConPrice(name: 'PLO', code: "P")
    ],
    Container(
        height: 50,
        width: 200,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.white,
          ),
        ),
        child: PullDownButton(
          itemBuilder: (context) => [
            // PullDownMenuTitle(title: Text(LocaleKeys.language.tr())),
            // const PullDownMenuDivider(),
            PullDownMenuItem.selectable(
              title: 'LO',
              selected: select == 0 ? true : false,
              onTap: () async {
                select = 0;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'ATC',
              selected: select == 1 ? true : false,
              onTap: () async {
                select = 1;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'MTL',
              selected: select == 2 ? true : false,
              onTap: () async {
                select = 2;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'MOK',
              selected: select == 3 ? true : false,
              onTap: () async {
                select = 3;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'MAK',
              selected: select == 4 ? true : false,
              onTap: () async {
                select = 4;
              },
            ),
            PullDownMenuItem.selectable(
              title: 'PLO',
              selected: select == 5 ? true : false,
              onTap: () async {
                select = 5;
              },
            ),
            // const PullDownMenuDivider(),
          ],
          position: PullDownMenuPosition.automatic,
          buttonBuilder: (context, showMenu) => CupertinoButton(
              onPressed: showMenu,
              padding: EdgeInsets.zero,
              child: Text(
                listMarketModel[0].orderType[select].name,
                style: GlobalStyles.normalStyle.copyWith(color: Colors.white),
              )),
        )),
  ),
  MarketModel(
    "U",
    "UPCOM",
    "UPCOMIndex",
    "HNXUpcomIndex",
    "",
    [ConPrice(name: 'LO', code: "")],
    Container(
        height: 50,
        width: 200,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.white,
          ),
        ),
        child: PullDownButton(
          itemBuilder: (context) => [
            // PullDownMenuTitle(title: Text(LocaleKeys.language.tr())),
            // const PullDownMenuDivider(),
            PullDownMenuItem.selectable(
              title: 'LO',
              selected: select == 0 ? true : false,
              onTap: () async {
                select = 0;
              },
            ),
            // const PullDownMenuDivider(),
          ],
          position: PullDownMenuPosition.automatic,
          buttonBuilder: (context, showMenu) => CupertinoButton(
              onPressed: showMenu,
              padding: EdgeInsets.zero,
              child: Text(
                listMarketModel[0].orderType[select].name,
                style: GlobalStyles.normalStyle.copyWith(color: Colors.white),
              )),
        )),
  )
];
MarketModel? searchMarketModelWithMarket(String code) {
  MarketModel? stockExchangeObligatory = listMarketModel[0];
  for (int i = 0; i < listMarketModel.length; i++) {
    if (listMarketModel[i].marketCode == code) {
      stockExchangeObligatory = listMarketModel[i];
    }
  }
  return stockExchangeObligatory;
}

int getStockWithName(String name) {
  int index = 0;
  listMarketModel[0];
  for (int i = 0; i < listMarketModel.length; i++) {
    if (listMarketModel[i].market == name) {
      index = i;
    }
  }
  return index;
}

String searchName(String code) {
  String name = code;
  for (int i = 0; i < listMarketModel.length; i++) {
    if (listMarketModel[i].marketCode == code) {
      name = listMarketModel[i].marketFullName;
    }
  }

  return name;
}

String searchNameWithMarket(String market) {
  String name = market;
  for (int i = 0; i < listMarketModel.length; i++) {
    if (listMarketModel[i].market == market) {
      name = listMarketModel[i].marketFullName;
    }
  }
  print("widget. " + name);
  return name;
}

MarketModel? serchWithMarket(String market) {
  for (int i = 0; i < listMarketModel.length; i++) {
    if (market == listMarketModel[i].market) {
      print("widget. " + listMarketModel[i].marketName);
      return listMarketModel[i];
    }
  }
  return null;
}
