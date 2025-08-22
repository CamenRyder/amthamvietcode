import 'package:flutter/material.dart';
import 'package:msvn/src/enums/order_status.dart';
import 'package:shared/modules/order_book/bloc/order_book/order_book_bloc_public.dart';
import 'package:shared/modules/order_book/model/night_order_info_model.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:msvn/main.dart';

import 'custom_dialog.dart';
import 'done_dialog.dart';

class NightOrderBookDataGrid extends StatefulWidget {
  List<NightOrderInfoItem> itemList = [];
  OrderBookBloc orderBookBloc;
  NightOrderBookDataGrid(
      {super.key, required this.itemList, required this.orderBookBloc});

  @override
  State<NightOrderBookDataGrid> createState() => _DataGridState();
}

class _DataGridState extends State<NightOrderBookDataGrid> {
  late TradeLogDataSource priceboardDataSource;
  final DataGridController _dataGridController = DataGridController();
  NightOrderInfoItem? getItemList() {
    for (int i = 0; i < widget.itemList.length; i++) {
      if (widget.itemList[i].iD.toString() ==
          _dataGridController.selectedRow!.getCells()[0].value) {
        return widget.itemList[i];
      }
    }
    return null;
  }

  @override
  List<NightOrderInfoItem> getListNight(List<NightOrderInfoItem> list) {
    List<NightOrderInfoItem> nightOrderInfoItemList = [];
    print("chạy " + list.length.toString());
    for (int i = 0; i < list.length; i++) {
      print("chạy");
      if (getNightOrderStatusRes(
              list[i].orderStatus!, 0, list[i].cancelStatus!) !=
          StockOrderType.TO_OrderInfo_StatusCanceled) {
        nightOrderInfoItemList.add(list[i]);
      }
    }
    return nightOrderInfoItemList;
  }

  @override
  Widget build(BuildContext context) {
    priceboardDataSource = TradeLogDataSource(
      priceboardData: widget.itemList,
      // priceClose: double.parse(widget.priceClose.toString()),
      // sequence: double.parse(
      //     tradeLogItems[tradeLogItems.length - 1].sequence.toString()),
      // stockSymbol: widget.stockSymbol
    );
    // onCancel(String id) {
    //   showDoneDialog(context, ((pin) {
    //     widget.orderBookBloc.add(CancelOrder(
    //         pin: pin, idOrder: id, accountNo: subAccoutList[0].accountNo!));
    //   }));
    // }

    return SfDataGrid(
      horizontalScrollPhysics: const ClampingScrollPhysics(),
      // selectionMode: SelectionMode.singleDeselect,
      columnWidthMode: widget.itemList.length > 0
          ? ColumnWidthMode.auto
          : ColumnWidthMode.fill,
      controller: _dataGridController,

//  controller: _dataGridController,
      selectionMode: SelectionMode.singleDeselect,
      onSelectionChanged:
          (List<DataGridRow> addedRows, List<DataGridRow> removedRows) {
        NightOrderInfoItem _nightOrderInfoItem;
        if (removedRows.length != 0) {
          _nightOrderInfoItem = removedRows[0].getCells()[5].value;
          showDetailStockDialog(
              context,
              null,
              getOrderTest(getNightOrderStatusRes(
                  _nightOrderInfoItem.orderStatus!,
                  0,
                  _nightOrderInfoItem.cancelStatus!)),
              getItemList(),
              getItemList()!.canCancel == 1
                  ? () {
                      orderBookDPinDialog(context, ((pin, savePin) {
                        widget.orderBookBloc.add(CancelOrderBeforeDay(
                            pin: pin,
                            idOrder: getItemList()!.iD.toString(),
                            accountNo: getItemList()!.account ?? "",
                            savePin: savePin));
                      }));
                    }
                  : null);
        } else {
          _nightOrderInfoItem =
              _dataGridController.selectedRow!.getCells()[5].value;
          showDetailStockDialog(
              context,
              null,
              getOrderTest(getNightOrderStatusRes(
                  _nightOrderInfoItem.orderStatus!,
                  0,
                  _nightOrderInfoItem.cancelStatus!)),
              getItemList(),
              getItemList()!.canCancel == 1
                  ? () {
                      orderBookDPinDialog(context, ((pin, savePin) {
                        widget.orderBookBloc.add(CancelOrderBeforeDay(
                            pin: pin,
                            idOrder: getItemList()!.iD.toString(),
                            accountNo: getItemList()!.account ?? "",
                            savePin: savePin));
                      }));
                    }
                  : null);
        }

        //SelectedRow
      },

      // onSelectionChanged: (List<DataGridRow> list1, List<DataGridRow> list2) {
      //   showDetailStockDialog(
      //       context,null,
      //       getItemList(),
      //       getItemList()!.canCancel == 1
      //           ? () {
      //               showDoneDialog(context, ((pin) {
      //                 widget.orderBookBloc.add(CancelOrder(
      //                     pin: pin,
      //                     idOrder: getItemList()!.iD.toString(),
      //                     accountNo: subAccoutList[0].accountNo!));
      //               }));
      //             }
      //           : null);
      // },

      source: priceboardDataSource,
      columns: <GridColumn>[
        GridColumn(
            columnWidthMode: ColumnWidthMode.fill,
            autoFitPadding: EdgeInsets.all(0),
            columnName: 'id',
            label: Container(
                // padding: EdgeInsets.all(16.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  LocaleKeys.id.tr(),
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                ))),
        GridColumn(
            columnName: 'symbol',
            label: Container(
                // //padding: EdgeInsets.all(8.0),f
                alignment: Alignment.center,
                child: AutoSizeText(
                  LocaleKeys.symbol.tr(),
                  textAlign: TextAlign.end,
                  style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().grey1MBKE,
                  ),
                  overflow: TextOverflow.ellipsis,
                ))),
        GridColumn(
            columnName: 'type',
            label: Container(
                // //padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  LocaleKeys.type.tr(),
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  overflow: TextOverflow.ellipsis,
                ))),
        GridColumn(
            maximumWidth: 40,
            columnName: 'price',
            label: Container(
                // //padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  LocaleKeys.price.tr(),
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  overflow: TextOverflow.ellipsis,
                ))),
        GridColumn(
            columnName: 'vol',
            label: Container(
                // //padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  'Vol',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  overflow: TextOverflow.ellipsis,
                ))),
        GridColumn(
            columnName: 'dataItem',
            minimumWidth: 60,
            label: Container(
                // //padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                padding: EdgeInsets.all(8.0),
                child: AutoSizeText(
                  'Status',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  overflow: TextOverflow.ellipsis,
                ))),
      ],
    );
  }
}

class OrderItem {
  int id;
  int type;
  String symbol;
  num vol;
  num price;
  String status;
  OrderItem(
      {required this.id,
      required this.type,
      required this.symbol,
      required this.vol,
      required this.price,
      required this.status});
}

class TradeLogDataSource extends DataGridSource {
  int i = 0;

  String comparePrice(num priorClose, num lastSalePrice) {
    if (priorClose < lastSalePrice) {
      return "DOWN";
    } else if (priorClose > lastSalePrice) {
      return "UP";
    } else if (lastSalePrice == 0) {
      return "PLAIN";
    } else {
      return "PLAIN";
    }
  }
  //Custom model defaut

  /// Creates the employee data source class with required details.
  TradeLogDataSource({
    required List<NightOrderInfoItem> priceboardData,
  }) {
    _priceboardData = priceboardData
        .map<DataGridRow>(
          (dataItem) => DataGridRow(cells: [
            DataGridCell<String>(
                columnName: 'id', value: dataItem.iD.toString()),
            DataGridCell<String>(
                columnName: 'symbol', value: dataItem.secSymbol),
            DataGridCell<String>(
                columnName: 'type',
                value: dataItem.side == "B" ? "BUY" : "SELL"),
            DataGridCell<NightOrderInfoItem>(
                columnName: 'price', value: dataItem),
            DataGridCell<String>(
                columnName: 'vol', value: "${nf.format(dataItem.volume)}"),
            DataGridCell<NightOrderInfoItem>(
                columnName: 'status', value: dataItem),
          ]),
        )
        .toList();
  }

  List<DataGridRow> _priceboardData = [];
  String _getPrice(NightOrderInfoItem nightOrderInfoItem) {
    if (nightOrderInfoItem!.conPrice! != "" &&
        nightOrderInfoItem.conPrice != "M") {
      for (int i = 0; i < listConPrice.length; i++) {
        if (listConPrice[i].code == nightOrderInfoItem.conPrice!) {
          return listConPrice[i].name;
        }
      }
    } else if (nightOrderInfoItem.conPrice == "M") {
      if (nightOrderInfoItem.market == "O" ||
          nightOrderInfoItem.market == "V") {
        return listConPrice[3].name;
      } else {
        return listConPrice[4].name;
      }
    }
    return nightOrderInfoItem.price.toString();
  }

  @override
  List<DataGridRow> get rows => _priceboardData;
  List<Widget> _customGridRow(DataGridRow row) {
    List<Widget> cells = [];
    for (int i = 0; i < row.getCells().length; i++) {
      if (row.getCells()[i].columnName == "type") {
        cells.add(
          Center(
            //padding: EdgeInsets.all(8.0),
            child: AutoSizeText(
              row.getCells()[i].value.toString(),
              maxFontSize: 14,
              minFontSize: 10,
              style: GlobalStyles.boldStyle.copyWith(
                  color: row.getCells()[i].value == "BUY"
                      ? ColorConstants().green1MBKE
                      : row.getCells()[i].value == "SELL"
                          ? ColorConstants().red1MBKE
                          : ColorConstants().yellow3MBKE,
                  fontWeight: FontWeight.bold),
            ),
          ),
        );
      } else if (row.getCells()[i].columnName == "status") {
        NightOrderInfoItem nightOrderInfoItem = row.getCells()[i].value;

        print("getOrderStatusImage: " +
            getOrderStatusText(getNightOrderStatusRes(
                nightOrderInfoItem.orderStatus!,
                0,
                nightOrderInfoItem.cancelStatus!)));
        cells.add(
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                getOrderStatusIcon(getNightOrderStatusRes(
                    nightOrderInfoItem.orderStatus!,
                    0,
                    nightOrderInfoItem.cancelStatus!)),
                Expanded(
                  child: AutoSizeText(
                    getOrderStatusText(getNightOrderStatusRes(
                        nightOrderInfoItem.orderStatus!,
                        0,
                        nightOrderInfoItem.cancelStatus!)),
                    maxFontSize: 14,
                    minFontSize: 10,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.clip,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().white1MBKE),
                  ),
                ),
              ],
            ),
          ),
        );
      } else if (row.getCells()[i].columnName == "price") {
        NightOrderInfoItem nightOrderInfoItem = row.getCells()[i].value;
        if (nightOrderInfoItem.conPrice == "") {
          cells.add(Center(
            // alignment: Alignment.center,
            //padding: EdgeInsets.all(8.0),
            child: AutoSizeText(
              nightOrderInfoItem.price.toString(),
              maxFontSize: 14,
              minFontSize: 10,
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().white1MBKE),
            ),
          ));
        } else {
          cells.add(Center(
            // alignment: Alignment.center,
            //padding: EdgeInsets.all(8.0),
            child: AutoSizeText(
              _getPrice(nightOrderInfoItem),
              maxFontSize: 14,
              minFontSize: 10,
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().white1MBKE),
            ),
          ));
        }
      } else {
        cells.add(Center(
          // alignment: Alignment.center,
          //padding: EdgeInsets.all(8.0),
          child: AutoSizeText(
            row.getCells()[i].value.toString(),
            maxFontSize: 14,
            minFontSize: 10,
            style: GlobalStyles.boldStyle
                .copyWith(color: ColorConstants().white1MBKE),
          ),
        ));
      }
    }
    return cells;
  }

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(cells: _customGridRow(row));
  }
}
