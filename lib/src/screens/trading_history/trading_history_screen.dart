import 'dart:async';
import 'dart:convert';

import 'package:animated_size_and_fade/animated_size_and_fade.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/trading_history/widget/build_filter_trading_history.dart';
import 'package:msvn/src/widgets/build_row.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:provider/provider.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:shared/globals.dart' as globals;
import 'package:shared/modules/language/bloc/language/language_event.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_event.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_state.dart';
import 'package:shared/modules/trading_history/model/trading_history_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TradingHistoryScreen extends StatefulWidget {
  @override
  State<TradingHistoryScreen> createState() => _TradingHistoryScreenState();
}

class _TradingHistoryScreenState extends State<TradingHistoryScreen> {
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  late MethodChannel _channel;
  late LanguageBloc languageBloc;
  TradingHistoryBloc tradingHistoryBloc = TradingHistoryBloc();
  List<TradingHistoryModel> data = [];
  List<TradingHistoryModel> showList = [];
  int clickPosition = -1;
  bool isLoad = false;
  bool isCounter = true;
  double counter = 0;
  bool isFromMenu = true;
  double rate = 0;
  TextEditingController textController = TextEditingController();

  void initialScreen() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();

    setState(() {
      globals.sessionID = pref.getString('sessionID') ?? "";
      globals.accountNo = selectAccout;
      globals.customerId = pref.getString('userId') ?? "";
      globals.linkURL =
          pref.getString("linkURL") ?? "https://apiapp.yuanta.com.vn/api";

      globals.langId = context.locale.languageCode == "vi" ? "1" : "2";
      textController.text = "";
      globals.listSubAccount = [];
      globals.tradingType = "";
      globals.indexTradingType = -2;
      globals.toDateTradingHistory = DateTime.now();
      globals.fromDateTradingHistory = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
    });
  }

  void searchList() {
    String key = textController.text.toString().toLowerCase();
    setState(() {
      clickPosition = -1;
      showList = [];
      showList =
          data.where((element) => element.symbol!.contains(key)).toList();
      counter = 0;
      rate = 0;
      double totalBuyPriceValue = 0;
      for (var element in showList) {
        counter += element.gainLoss!;

        totalBuyPriceValue += element.costValue!;
      }
      if (counter != 0) {
        rate = (counter / totalBuyPriceValue) * 100;
      }
    });
  }

  void _onRefresh() async {
    tradingHistoryBloc.emit(TradingHistoryInitial());
    tradingHistoryBloc.add(GetTradingHistory(tradeType: globals.tradingType));
    Timer.periodic(Duration(milliseconds: 150), (timer) {
      if (tradingHistoryBloc.state is TradingHistoryInitial) {
      } else {
        timer.cancel();
        searchList();
        _refreshController.refreshCompleted();
      }
    });
  }

  @override
  void initState() {
    initialScreen();
    super.initState();
    languageBloc = LanguageBlocController().languageBloc;
    tradingHistoryBloc.emit(TradingHistoryInitial());
    tradingHistoryBloc.add(GetTradingHistory(tradeType: globals.tradingType));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: Column(
          children: [
            //Appbar
            SafeArea(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.only(left: 18, right: 16),
                    width: double.infinity,
                    height: 40,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 0.3,
                          color: Theme.of(context).hintColor,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        globals.isIpad
                            ? Container()
                            : Padding(
                                padding: const EdgeInsets.only(right: 5),
                                child: GestureDetector(
                                  onTap: (() {
                                    Navigator.pop(context);
                                  }),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.arrow_back_ios,
                                        size: appBarSize + 2,
                                        color: ColorConstants().mainColor,
                                      ),
                                      Text(
                                        LocaleKeys.Extend.tr(),
                                        style: GlobalStyles2.normalStyle
                                            .copyWith(
                                                color:
                                                    ColorConstants().mainColor,
                                                fontSize: appBarSize),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                        Text(
                          LocaleKeys.Trading_history.tr(),
                          style: GlobalStyles2.boldStyle.copyWith(
                              color: Theme.of(context).primaryColorDark,
                              fontSize: 19,
                              fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          width: GetSize().getWidth(context) / 4,
                          child: ChangeAccout(
                            spaceBetween: false,
                            onChange: ((i) {
                              setState(() {
                                globals.accountNo =
                                    subAccoutList[i].accountNo.toString();
                              });
                            }),
                            showMenuButton: () {
                              // orderBookBloc.emit(OrderBookInitial());
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ), //BODY
            const SizedBox(
              height: 20,
            ),
            //
            BlocListener<TradingHistoryBloc, TradingHistoryState>(
              bloc: tradingHistoryBloc,
              listener: (context, state) {
                if (state is TradingHistoryInitial) {
                  setState(() {
                    isLoad = true;
                    counter = 0;
                    rate = 0;
                  });
                } else {
                  setState(() {
                    isLoad = false;
                  });
                  if (state is TradingHistoryData) {
                    setState(() {
                      data = state.data;
                      showList = state.data;
                    });
                    searchList();
                  } else if (state is TradingHistoryError) {
                    setState(() {
                      data = [];
                      showList = [];
                    });
                  }
                }
              },
              child: Container(),
            ),
            // Search Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //Search
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                          color: Theme.of(context).shadowColor,
                          borderRadius: BorderRadius.circular(14)),
                      child: TextField(
                        onChanged: (value) {
                          searchList();
                        },
                        onEditingComplete: () {
                          FocusManager.instance.primaryFocus?.unfocus();
                          searchList();
                        },
                        style: GlobalStyles2.normalStyle.copyWith(
                          color: Theme.of(context).primaryColorDark,
                          fontSize: titleSize,
                        ),
                        controller: textController,
                        cursorColor: Theme.of(context).primaryColorDark,
                        decoration: InputDecoration(
                          labelStyle: GlobalStyles2.normalStyle.copyWith(
                            fontSize: textSize,
                            color: Theme.of(context).primaryColorDark,
                          ),
                          hintText: LocaleKeys.searchIdStock.tr(),
                          hintStyle: GlobalStyles2.normalStyle.copyWith(
                            color: ColorConstants().grey1IDP,
                            fontSize: titleSize,
                          ),
                          border: InputBorder.none,
                          icon: GestureDetector(
                            onTap: () {
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                            child: SvgPicture.asset(
                              'assets/images/svg/search.svg',
                              color: ColorConstants().grey1IDP,
                            ),
                          ),
                          // suffixIcon: SvgPicture.asset(
                          //   'assets/images/svg/microphone.svg',
                          //   color: ColorConstants().grey1IDP,
                          // ),
                          suffixIconConstraints: const BoxConstraints(
                            maxHeight: 16,
                            maxWidth: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                  //
                  const SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      showDialog(
                        context: context,
                        builder: (context) => BuildFilterTradingHistory(),
                      ).then((value) {
                        print(value);
                        setState(() {});
                        if (value[0] == 1) {
                          globals.tradingType = value[1];
                          tradingHistoryBloc.emit(TradingHistoryInitial());
                          tradingHistoryBloc.add(GetTradingHistory(
                              tradeType: value[1].toString()));
                        }
                      });
                    },
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 15),
                      decoration: BoxDecoration(
                        color: Theme.of(context).shadowColor,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              "assets/images/svg/filter_icon.svg",
                              color: ColorConstants().mainColor,
                            ),
                            Text(
                              LocaleKeys.Filter.tr(),
                              style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().mainColor,
                                fontSize: 15,
                              ),
                            )
                          ]),
                    ),
                  ),
                ],
              ),
            ),
            //
            const SizedBox(
              height: 20,
            ),
            // Tổng lãi/lỗ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        LocaleKeys.Total_profit_loss.tr(),
                        style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          fontWeight: FontWeight.w300,
                          color: ColorConstants().mainColor,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isCounter
                              ? "${counter > 0 ? "+" : counter < 0 ? "-" : ""} ${processNumber(counter.toString().replaceAll("-", ""))}"
                              : "${rate == 0 ? 0 : rate.toStringAsFixed(2)}%",
                          style: GlobalStyles2.boldStyle.copyWith(
                            fontSize: appBarSize + 5,
                            color: counter > 0
                                ? ColorConstants().green1MBKE
                                : counter < 0
                                    ? ColorConstants().red3MBKE
                                    : Theme.of(context).primaryColorDark,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isCounter = !isCounter;
                            });
                          },
                          child: Row(
                            children: [
                              Icon(
                                Icons.arrow_left,
                                size: appBarSize + 2,
                                color: Theme.of(context).primaryColorDark,
                              ),
                              SizedBox(
                                width: 25,
                                child: Text(
                                  isCounter ? "+/-" : "%",
                                  style: GlobalStyles2.boldStyle.copyWith(
                                    fontSize: titleSize,
                                    color: Theme.of(context).primaryColorDark,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Icon(
                                Icons.arrow_right,
                                size: appBarSize + 2,
                                color: Theme.of(context).primaryColorDark,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            //
            const SizedBox(
              height: 20,
            ),
            //DATA
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: SmartRefresher(
                  enablePullDown: true,
                  enablePullUp: false,
                  controller: _refreshController,
                  onRefresh: _onRefresh,
                  child: isLoad
                      ? const LoadIcon()
                      : showList.length == 0
                          ? Align(
                              alignment: Alignment.topCenter,
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Text(
                                  LocaleKeys.No_data_to_display.tr(),
                                  style: TextStyle(fontSize: 15),
                                ),
                              ),
                            )
                          : SingleChildScrollView(
                              child: Column(
                                children: [
                                  for (int i = showList.length - 1; i >= 0; i--)
                                    i == 0
                                        ? GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                clickPosition =
                                                    clickPosition == i ? -1 : i;
                                              });
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border(
                                                  bottom: BorderSide(
                                                    width: 0.5,
                                                    color: ColorConstants()
                                                        .blue1MBKE,
                                                  ),
                                                ),
                                              ),
                                              child: Column(
                                                children: [
                                                  _renderWidget1(showList[i]),
                                                  AnimatedSizeAndFade(
                                                    fadeDuration:
                                                        const Duration(
                                                            milliseconds: 400),
                                                    sizeDuration:
                                                        const Duration(
                                                            milliseconds: 400),
                                                    child: i != clickPosition
                                                        ? Container()
                                                        : showList[i]
                                                                    .tradingType ==
                                                                "B"
                                                            ? _renderWidget2(
                                                                showList[i])
                                                            : _renderWidget3(
                                                                showList[i]),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                        : GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                clickPosition =
                                                    clickPosition == i ? -1 : i;
                                              });
                                            },
                                            child: Column(
                                              children: [
                                                _renderWidget1(showList[i]),
                                                AnimatedSizeAndFade(
                                                  fadeDuration: const Duration(
                                                      milliseconds: 400),
                                                  sizeDuration: const Duration(
                                                      milliseconds: 400),
                                                  child: i != clickPosition
                                                      ? Container()
                                                      : showList[i]
                                                                  .tradingType ==
                                                              "B"
                                                          ? _renderWidget2(
                                                              showList[i])
                                                          : _renderWidget3(
                                                              showList[i]),
                                                ),
                                              ],
                                            ),
                                          ),
                                ],
                              ),
                            ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget showSelectSubAccount() {
    List<String> listsubAccount = globals.listSubAccount;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: PullDownButton(
        onCanceled: () {},
        itemBuilder: (context) => [
          for (int i = 0; i < listsubAccount.length; i++)
            BuildPullDownMenuItem(
              showBorder: i < listsubAccount.length - 1 ? true : false,
              selected: listsubAccount[i].trim() == globals.accountNo.trim()
                  ? true
                  : false,
              onTap: () async {
                _channel.invokeMethod<void>("changeAccount", listsubAccount[i]);
                setState(() {
                  globals.accountNo = listsubAccount[i].trim();
                });
                tradingHistoryBloc.emit(TradingHistoryInitial());
                tradingHistoryBloc
                    .add(GetTradingHistory(tradeType: globals.tradingType));
              },
              title: listsubAccount[i],
            ),
        ],
        position: PullDownMenuPosition.automatic,
        buttonBuilder: (context, showMenu) => CupertinoButton(
          onPressed: () {
            showMenu();
          },
          padding: EdgeInsets.zero,
          child: Container(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  globals.accountNo,
                  style: GlobalStyles2.normalStyle.copyWith(
                    color: ColorConstants().mainColor,
                    fontSize: 17,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: ColorConstants().mainColor,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _renderWidget1(TradingHistoryModel item) {
    return Container(
      key: Key('first'),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            width: 0.5,
            color: ColorConstants().mainColor,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Column(
        children: [
          //ROW 1
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    item.symbol!.toUpperCase(),
                    style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: appBarSize,
                      color: Theme.of(context).primaryColorDark,
                      // fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    item.tradingType == "B"
                        ? LocaleKeys.Buy.tr()
                        : LocaleKeys.Sell.tr(),
                    style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: appBarSize,
                      color: item.tradingType == "B"
                          ? ColorConstants.green1MBKED
                          : ColorConstants().red3MBKE,
                      // fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "${LocaleKeys.Profit_loss.tr()}:",
                      style: GlobalStyles2.normalStyle.copyWith(
                        color: ColorConstants().grey14MBKE,
                        fontWeight: FontWeight.w300,
                        fontSize: textSize,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                child: Text(
                  "${item.gainLoss! > 0 ? "+" : item.gainLoss! < 0 ? "-" : ""} ${isCounter ? processNumber(item.gainLoss.toString().replaceAll("-", "")) : item.percent.toString().replaceAll("-", "")}${isCounter ? "" : "%"}",
                  style: GlobalStyles2.normalStyle.copyWith(
                    color: item.gainLoss! > 0
                        ? ColorConstants().green1MBKE
                        : item.gainLoss! < 0
                            ? ColorConstants().red3MBKE
                            : Theme.of(context).primaryColorDark,
                    fontSize: textSize,
                  ),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          //ROW 2
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 100,
                child: Row(
                  children: [
                    Text(
                      convertDate(item.tradeDate!),
                      style: GlobalStyles2.normalStyle.copyWith(
                        fontSize: textSize,
                        color: ColorConstants().grey14MBKE,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "${LocaleKeys.vol.tr()}:",
                      style: GlobalStyles2.normalStyle.copyWith(
                        color: ColorConstants().grey14MBKE,
                        fontWeight: FontWeight.w300,
                        fontSize: textSize,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                child: Text(
                  processNumber(item.volume.toString()),
                  style: GlobalStyles2.normalStyle.copyWith(
                    color: Theme.of(context).primaryColorDark,
                    fontSize: textSize,
                    fontWeight: FontWeight.w300,
                  ),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _renderWidget2(TradingHistoryModel item) {
    return Container(
      key: Key('second'),
      child: Column(
        children: [
          //ROW 3
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: BuildRow(
              title: LocaleKeys.Price.tr(),
              text: roundDouble((item.buyPrice! / 1000), 2).toString(),
            ),
          ),
          //ROW 4
          BuildRow(
            title: LocaleKeys.Buy_Value.tr(),
            text: processNumber(item.buyPriceValue.toString()),
          ),
          //ROW 5
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: LocaleKeys.Fee_and_Tax.tr(),
              text: processNumber(item.fee!.toString()),
            ),
          ),

          //ROW 6
          BuildRow(
            title: LocaleKeys.Average_cost_of_capital.tr(),
            text: roundDouble((item.averageBuyPrice! / 1000), 2).toString(),
          ),

          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }

  Widget _renderWidget3(TradingHistoryModel item) {
    return Container(
      key: Key('second'),
      child: Column(
        children: [
          //ROW 3
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: BuildRow(
              title: LocaleKeys.Price_Sell.tr(),
              text: roundDouble((item.sellPrice! / 1000), 2).toString(),
            ),
          ),
          //ROW 4
          BuildRow(
            title: LocaleKeys.Sell_Value.tr(),
            text: processNumber(item.sellPriceValue.toString()),
          ),
          //ROW 5
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: BuildRow(
              title: LocaleKeys.Fee_and_Tax.tr(),
              text: processNumber(item.fee!.toString()),
            ),
          ),

          //ROW 6
          BuildRow(
            title: LocaleKeys.Capital_Value.tr(),
            text: processNumber(item.buyPriceValue.toString()),
          ),
          //ROW 7
          Padding(
            padding: const EdgeInsets.only(
              top: 5,
              bottom: 10,
            ),
            child: BuildRow(
              title: LocaleKeys.Average_cost_of_capital.tr(),
              text: roundDouble((item.averageBuyPrice! / 1000), 2).toString(),
            ),
          ),
        ],
      ),
    );
  }
}
