import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/price_register.dart';
import 'package:msvn/src/screens/price_register/widget/price_register_dialog.dart';
import 'package:msvn/src/screens/price_register/widget/textfiel_search.dart';
import 'package:msvn/src/screens/stock_exchange/widget/custom_text.dart';
import 'package:msvn/src/widgets/dialog/dialog_noti_close.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/modules/index_getIndex/bloc/index_getIndexes/index_getIndexes_bloc_public.dart';
import 'package:shared/modules/index_getIndex/model/index_getIndexes.dart';
import 'package:shared/modules/place_order/bloc/place_order/place_order_event.dart';
import 'package:shared/modules/place_order/model/stock_information_model.dart';
import 'package:shared/modules/priceboard/models/snapshot_stock_response.dart';
import 'package:msvn/src/widgets/error_alert.dart';

class NotificationPriceRegister extends StatefulWidget {
  String accountNo;
  PlaceOrderBloc placeOrderBloc;
  StockInformationResponse? stockInformationResponse;
  PriceboardItemModel? priceboardItemModel;
  IndexGetIndexesBloc indexesBloc;
  String stockSymbol;

  NotificationPriceRegister(
      {super.key,
      required this.accountNo,
      required this.placeOrderBloc,
      required this.stockSymbol,
      required this.stockInformationResponse,
      required this.priceboardItemModel,
      required this.indexesBloc});

  @override
  State<NotificationPriceRegister> createState() =>
      _NotificationPriceRegisterState();
}

DateTime fromDate = DateTime.now();
DateTime toDate = DateTime(
    DateTime.now().year, DateTime.now().month, DateTime.now().day + 30);
DateTime initialFromDate =
    DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day - 1);
DateTime initialToDate = DateTime.now();

int selectstockAlerts = 0;
int selectPrice = 0;
int selectVolume = 0;
//notifyType == Cảnh báo chỉ số
int selectIndex = 0;
int selectPriceIndex = 0;
int selectVolumeIndex = 0;
bool notifyType = true;
List<Stock> lstStock = [];

String? stockSymbol;
double price = 0;
double priceRegister = 0;

double totalValueIndex = 0.0;
double totalShareIndex = 0.0;

double? lastChangeValue;
double? lastChange;
double? lastChangePercent;
double? highChangeValue;
double? highChange;
double? highChangePercent;
double? lowChangeValue;
double? lowChange;
double? lowChangePercent;

class _NotificationPriceRegisterState extends State<NotificationPriceRegister> {
  late PriceRegisterBloc priceRegisterBloc;

  TextEditingController textEditingController = new TextEditingController();
  TextEditingController textEditingVolumeController =
      new TextEditingController();
  TextEditingController textStockController = new TextEditingController();

  List<PullDownMenuItem> listStockAlertsItem = [];
  List<PullDownMenuItem> listPriceItem = [];
  List<PullDownMenuItem> listVolumeItem = [];
  //notifyType == Cảnh báo chỉ số
  List<PullDownMenuItem> listIndexItem = [];
  List<PullDownMenuItem> listPriceIndexItem = [];
  List<PullDownMenuItem> listVolumeIndexItem = [];
  List subStockAlertsType = [StockAlertsType.STOCK, StockAlertsType.MARKET];
  List subPriceType = [PriceType.HIGHPRICE, PriceType.LOWPRICE];
  List subVolumeType = [VolumeType.BIG, VolumeType.SMALL];
  //notifyType == Cảnh báo chỉ số
  List subIndexType = [
    MarketIndexType.VN30,
    MarketIndexType.HNX,
    MarketIndexType.UPCOM,
    MarketIndexType.VN
  ];
  List subPriceIndexType = [
    MarketPriceIndexType.HIGHVOLUME,
    MarketPriceIndexType.LOWVOLUME
  ];
  List subVolumeIndexType = [
    MarketVolumeIndexType.BIG,
    MarketVolumeIndexType.SMALL
  ];
  bool iShow = false;
  bool iShowPrice = false;
  bool iShowVolume = false;
  //notifyType == Cảnh báo chỉ số
  bool iShowIndex = false;
  bool iShowPriceIndex = false;
  bool iShowVolumeIndex = false;
  bool _disable = false;
  bool spaceBetween = false;

  @override
  void initState() {
    priceRegisterBloc = PriceRegisterController().priceRegisterrBloc;
    priceRegisterBloc.emit(PriceRegisterInitial());

    stockAlertsItem();
    priceItem();
    volumeItem();
    indexItem();
    priceIndexItem();
    volumeIndexItem();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
      padding: EdgeInsets.all(5),
      child: ListView(
        children: [
          widgetStockAlerts(
              sub: subStockAlertsType,
              list: listStockAlertsItem,
              select: selectstockAlerts,
              type: "S"),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // widgetTypeIndex(),
              notifyType == true
                  ? Container(
                      width: GetSize().getWidth(context) / 2.5,
                      height: 35,
                      padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                      decoration: BoxDecoration(
                        border: Border(
                            bottom: BorderSide(
                          width: 0.5,
                          color: ColorConstants.grey1MBKED,
                        )),
                      ),
                      child: TextFieldSearch(
                        placeOrderBloc: widget.placeOrderBloc,
                        stockSymbol: widget.stockSymbol,
                        itemSubmitted: (String item) {
                          setState(() {
                            stockSymbol = item;
                          });
                          widget.placeOrderBloc.add(PlaceOrderGetAll(
                              symbol: item,
                              // accountNo: subAccoutList[selectPartTime].accountNo!,
                              accountNo: widget.accountNo,
                              price: price));
                        },
                      ),
                    )
                  : widgetTypeIndex(),
              // : TextTypeIndex(),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AutoSizeText(
                        "KL",
                        minFontSize: 16,
                        maxFontSize: 18,
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                      notifyType
                          ? CustomTextStockExchange(
                              text: widget.stockInformationResponse == null ||
                                      widget.stockInformationResponse!.result ==
                                          null
                                  ? "-"
                                  : widget
                                      .stockInformationResponse!.result!.total!
                                      .kMBGenerator()
                                      .toString(),
                              style:
                                  GlobalStyles.boldStyle.copyWith(fontSize: 18),
                            )
                          : AutoSizeText(
                              totalShareIndex.kMBGenerator(),
                              // lstStock[selectIndex].totalValue!.kMBGenerator(),
                              minFontSize: 16,
                              maxFontSize: 18,
                            )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AutoSizeText(
                        "GT",
                        minFontSize: 16,
                        maxFontSize: 18,
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                      notifyType
                          // ? AutoSizeText(
                          //   "456.35 tỷ",
                          //   minFontSize: 16,
                          //   maxFontSize: 18,
                          // )
                          ? CustomTextStockExchange(
                              text: widget.stockInformationResponse == null ||
                                      widget.stockInformationResponse!.result ==
                                          null
                                  ? "-"
                                  : widget.stockInformationResponse!.result!
                                      .totalShares!
                                      .kMBGenerator()
                                      .toString(),
                              style:
                                  GlobalStyles.boldStyle.copyWith(fontSize: 18),
                            )
                          : AutoSizeText(
                              totalValueIndex.kMBGenerator(),
                              // lstStock[selectIndex].totalShare!.kMBGenerator(),
                              minFontSize: 16,
                              maxFontSize: 18,
                            )
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 15,
          ),
          priceTable(),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(
                Icons.settings,
                color: ColorConstants().yellow2MBKE,
              ),
              const SizedBox(
                width: 10,
              ),
              AutoSizeText(
                "Thiết lập tiêu chí",
                minFontSize: 16,
                maxFontSize: 18,
                style: GlobalStyles.normalStyle
                    .copyWith(color: ColorConstants().yellow2MBKE),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          conditionSetup(),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(
                Icons.calendar_month,
                color: ColorConstants().yellow2MBKE,
              ),
              const SizedBox(
                width: 10,
              ),
              AutoSizeText(
                "Hiệu lực",
                minFontSize: 16,
                maxFontSize: 18,
                style: GlobalStyles.normalStyle
                    .copyWith(color: ColorConstants().yellow2MBKE),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          widgetEffect(),
          Align(
            heightFactor: 5,
            alignment: Alignment.bottomCenter,
            child: BlocListener<PriceRegisterBloc, PriceRegisterState>(
              bloc: priceRegisterBloc,
              listener: (BuildContext context, PriceRegisterState state) {
                if (state is PriceRegisterDone) {
                  dialogConfirm("Thiết lập cảnh báo thành công");
                  priceRegisterBloc.emit(PriceRegisterInitial());
                } else if (state is PriceRegisterError) {
                  showDialog(
                      context: context,
                      builder: (context) => ErrorAlert(
                            title: state.message.toString(),
                          ));
                  priceRegisterBloc.emit(PriceRegisterInitial());
                }
              },
              child: GestureDetector(
                onTap: () {
                  if (fromDate.compareTo(toDate) > 0) {
                    showErrorAlert(
                      context,
                      LocaleKeys.ECI251.tr(),
                    );
                  } else {
                    if (fromDate.compareTo(initialFromDate) <= 0) {
                      showErrorAlert(
                        context,
                        LocaleKeys.ECI249.tr(),
                      );
                    } else {
                      setState(() {
                        try {
                          priceRegister =
                              double.parse(textEditingController.text);
                        } catch (e) {
                          priceRegister = 0.0;
                        }
                      });
                      showDialogPriceRegister(
                        context,
                        stockSymbol,
                        selectPrice,
                        selectVolume,
                        priceRegister,
                        (notyfy) {
                          priceRegisterBloc.add(PriceRegisterRequest(
                              effectiveFromDate:
                                  DateFormat('yyyyMMdd').format(fromDate),
                              effectiveToDate:
                                  DateFormat('yyyyMMdd').format(toDate),
                              symbol: stockSymbol,
                              maxBuyPrice: priceRegister,
                              maxIndex: priceRegister,
                              maxPrice: priceRegister,
                              maxVolume: null,
                              minIndex: priceRegister,
                              minPrice: priceRegister,
                              minSellPrice: priceRegister,
                              notifyServiceType: 2));
                        },
                      );
                    }
                  }
                },
                child: Container(
                  width: double.infinity,
                  height: 40,
                  child: Center(
                    child: Text(
                      "Thiết lập",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().black1MBKE, fontSize: 16),
                    ),
                  ),
                  decoration: BoxDecoration(
                    color: ColorConstants().yellow2MBKE,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ));
  }

  stockAlertsItem() {
    listStockAlertsItem = [];
    for (int i = 0; i < subStockAlertsType.length; i++) {
      listStockAlertsItem.add(
        PullDownMenuItem.selectable(
          title: getTextStockAlertsType(subStockAlertsType[i]),
          selected: selectstockAlerts == i ? true : false,
          onTap: () {
            listStockAlertsItem.clear();

            setState(() {
              selectstockAlerts = i;
              if (selectstockAlerts == 0) {
                notifyType = true;
              } else {
                widget.indexesBloc.add(GetIndexGetIndexes(indexList: []));
                notifyType = false;
              }
            });
            setState(() {
              iShow = !iShow;
            });
            stockAlertsItem();
          },
          // iconWidget: Text(getTextMoneyTransfer(subPaymentType[i]))
        ),
      );
    }
  }

  priceItem() {
    listPriceItem = [];
    for (int i = 0; i < subPriceType.length; i++) {
      listPriceItem.add(
        PullDownMenuItem.selectable(
          title: getTextPriceType(subPriceType[i]),
          selected: selectPrice == i ? true : false,
          onTap: () {
            listPriceItem.clear();
            setState(() {
              selectPrice = i;
            });
            setState(() {
              iShowPrice = !iShowPrice;
            });
            priceItem();
          },
          // iconWidget: Text(getTextMoneyTransfer(subPaymentType[i]))
        ),
      );
    }
  }

  volumeItem() {
    listVolumeItem = [];
    for (int i = 0; i < subVolumeType.length; i++) {
      listVolumeItem.add(
        PullDownMenuItem.selectable(
          title: getTextVolumeType(subVolumeType[i]),
          selected: selectVolume == i ? true : false,
          onTap: () {
            listVolumeItem.clear();

            setState(() {
              selectVolume = i;
            });
            setState(() {
              iShowVolume = !iShowVolume;
            });
            volumeItem();
          },
          // iconWidget: Text(getTextMoneyTransfer(subPaymentType[i]))
        ),
      );
    }
  }

  // notifyType == Cảnh báo chỉ số---------------------------------

  indexItem() {
    listIndexItem = [];
    for (int i = 0; i < subIndexType.length; i++) {
      listIndexItem.add(
        PullDownMenuItem.selectable(
          title: getTextIndexType(subIndexType[i]),
          selected: selectIndex == i ? true : false,
          onTap: () {
            listIndexItem.clear();

            setState(() {
              selectIndex = i;
              try {
                for (int i = 0; i < lstStock.length; i++) {
                  if (getCodeIndexType(subIndexType[selectIndex]) ==
                      lstStock[i].market) {
                    totalValueIndex = lstStock[i].totalValue!.toDouble();
                    totalShareIndex = lstStock[i].totalShare!.toDouble();
                  }
                }
              } catch (e) {
                print("NotificationPriceRegister: ${e.toString()}");
              }
            });
            setState(() {
              iShowIndex = !iShowIndex;
            });
            indexItem();
          },
          // iconWidget: Text(getTextMoneyTransfer(subPaymentType[i]))
        ),
      );
    }
  }

  priceIndexItem() {
    listPriceIndexItem = [];
    for (int i = 0; i < subPriceIndexType.length; i++) {
      listPriceIndexItem.add(
        PullDownMenuItem.selectable(
          title: getTextPriceIndexType(subPriceIndexType[i]),
          selected: selectPriceIndex == i ? true : false,
          onTap: () {
            listPriceIndexItem.clear();

            setState(() {
              selectPriceIndex = i;
            });
            setState(() {
              iShowPriceIndex = !iShowPriceIndex;
            });
            priceIndexItem();
          },
          // iconWidget: Text(getTextMoneyTransfer(subPaymentType[i]))
        ),
      );
    }
  }

  volumeIndexItem() {
    listVolumeIndexItem = [];
    for (int i = 0; i < subVolumeIndexType.length; i++) {
      listVolumeIndexItem.add(
        PullDownMenuItem.selectable(
          title: getTextVolumeIndexType(subVolumeIndexType[i]),
          selected: selectVolumeIndex == i ? true : false,
          onTap: () {
            listVolumeIndexItem.clear();
            setState(() {
              selectVolumeIndex = i;
            });
            setState(() {
              iShowVolumeIndex = !iShowVolumeIndex;
            });
            volumeIndexItem();
          },
          // iconWidget: Text(getTextMoneyTransfer(subPaymentType[i]))
        ),
      );
    }
  }

  widgetStockAlerts(
      {required sub, required list, required select, required type}) {
    return Container(
        height: 35,
        padding: EdgeInsets.only(left: 5.0),
        decoration: BoxDecoration(
          border: Border(
              bottom: BorderSide(
            width: 0.5,
            color: ColorConstants.grey1MBKED,
          )),
        ),
        child: sub != 0
            ? PullDownButton(
                onCanceled: _disable == true
                    ? null
                    : () {
                        setState(() {
                          if (type == "S") {
                            iShow = !iShow;
                          } else if (type == "P") {
                            iShowPrice = !iShowPrice;
                          } else if (type == "V") {
                            iShowVolume = !iShowVolume;
                          } else if (type == "PI") {
                            iShowPriceIndex = !iShowPriceIndex;
                          } else {
                            iShowVolumeIndex = !iShowVolumeIndex;
                          }
                        });
                      },
                itemBuilder: (context) => list,
                position: PullDownMenuPosition.automatic,
                buttonBuilder: (context, showMenu) => CupertinoButton(
                  onPressed: _disable == true
                      ? null
                      : () {
                          showMenu();
                          setState(() {
                            if (type == "S") {
                              iShow = !iShow;
                            } else if (type == "P") {
                              iShowPrice = !iShowPrice;
                            } else if (type == "V") {
                              iShowVolume = !iShowVolume;
                            } else if (type == "PI") {
                              iShowPriceIndex = !iShowPriceIndex;
                            } else {
                              iShowVolumeIndex = !iShowVolumeIndex;
                            }
                          });
                        },
                  padding: EdgeInsets.zero,
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AutoSizeText(
                          type == "S"
                              ? getTextStockAlertsType(sub[select])
                              : type == "P"
                                  ? getTextPriceType(sub[select])
                                  : type == "V"
                                      ? getTextVolumeType(sub[select])
                                      : type == "PI"
                                          ? getTextPriceIndexType(sub[select])
                                          : type == "VI"
                                              ? getTextVolumeIndexType(
                                                  sub[select])
                                              : "-",
                          maxFontSize: 14,
                          minFontSize: 12,
                          style: GlobalStyles.normalStyle
                              .copyWith(color: Colors.yellow),
                        ),
                        if (spaceBetween == true) ...[
                          Spacer(),
                        ],
                        if (type == "S") ...[
                          if (iShow == true) ...[
                            Icon(Icons.keyboard_arrow_right,
                                color: ColorConstants().white1MBKE)
                          ] else ...[
                            Icon(Icons.keyboard_arrow_down,
                                color: ColorConstants().white1MBKE)
                          ]
                        ] else if (type == "P") ...[
                          if (iShowPrice == true) ...[
                            Icon(Icons.keyboard_arrow_right,
                                color: ColorConstants().white1MBKE)
                          ] else ...[
                            Icon(Icons.keyboard_arrow_down,
                                color: ColorConstants().white1MBKE)
                          ]
                        ] else if (type == "V") ...[
                          if (iShowVolume == true) ...[
                            Icon(Icons.keyboard_arrow_right,
                                color: ColorConstants().white1MBKE)
                          ] else ...[
                            Icon(Icons.keyboard_arrow_down,
                                color: ColorConstants().white1MBKE)
                          ]
                        ] else if (type == "PI") ...[
                          if (iShowPriceIndex == true) ...[
                            Icon(Icons.keyboard_arrow_right,
                                color: ColorConstants().white1MBKE)
                          ] else ...[
                            Icon(Icons.keyboard_arrow_down,
                                color: ColorConstants().white1MBKE)
                          ]
                        ] else ...[
                          if (iShowVolumeIndex == true) ...[
                            Icon(Icons.keyboard_arrow_right,
                                color: ColorConstants().white1MBKE)
                          ] else ...[
                            Icon(Icons.keyboard_arrow_down,
                                color: ColorConstants().white1MBKE)
                          ]
                        ]
                      ],
                    ),
                  ),
                ),
              )
            : Center(
                child: CircularProgressIndicator(
                  color: ColorConstants().yellow2MBKE,
                ),
              ));
  }

  widgetTypeIndex() {
    return BlocListener<IndexGetIndexesBloc, IndexGetIndexesState>(
      bloc: widget.indexesBloc,
      listener: (BuildContext context, IndexGetIndexesState state) {
        if (state is IndexGetIndexesGetDone) {
          for (int i = 0; i < state.indexeses.stockes!.length; i++) {
            if (state.indexeses.stockes![i].market ==
                getCodeIndexType(MarketIndexType.VN)) {
              lstStock.add(state.indexeses.stockes![i]);
            } else if (state.indexeses.stockes![i].market ==
                getCodeIndexType(MarketIndexType.VN30)) {
              lstStock.add(state.indexeses.stockes![i]);
            } else if (state.indexeses.stockes![i].market ==
                getCodeIndexType(MarketIndexType.HNX)) {
              lstStock.add(state.indexeses.stockes![i]);
            } else if (state.indexeses.stockes![i].market ==
                getCodeIndexType(MarketIndexType.HNX30)) {
              lstStock.add(state.indexeses.stockes![i]);
            } else if (state.indexeses.stockes![i].market ==
                getCodeIndexType(MarketIndexType.UPCOM)) {
              lstStock.add(state.indexeses.stockes![i]);
            }
            setState(() {
              lstStock;
              try {
                totalValueIndex = lstStock[selectIndex].totalValue!.toDouble();
                totalShareIndex = lstStock[selectIndex].totalShare!.toDouble();
              } catch (e) {
                print("widgetTypeIndex: ${e}");
              }
            });
          }
          widget.indexesBloc.emit(IndexGetIndexesInitial());
        }
        if (state is IndexGetIndexesGetFailure) {
          ShowToarCustom().showError(state.message);
          widget.indexesBloc.emit(IndexGetIndexesInitial());
        }
      },
      child: Container(
          height: 35,
          padding: EdgeInsets.only(left: 5.0),
          decoration: BoxDecoration(
            border: Border(
                bottom: BorderSide(
              width: 0.5,
              color: ColorConstants.grey1MBKED,
            )),
          ),
          child: subIndexType != 0
              ? PullDownButton(
                  onCanceled: _disable == true
                      ? null
                      : () {
                          setState(() {
                            iShowIndex = !iShowIndex;
                          });
                        },
                  itemBuilder: (context) => listIndexItem,
                  position: PullDownMenuPosition.automatic,
                  buttonBuilder: (context, showMenu) => CupertinoButton(
                    onPressed: _disable == true
                        ? null
                        : () {
                            showMenu();
                            setState(() {
                              iShowIndex = !iShowIndex;
                            });
                          },
                    padding: EdgeInsets.zero,
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AutoSizeText(
                            getTextIndexType(subIndexType[selectIndex]),
                            maxFontSize: 30,
                            minFontSize: 28,
                            style: GlobalStyles.normalStyle
                                .copyWith(color: Colors.yellow),
                          ),
                          if (spaceBetween == true) ...[
                            Spacer(),
                          ],
                          if (iShowIndex == true) ...[
                            Icon(Icons.keyboard_arrow_right,
                                color: ColorConstants().white1MBKE)
                          ] else ...[
                            Icon(Icons.keyboard_arrow_down,
                                color: ColorConstants().white1MBKE)
                          ]
                        ],
                      ),
                    ),
                  ),
                )
              : Center(
                  child: CircularProgressIndicator(
                    color: ColorConstants().yellow2MBKE,
                  ),
                )),
    );
  }

  priceTable() {
    return Container(
      height: 65,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: ColorConstants().black5MBKE,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  notifyType
                      ? AutoSizeText(
                          "Khớp",
                          minFontSize: 16,
                          maxFontSize: 18,
                        )
                      : AutoSizeText(
                          "Cuối",
                          minFontSize: 16,
                          maxFontSize: 18,
                        ),
                  const SizedBox(
                    width: 15,
                  ),
                  notifyType
                      ? CustomTextStockExchange(
                          text: widget.stockInformationResponse == null ||
                                  widget.stockInformationResponse!.result ==
                                      null
                              ? "-"
                              : widget.stockInformationResponse!.result!
                                  .lastSalePrice
                                  .toString(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().red2MBKE, fontSize: 18),
                        )
                      : AutoSizeText(
                          "70.92",
                          minFontSize: 16,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().red2MBKE),
                        )
                ],
              ),
              Row(
                children: [
                  notifyType
                      ? CustomTextStockExchange(
                          text: widget.stockInformationResponse == null ||
                                  widget.stockInformationResponse!.result ==
                                      null
                              ? "-"
                              : widget.stockInformationResponse!.result!.change
                                  .toString(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().red2MBKE, fontSize: 18),
                        )
                      : AutoSizeText(
                          "-0.9",
                          minFontSize: 16,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().red2MBKE),
                        ),
                  const SizedBox(
                    width: 15,
                  ),
                  notifyType
                      ? CustomTextStockExchange(
                          text: widget.stockInformationResponse == null ||
                                  widget.stockInformationResponse!.result ==
                                      null
                              ? "-%"
                              : widget.stockInformationResponse!.result!
                                      .changePercent
                                      .toString() +
                                  "%",
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().red2MBKE, fontSize: 18),
                        )
                      : AutoSizeText(
                          "-4.05%",
                          minFontSize: 16,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().red2MBKE),
                        )
                ],
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  AutoSizeText(
                    "Cao",
                    minFontSize: 16,
                    maxFontSize: 18,
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  notifyType
                      ? CustomTextStockExchange(
                          text: widget.stockInformationResponse == null ||
                                  widget.stockInformationResponse!.result ==
                                      null
                              ? "-"
                              : widget.stockInformationResponse!.result!
                                  .ceilingPrice
                                  .toString(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().ceilingColor,
                              fontSize: 18),
                        )
                      : AutoSizeText(
                          "76.87",
                          minFontSize: 16,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().green1MBKE),
                        )
                ],
              ),
              Row(
                children: [
                  notifyType
                      ? CustomTextStockExchange(
                          text: widget.stockInformationResponse == null ||
                                  widget.stockInformationResponse!.result ==
                                      null
                              ? "-"
                              : widget.stockInformationResponse!.result!.change
                                  .toString(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().ceilingColor,
                              fontSize: 18),
                        )
                      : AutoSizeText(
                          "-0.9",
                          minFontSize: 16,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().green1MBKE),
                        ),
                  const SizedBox(
                    width: 15,
                  ),
                  notifyType
                      ? CustomTextStockExchange(
                          text: widget.stockInformationResponse == null ||
                                  widget.stockInformationResponse!.result ==
                                      null
                              ? "-%"
                              : widget.stockInformationResponse!.result!
                                      .changePercent
                                      .toString() +
                                  "%",
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().ceilingColor,
                              fontSize: 18),
                        )
                      : AutoSizeText(
                          "-4.05%",
                          minFontSize: 16,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().green1MBKE),
                        )
                ],
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  AutoSizeText(
                    "Thấp",
                    minFontSize: 16,
                    maxFontSize: 18,
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  notifyType
                      ? CustomTextStockExchange(
                          text: widget.stockInformationResponse == null ||
                                  widget.stockInformationResponse!.result ==
                                      null
                              ? "-"
                              : widget
                                  .stockInformationResponse!.result!.floorPrice
                                  .toString(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().floorColor, fontSize: 18),
                        )
                      : AutoSizeText(
                          "74.41",
                          minFontSize: 16,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().red2MBKE),
                        )
                ],
              ),
              Row(
                children: [
                  notifyType
                      ? CustomTextStockExchange(
                          text: widget.stockInformationResponse == null ||
                                  widget.stockInformationResponse!.result ==
                                      null
                              ? "-"
                              : widget.stockInformationResponse!.result!.change
                                  .toString(),
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().floorColor, fontSize: 18),
                        )
                      : AutoSizeText(
                          "-0.95",
                          minFontSize: 16,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().red2MBKE),
                        ),
                  const SizedBox(
                    width: 15,
                  ),
                  notifyType
                      ? CustomTextStockExchange(
                          text: widget.stockInformationResponse == null ||
                                  widget.stockInformationResponse!.result ==
                                      null
                              ? "-%"
                              : widget.stockInformationResponse!.result!
                                      .changePercent
                                      .toString() +
                                  "%",
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().floorColor, fontSize: 18),
                        )
                      : AutoSizeText(
                          "-4.05%",
                          minFontSize: 16,
                          maxFontSize: 18,
                          style: GlobalStyles.boldStyle
                              .copyWith(color: ColorConstants().red2MBKE),
                        )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  conditionSetup() {
    return Container(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              notifyType
                  ? AutoSizeText(
                      "Tiêu chí cảnh báo",
                      minFontSize: 16,
                      maxFontSize: 18,
                    )
                  : AutoSizeText(
                      "Cảnh báo khi",
                      minFontSize: 16,
                      maxFontSize: 18,
                    ),
              notifyType
                  ? widgetStockAlerts(
                      sub: subPriceType,
                      list: listPriceItem,
                      select: selectPrice,
                      type: "P")
                  : widgetStockAlerts(
                      sub: subPriceIndexType,
                      list: listPriceIndexItem,
                      select: selectPriceIndex,
                      type: "PI"),
            ],
          ),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              notifyType
                  ? AutoSizeText(
                      "Điều kiện",
                      minFontSize: 16,
                      maxFontSize: 18,
                    )
                  : AutoSizeText(
                      "Thỏa mãn điều kiện",
                      minFontSize: 16,
                      maxFontSize: 18,
                    ),
              notifyType
                  ? widgetStockAlerts(
                      sub: subVolumeType,
                      list: listVolumeItem,
                      select: selectVolume,
                      type: "V")
                  : widgetStockAlerts(
                      sub: subVolumeIndexType,
                      list: listVolumeIndexItem,
                      select: selectVolumeIndex,
                      type: "VI"),
            ],
          ),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AutoSizeText(
                "Giá trị điều kiện",
                minFontSize: 14,
                maxFontSize: 18,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey1MBKE),
              ),
              Container(
                width: GetSize().getWidth(context) / 3,
                decoration: BoxDecoration(
                  border: Border(
                      bottom: BorderSide(
                    width: 0.5,
                    color: ColorConstants.grey1MBKED,
                  )),
                ),
                child: TextFormField(
                  cursorColor: ColorConstants.white1MBKED,
                  controller: notifyType
                      ? textEditingController
                      : textEditingVolumeController,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                  ],
                  // autofocus: true,
                  textAlign: TextAlign.center,
                  obscureText: false,
                  keyboardType: TextInputType.number,
                  // validator: (value) => value == '.' ? "" : null,
                  // textAlign: TextAlign.end,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    hintText: notifyType ? 'Nhập mức giá' : 'Nhập khối lượng',
                    hintStyle: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().grey1MBKE, fontSize: 16),
                    focusedErrorBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                  ),
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().white1MBKE, fontSize: 14),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  widgetEffect() {
    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 45,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 0.25,
                  color: ColorConstants().grey16MBKE,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.From_date.tr(),
                  style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().grey15MBKE,
                    fontSize: 16,
                  ),
                ),
                GestureDetector(
                  onTap: () => showDatePicker(
                    context: context,
                    initialDate: fromDate,
                    firstDate: DateTime(1900),
                    lastDate: DateTime(2100),
                  ).then((value) {
                    if (value != null) {
                      setState(() {
                        var update = DateTime(
                          value.year,
                          value.month,
                          value.day,
                        );
                        fromDate = update;
                      });
                    }
                  }),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat('dd/MM/yyyy').format(fromDate).toString(),
                        style: GlobalStyles.normalStyle.copyWith(
                          color: ColorConstants().yellow2MBKE,
                          fontSize: 16,
                        ),
                      ),
                      Icon(
                        Icons.calendar_month,
                        color: ColorConstants().yellow2MBKE,
                        size: 16,
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            width: 25,
          ),
          Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 0.25,
                  color: ColorConstants().grey16MBKE,
                ),
              ),
            ),
            height: 45,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.To_date.tr(),
                  style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().grey15MBKE,
                    fontSize: 16,
                  ),
                ),
                GestureDetector(
                  onTap: () => showDatePicker(
                    context: context,
                    initialDate: toDate,
                    firstDate: DateTime(1900),
                    lastDate: DateTime(2100),
                  ).then((value) {
                    if (value != null) {
                      setState(() {
                        var update = DateTime(
                          value.year,
                          value.month,
                          value.day,
                        );
                        toDate = update;
                      });
                    }
                  }),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat('dd/MM/yyyy').format(toDate).toString(),
                        style: GlobalStyles.normalStyle.copyWith(
                          color: ColorConstants().yellow2MBKE,
                          fontSize: 16,
                        ),
                      ),
                      Icon(
                        Icons.calendar_month,
                        color: ColorConstants().yellow2MBKE,
                        size: 16,
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  dialogConfirm(String text) {
    return dialogNotification(
        context,
        LocaleKeys.notification.tr(),
        Container(
          padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
          height: 40,
          child: Center(
              child: Text(
            text,
            textAlign: TextAlign.center,
            style: GlobalStyles.normalStyle.copyWith(
              color: ColorConstants().grey6MBKE,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          )),
        ),
        null,
        true);
  }
}

Future<dynamic> showErrorAlert(BuildContext context, String title) {
  return showDialog(
      context: context,
      builder: (context) {
        return ErrorAlert(
          title: title,
        );
      });
}
