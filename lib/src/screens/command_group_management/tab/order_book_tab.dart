import 'package:animated_size_and_fade/animated_size_and_fade.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/command_group_management/widget/autocomplete_textfiled_custom.dart';
import 'package:msvn/src/screens/command_group_management/widget/icon.dart';
import 'package:msvn/src/screens/command_group_management/widget/price.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/custombutton.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';
import 'package:shared/globals.dart' as globals;
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_bloc_public.dart';

import '../../statement_msvn/widget/textFielSearch.dart';

class OrderBookTab extends StatefulWidget {
  List<int> listCheck;
  SubAccountBloc subAccountBloc;
  MethodChannel channel;
  List<String> listStock;
  CGMOperationScreenBloc cgmOperationScreenBloc;
  OrderBookTab(
      {super.key,
      required this.listCheck,
      required this.subAccountBloc,
      required this.channel,
      required this.listStock,
      required this.cgmOperationScreenBloc});
  @override
  State<OrderBookTab> createState() => _ConditionOrderState();
}

class _ConditionOrderState extends State<OrderBookTab> {
  TextEditingController priceControler = TextEditingController();
  TextEditingController volControler = TextEditingController();
  DateTime fromD = DateTime.now();
  DateTime toD = DateTime.now();
  num ceilingPrice = 0;
  num floorPrice = 0;
  num priorClose = 0;
  num remainRoom = 0;
  num avgPrice = 0;
  int orderPrice = 0;
  int vol = 0;
  int indexSymbol = 0;
  String orderType = "GTC";
  GlobalKey<AutoCompleteTextFieldState<String>> key =
      GlobalKey<AutoCompleteTextFieldState<String>>();
  TextEditingController? controller;
  @override
  void initState() {
    // TODO: implement initState
    if (widget.listStock.length != 0) {
      // _getStockData(widget.listStock[indexSymbol]);
      controller =
          new TextEditingController(text: widget.listStock[indexSymbol]);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          // FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    //Số tiểu khoản
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Số tiểu khoản",
                          style: GlobalStyles2.normalStyle.copyWith(
                            fontWeight: FontWeight.w300,
                            color: Theme.of(context).primaryColorDark,
                            fontSize: textSize,
                          ),
                        ),
                        showSelectSubAccount(),
                      ],
                    ),

                    //Mã chứng khoán
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LocaleKeys.symbol.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                              fontWeight: FontWeight.w300,
                              color: Theme.of(context).primaryColorDark,
                              fontSize: textSize,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.only(
                                left: 15, right: 15, bottom: 5),
                            width: 180,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  width: 0.5,
                                  color: ColorConstants().blue1MBKE,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    if (indexSymbol > 0) {
                                      setState(() {
                                        indexSymbol -= 1;
                                      });
                                      _getStockData(
                                          widget.listStock[indexSymbol]);
                                    }
                                  },
                                  child: Icon(
                                    Icons.arrow_back_ios,
                                    color: Theme.of(context).primaryColorDark,
                                    size: 15,
                                  ),
                                ),
                                Expanded(child: _textFieldCustom()),
                                GestureDetector(
                                  onTap: () {
                                    if (indexSymbol <
                                        widget.listStock.length - 1) {
                                      setState(() {
                                        indexSymbol += 1;
                                      });

                                      _getStockData(
                                          widget.listStock[indexSymbol]);
                                    }
                                  },
                                  child: Icon(
                                    Icons.arrow_forward_ios,
                                    color: Theme.of(context).primaryColorDark,
                                    size: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    //Khớp lô chẵn
                    BlocListener<CGMOperationScreenBloc,
                        CGMOperationScreenState>(
                      bloc: widget.cgmOperationScreenBloc,
                      listener: (BuildContext context,
                          CGMOperationScreenState state) {
                        // if (state is CGMOperationScreenGetStockDataDone) {
                        //   setState(() {
                        //     PriceboardItemModel priceboardItemModel =
                        //         state.snapshotStockResponse.result![0];
                        //     ceilingPrice =
                        //         priceboardItemModel.ceilingPrice! / 1000;
                        //     floorPrice = priceboardItemModel.floorPrice! / 1000;
                        //     priorClose = priceboardItemModel.priorClose! / 1000;
                        //     remainRoom = priceboardItemModel.remainRoom! / 1000;
                        //     avgPrice = priceboardItemModel.avgPrice! / 1000;
                        //   });
                        //   widget.cgmOperationScreenBloc
                        //       .emit(CGMOperationScreenInitial());
                        // }
                      },
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                LocaleKeys.matched.tr(),
                                style: GlobalStyles2.normalStyle.copyWith(
                                  fontWeight: FontWeight.w300,
                                  color: Theme.of(context).primaryColorDark,
                                  fontSize: textSize,
                                ),
                                textAlign: TextAlign.left,
                              ),
                              Container(
                                width: 180,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: Text(
                                  "HSX",
                                  style: GlobalStyles2.normalStyle.copyWith(
                                    fontWeight: FontWeight.w300,
                                    color: Theme.of(context).primaryColorDark,
                                    fontSize: textSize,
                                  ),
                                  textAlign: TextAlign.left,
                                ),
                              ),
                            ],
                          ),
                          //
                          const SizedBox(
                            height: 5,
                          ),
                          //Price
                          PriceData(
                              realPrice: floorPrice,
                              percent: 1.2,
                              t: ceilingPrice,
                              s: floorPrice,
                              tc: 16.5,
                              tb: avgPrice,
                              sellVolume: 10000,
                              price: 11.25),
                        ],
                      ),
                    ),

                    //Loại lệnh
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            LocaleKeys.order_Type.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                              color: Theme.of(context).primaryColorDark,
                              fontSize: textSize,
                              fontWeight: FontWeight.w300,
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ),
                        showOrderType(),
                      ],
                    ),
                    //
                    conditionWidget(),
                    //Loại lệnh
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            LocaleKeys.command_group.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                              color: Theme.of(context).primaryColorDark,
                              fontSize: textSize,
                              fontWeight: FontWeight.w300,
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ),
                        showOrderGroup(),
                      ],
                    ),
                    //Hiệu lực
                    SizedBox(
                      height: 15,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            LocaleKeys.TOTAL.tr(),
                            style: GlobalStyles2.normalStyle.copyWith(
                              color: Theme.of(context).primaryColorDark,
                              fontSize: appBarSize,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            1515511515.convertNumberUS(),
                            style: GlobalStyles2.normalStyle.copyWith(
                              color: Theme.of(context).primaryColorDark,
                              fontSize: appBarSize,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ),
                      ],
                    ),

                    //Button
                  ],
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: ColorConstants().mainColor,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(
                  width: 3,
                ),
                Text(
                  "HSX, Sẵn sàng nhận lệnh",
                  style: GlobalStyles2.normalStyle.copyWith(
                    color: ColorConstants().mainColor,
                    fontSize: textSize,
                    fontWeight: FontWeight.w300,
                  ),
                  textAlign: TextAlign.left,
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 26),
              child: CustomButton(
                title: widget.listCheck.length == 1
                    ? LocaleKeys.repair_buy.tr()
                    : LocaleKeys.add_to_command_group.tr(),
                function: () {
                  // showDialog(
                  //   context: context,
                  //   builder: (context) {
                  //     return ConfirmConditionOrder(
                  //       typeOrder: orderType,
                  //     );
                  //   },
                  // );
                },
                color: widget.listCheck.length == 1
                    ? ColorConstants().yellow7MBKE
                    : ColorConstants().green1MBKE,
              ),
            )
          ],
        ),
      ),
    );
  }

  _getStockData(String stock) {
    setState(() {
      indexSymbol = _getIndexStock(stock);
      controller!.text = stock;
    });
    // widget.cgmOperationScreenBloc
    //     .add(CGMOperationScreenEventGetStockData(stockName: stock));
  }

  Widget _textFieldCustom() {
    return AutoCompleteTextField<String>(
      unFocusOnItemSubmitted: true,
      onFocusChanged: (check) {
        // widget.placeOrderBloc.add(PlaceOrderGetStart());
      },
      style: GlobalStyles.normalStyle.copyWith(
        color: Theme.of(context).primaryColorDark,
      ),
      inputFormatters: [
        UpperCaseTextFormatter(),
      ],
      decoration: InputDecoration(),
      clearOnSubmit: false,
      textSubmitted: (item) {
       
        _getStockData(item);
      },
      controller: controller,
      cursorColor: Theme.of(context).primaryColorDark,
      itemSubmitted: (item) {
        _getStockData(item);
      },
      key: key,
      suggestions: widget.listStock,
      itemBuilder: (context, suggestion) => Container(
        color: Color.fromARGB(211, 32, 32, 32),
        // color: Colors.black,
        child: Padding(
            child: Center(
                child: AutoSizeText(
              suggestion,
              maxFontSize: 20,
              minFontSize: 16,
              style: GlobalStyles.boldStyle,
            )),
            padding: EdgeInsets.all(8.0)),
      ),
      itemSorter: (a, b) {
        if (a == b)
          return 1;
        else
          return 0;
      },
      itemFilter: (suggestion, input) =>
          suggestion.toLowerCase().startsWith(input.toLowerCase()),
    );
  }

  Container gtcOrder() {
    return Container(
      child: Column(children: [
        //Giá đặt lệnh
        BuildConditionRow(
            numAdd: 1000,
            initialValue: 10000,
            padding: EdgeInsets.symmetric(vertical: 7),
            title: LocaleKeys.price.tr(),
            onChange: (value) {
              setState(() {
                orderPrice = value;
              });
            },
            minusFunction: (value) {
              setState(() {
                orderPrice = value;
              });
            },
            plusFunction: (value) {
              setState(() {
                orderPrice = value;
              });
            }),
        //Khối lượng
        BuildConditionRow(
            numAdd: 100,
            title: LocaleKeys.volume.tr(),
            onChange: (value) {
              setState(() {
                vol = value;
              });
            },
            minusFunction: (value) {
              setState(() {
                vol = value;
              });
            },
            plusFunction: (value) {
              setState(() {
                vol = value;
              });
            }),
      ]),
    );
  }

  Widget showSelectSubAccount() {
    List<String> listsubAccount = [];
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Container(
        child: BlocBuilder<SubAccountBloc, SubAccountState>(
          bloc: widget.subAccountBloc,
          builder: (context, state) {
            if (state is SubAccount) {
              listsubAccount = state.subAccount;
              return PullDownButton(
                onCanceled: () {},
                itemBuilder: (context) => [
                  for (int i = 0; i < listsubAccount.length; i++)
                    BuildPullDownMenuItem(
                      showBorder: i < listsubAccount.length - 1 ? true : false,
                      selected: listsubAccount[i].trim() == accountNo.trim()
                          ? true
                          : false,
                      onTap: () async {
                        setState(() {
                          accountNo = listsubAccount[i].trim();
                        });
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
                    // padding: const EdgeInsets.only(bottom: 5),
                    width: 180,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 0.5,
                          color: ColorConstants().blue1MBKE,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          accountNo,
                          style: GlobalStyles2.normalStyle.copyWith(
                              color: Theme.of(context).primaryColorDark,
                              fontSize: titleSize,
                              fontWeight: FontWeight.w500),
                        ),
                        SizedBox(
                          width: 12,
                        ),
                        Icon(
                          Icons.arrow_drop_down,
                          color: Theme.of(context).primaryColorDark,
                          size: 30,
                        )
                      ],
                    ),
                  ),
                ),
              );
            } else {
              return Container();
            }
          },
        ),
      ),
    );

    return Container(
      child: PullDownButton(
        onCanceled: () {},
        itemBuilder: (context) => [
          for (int i = 0; i < listsubAccount.length; i++)
            BuildPullDownMenuItem(
              showBorder: i < listsubAccount.length - 1 ? true : false,
              selected:
                  listsubAccount[i].trim() == accountNo.trim() ? true : false,
              onTap: () async {
                setState(() {
                  accountNo = listsubAccount[i].trim();
                });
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
            // padding: const EdgeInsets.only(bottom: 5),
            width: 180,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 0.5,
                  color: ColorConstants().blue1MBKE,
                ),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  accountNo,
                  style: GlobalStyles2.normalStyle.copyWith(
                      color: Theme.of(context).primaryColorDark,
                      fontSize: titleSize,
                      fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  width: 12,
                ),
                Icon(
                  Icons.arrow_drop_down,
                  color: Theme.of(context).primaryColorDark,
                  size: 30,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Container showOrderType() {
    List<String> listOrderType = ["GTC", "STO", "SEO", "SO"];
    return Container(
      child: PullDownButton(
        onCanceled: () {},
        itemBuilder: (context) => [
          for (int i = 0; i < listOrderType.length; i++)
            BuildPullDownMenuItem(
              showBorder: i < listOrderType.length - 1 ? true : false,
              selected: listOrderType[i] == orderPrice ? true : false,
              onTap: () async {
                setState(() {
                  orderType = listOrderType[i];
                });
              },
              title: listOrderType[i],
            ),
        ],
        position: PullDownMenuPosition.automatic,
        buttonBuilder: (context, showMenu) => CupertinoButton(
          onPressed: () {
            showMenu();
          },
          padding: EdgeInsets.zero,
          child: Container(
            padding: const EdgeInsets.only(left: 15, right: 10),
            width: 180,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 0.5,
                  color: ColorConstants().blue1MBKE,
                ),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  orderType,
                  style: GlobalStyles2.normalStyle.copyWith(
                      color: Theme.of(context).primaryColorDark,
                      fontSize: titleSize,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(
                  width: 45,
                ),
                Icon(
                  Icons.arrow_drop_down,
                  color: Theme.of(context).primaryColorDark,
                  size: 30,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Container showOrderGroup() {
    List<String> listOrderType = ["GTC", "STO", "SEO", "SO"];
    return Container(
      child: PullDownButton(
        onCanceled: () {},
        itemBuilder: (context) => [
          for (int i = 0; i < listOrderType.length; i++)
            BuildPullDownMenuItem(
              showBorder: i < listOrderType.length - 1 ? true : false,
              selected: listOrderType[i] == orderPrice ? true : false,
              onTap: () async {
                setState(() {
                  orderType = listOrderType[i];
                });
              },
              title: listOrderType[i],
            ),
        ],
        position: PullDownMenuPosition.automatic,
        buttonBuilder: (context, showMenu) => CupertinoButton(
          onPressed: () {
            showMenu();
          },
          padding: EdgeInsets.zero,
          child: Container(
            padding: const EdgeInsets.only(left: 15, right: 10),
            width: 180,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 0.5,
                  color: ColorConstants().blue1MBKE,
                ),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  orderType,
                  style: GlobalStyles2.normalStyle.copyWith(
                      color: Theme.of(context).primaryColorDark,
                      fontSize: titleSize,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(
                  width: 45,
                ),
                Icon(
                  Icons.arrow_drop_down,
                  color: Theme.of(context).primaryColorDark,
                  size: 30,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  int _getIndexStock(String text) {
    for (int i = 0; i < widget.listStock.length; i++) {
      if (widget.listStock[i] == text) {
        return i;
      }
    }
    return indexSymbol;
  }

  Widget conditionWidget() {
    return AnimatedSizeAndFade(
        fadeDuration: const Duration(milliseconds: 500),
        sizeDuration: const Duration(milliseconds: 500),
        child: gtcOrder());
  }
}
