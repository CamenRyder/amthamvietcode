import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/order_status_no_commit.dart';
import 'package:msvn/src/screens/order_book/widget/custom_dialog.dart';
import 'package:msvn/src/screens/order_book/widget/done_dialog.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:shared/modules/order_book/bloc/order_book/order_book_bloc_public.dart';
import 'package:shared/modules/order_book/model/order_book_model.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class OrderBookDataGrid extends StatefulWidget {
  List<ItemList> itemList = [];
  OrderBookBloc orderBookBloc;
  int indexSelect;
  OrderBookDataGrid(
      {super.key,
      required this.itemList,
      required this.orderBookBloc,
      required this.indexSelect});

  @override
  State<OrderBookDataGrid> createState() => _DataGridState();
}

class _DataGridState extends State<OrderBookDataGrid> {
  late TradeLogDataSource priceboardDataSource;
  final DataGridController _dataGridController = DataGridController();

  // ItemList? getItemList() {
  //   for (int i = 0; i < widget.itemList.length; i++) {
  //     if (widget.itemList[i].orderNo.toString() ==
  //         _dataGridController.selectedRow!.getCells()[0].value) {
  //       return widget.itemList[i];
  //     }
  //   }
  //   return null;
  // }

  @override
  void initState() {
    print("assasasas: " + widget.itemList.length.toString());
    // TODO: implement initState
    super.initState();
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
    priceboardDataSource.sortedColumns.add(SortColumnDetails(
        name: 'id', sortDirection: DataGridSortDirection.descending));
    // onCancel(String id) {
    //   showDoneDialog(context, ((pin) {
    //     widget.orderBookBloc.add(CancelOrder(
    //         pin: pin, idOrder: id, accountNo: subAccoutList[0].accountNo!));
    //   }));
    // }
    return SfDataGrid(
      allowSorting: false,
      horizontalScrollPhysics: const ClampingScrollPhysics(),
      // selectionMode: SelectionMode.singleDeselect,
      columnWidthMode: widget.itemList.length > 0
          ? ColumnWidthMode.auto
          : ColumnWidthMode.fill,
      controller: _dataGridController,
      // isScrollbarAlwaysShown: true,
      // isScrollbarAlwaysShown: false,
      onSelectionChanged:
          (List<DataGridRow> addedRows, List<DataGridRow> removedRows) {
        ItemList _itemList;
        if (removedRows.length != 0) {
          print("aaaaaaaaaa");
          _itemList = removedRows[0].getCells()[5].value;
          showDetailStockDialog(
              context,
              _itemList,
              processOrderStatus(
                          _itemList.approvalStatus ?? -1,
                          _itemList.orderStatus ?? 0,
                          _itemList.orderRejectReason ?? "0",
                          _itemList.cancelledVolume ?? 0,
                          _itemList.volume ?? 0,
                          _itemList.sourceID ?? 0,
                          _itemList.matchedVolume ?? 0,
                          _itemList.cancelStatus ?? 0,
                          _itemList.changeStatus ?? 0)
                      .statusText ??
                  "-",
              null,
              _itemList.canCancel == 1
                  ? () {
                      orderBookDPinDialog(context, ((pin, savePin) {
                        widget.orderBookBloc.add(CancelOrder(
                            pin: pin,
                            idOrder: _itemList.id.toString(),
                            accountNo:
                                subAccoutList[widget.indexSelect].accountNo!,
                            savePin: savePin));
                      }));
                    }
                  : null);
        } else {
          print("ssssssss");
          _itemList = _dataGridController.selectedRow!.getCells()[5].value;
          showDetailStockDialog(
              context,
              _itemList,
              processOrderStatus(
                          _itemList.approvalStatus ?? -1,
                          _itemList.orderStatus ?? 0,
                          _itemList.orderRejectReason ?? "0",
                          _itemList.cancelledVolume ?? 0,
                          _itemList.volume ?? 0,
                          _itemList.sourceID ?? 0,
                          _itemList.matchedVolume ?? 0,
                          _itemList.cancelStatus ?? 0,
                          _itemList.changeStatus ?? 0)
                      .statusText ??
                  "-",
              null,
              _itemList.canCancel == 1
                  ? () {
                      orderBookDPinDialog(context, ((pin, savePin) {
                        widget.orderBookBloc.add(CancelOrder(
                            pin: pin,
                            idOrder: _itemList.id.toString(),
                            accountNo:
                                subAccoutList[widget.indexSelect].accountNo!,
                            savePin: savePin));
                      }));
                    }
                  : null);
        }

        //SelectedRow
      },
      selectionMode: SelectionMode.singleDeselect,

      source: priceboardDataSource,
      columns: <GridColumn>[
        GridColumn(
          minimumWidth: 30,
          maximumWidth: 60,
          // allowFiltering: false,
          allowSorting: false,
          columnWidthMode: ColumnWidthMode.fill,
          autoFitPadding: EdgeInsets.all(0),
          columnName: 'id',
          label: Container(
            // padding: EdgeInsets.all(16.0),
            alignment: Alignment.center,
            child: AutoSizeText(
              LocaleKeys.id.tr(),
              maxFontSize: 14,
              minFontSize: 10,
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().grey1MBKE),
            ),
          ),
        ),
        GridColumn(
            // maximumWidth: 50,
            columnName: 'symbol',
            label: Container(
                // //padding: EdgeInsets.all(8.0),f
                alignment: Alignment.center,
                child: AutoSizeText(
                  LocaleKeys.symbol.tr(),
                  maxFontSize: 14,
                  minFontSize: 10,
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
                  maxFontSize: 14,
                  minFontSize: 10,
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  overflow: TextOverflow.ellipsis,
                ))),
        GridColumn(
          maximumWidth: 60,
          columnName: 'price',
          label: Container(
            // //padding: EdgeInsets.all(8.0),
            alignment: Alignment.center,
            child: AutoSizeText(
              LocaleKeys.price.tr(),
              maxFontSize: 14,
              minFontSize: 10,
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().grey1MBKE),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        GridColumn(
            columnName: 'vol',
            label: Container(
                // //padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  LocaleKeys.vol.tr(),
                  maxFontSize: 14,
                  minFontSize: 10,
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  overflow: TextOverflow.ellipsis,
                ))),
        GridColumn(
            autoFitPadding: EdgeInsets.zero,
            minimumWidth: 60,
            columnName: 'status',
            label: Container(
                // width: 35,
                padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  LocaleKeys.status.tr(),
                  maxFontSize: 14,
                  minFontSize: 10,
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  overflow: TextOverflow.ellipsis,
                ))),
      ],
    );
    ;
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

  int _convertInt(String value) {
    try {
      return int.parse(value);
    } catch (e) {
      return 0;
    }
  }

  TradeLogDataSource({
    required List<ItemList> priceboardData,
  }) {
    _priceboardData = priceboardData
        .map<DataGridRow>(
          (dataItem) => DataGridRow(cells: [
            DataGridCell<int>(
                columnName: 'id', value: _convertInt(dataItem.orderNo ?? "0")),
            DataGridCell<String>(
                columnName: 'symbol', value: dataItem.secSymbol),
            DataGridCell<String>(
                columnName: 'type',
                value: dataItem.side == "B" ? "BUY" : "SELL"),
            DataGridCell<ItemList>(columnName: 'price', value: dataItem),
            DataGridCell<String>(
                columnName: 'vol', value: "${dataItem.volume}"),
            DataGridCell<ItemList>(columnName: 'status', value: dataItem),
          ]),
        )
        .toList();
  }

  List<DataGridRow> _priceboardData = [];
  String _getPrice(ItemList itemList) {
    if (itemList.conPrice != "" && itemList.conPrice != "M") {
      for (int i = 0; i < listConPrice.length; i++) {
        if (listConPrice[i].code == itemList.conPrice) {
          return listConPrice[i].name;
        }
      }
    } else if (itemList.conPrice == "M") {
      if (itemList.market == "O" || itemList.market == "V") {
        return listConPrice[3].name;
      } else {
        return listConPrice[4].name;
      }
    }
    return itemList.price.toString();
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
              row.getCells()[i].value == "SELL"
                  ? LocaleKeys.SELL.tr()
                  : LocaleKeys.BUY.tr(),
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
        // ignore: unused_local_variable
        ItemList itemList = row.getCells()[i].value;
        StatusOrder stockOrder = processOrderStatus(
            itemList.approvalStatus ?? -1,
            itemList.orderStatus ?? 0,
            itemList.orderRejectReason ?? "0",
            itemList.cancelledVolume ?? 0,
            itemList.volume ?? 0,
            itemList.sourceID ?? 0,
            itemList.matchedVolume ?? 0,
            itemList.cancelStatus ?? 0,
            itemList.changeStatus ?? 0);
        // cells.add(
        //   Container(
        //     alignment: Alignment.center,
        //     //padding: EdgeInsets.all(8.0),
        //     child: Row(
        //       children: [
        //         AutoSizeText(
        //           row.getCells()[i].value == "0"
        //               ? "Pending"
        //               : row.getCells()[i].value == "2"
        //                   ? "Cancel"
        //                   : "Match",
        //           maxFontSize: 16,
        //           minFontSize: 10,
        //           style: GlobalStyles.boldStyle
        //               .copyWith(color: ColorConstants().white1MBKE),
        //         ),
        //         Spacer(),
        //         if (row.getCells()[i].value == 0) ...[
        //           FaIcon(
        //             FontAwesomeIcons.circleMinus,
        //             color: Colors.yellow,
        //           ),
        //         ] else if (row.getCells()[i].value == "2") ...[
        //           FaIcon(
        //             FontAwesomeIcons.circleXmark,
        //             color: Colors.red,
        //           ),
        //         ] else ...[
        //           FaIcon(
        //             FontAwesomeIcons.circleCheck,
        //             color: Colors.green,
        //           ),
        //         ]
        //       ],
        //     ),
        //   ),
        // );
        print("processOrderStatus: " +
            itemList.secSymbol.toString() +
            " " +
            stockOrder.statusText!);
        // print("getOrderStatusImage: " +
        //     getOrderStatusText(getNightOrderStatusRes(itemList.orderStatus!,
        //         itemList.volume!, itemList.cancelStatus!)));
        cells.add(
          Center(
            // alignment: Alignment.center,
            //padding: EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                stockOrder.statusIcon ?? SizedBox(),
                Expanded(
                  child: AutoSizeText(
                    // getOrderTest(getNightOrderStatusRes(itemList.orderStatus!,
                    //     itemList.volume!, itemList.cancelStatus!)),
                    stockOrder.statusText ?? "pendding",
                    textAlign: TextAlign.center,
                    maxFontSize: 14,
                    minFontSize: 10,
                    overflow: TextOverflow.clip,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().white1MBKE),
                  ),
                ),
                SizedBox(
                  width: 5,
                ),
              ],
            ),
          ),
        );
      } else if (row.getCells()[i].columnName == "price") {
        ItemList itemList = row.getCells()[i].value;
        if (itemList.conPrice == "") {
          cells.add(Center(
            // alignment: Alignment.center,
            //padding: EdgeInsets.all(8.0),
            child: AutoSizeText(
              itemList.price.toString(),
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
              _getPrice(itemList),
              maxFontSize: 14,
              minFontSize: 10,
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().white1MBKE),
            ),
          ));
        }
      } else if (row.getCells()[i].columnName == "id") {
        String text = "";
        if (row.getCells()[i].value.toString() == 0) {
          text = "";
        } else {
          text = row.getCells()[i].value.toString();
        }
        cells.add(Center(
          // alignment: Alignment.center,
          //padding: EdgeInsets.all(8.0),
          child: AutoSizeText(
            text,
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
