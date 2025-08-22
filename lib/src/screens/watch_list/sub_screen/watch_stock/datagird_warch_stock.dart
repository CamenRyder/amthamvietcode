import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';
import 'package:shared/modules/watch_list/models/detail_stock_model.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class DataGridRowStock extends StatefulWidget {
  List<DetailStockItem> listDetailStockItem;
  DataGridRowStock({Key? key, required this.listDetailStockItem})
      : super(key: key);

  @override
  State<DataGridRowStock> createState() => _PriceboardState();
}

class _PriceboardState extends State<DataGridRowStock> {
  late PriceboardDataSource priceboardDataSource;

  final DataGridController _dataGridController = DataGridController();
  @override
  void initState() {
    super.initState();
    priceboardDataSource = PriceboardDataSource(priceboardData: []);
    print("HienDB priceboard init State");

    // if (PriceboardBlocController().priceboardBloc != null) {
    //   // PriceboardBlocController().priceboardBloc!.subStockList("VN30");
    //   HubConnectionCustomController().hubConnectioBloc.unSubStockList();
    //   HubConnectionCustomController().hubConnectioBloc.subStockList("VN30");
    // }
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(
  //       title: AutoSizeText(
  //         'Bank chung',
  //         maxFontSize: 24,
  //         minFontSize: 20,
  //         style: GlobalStyles.boldStyle.copyWith(
  //             color: ColorConstants().white1MBKE, fontWeight: FontWeight.bold),
  //       ),
  //       actions: [
  //         InkWell(
  //           onTap: () => context.read<PriceboardBloc>().reload(),
  //           child: const Padding(
  //             padding: EdgeInsets.all(16.0),
  //             child: Icon(Icons.refresh),
  //           ),
  //         ),
  //         SizedBox(
  //           width: 5,
  //         ),
  //         SvgPicture.asset("assets/images/svg/plus_icon.svg", height: 14),
  //         SizedBox(
  //           width: 10,
  //         ),
  //         SvgPicture.asset("assets/images/svg/pen_icon.svg", height: 14),
  //         SizedBox(
  //           width: 10,
  //         ),
  //         SvgPicture.asset("assets/images/svg/path_icon.svg", height: 14),
  //         SizedBox(
  //           width: 10,
  //         ),
  //       ],
  //     ),
  //     body: _body(),
  //   );
  // }

  Widget build(BuildContext context) {
    priceboardDataSource =
        PriceboardDataSource(priceboardData: widget.listDetailStockItem);
    return SfDataGrid(
      controller: _dataGridController,
      onSelectionChanged:
          (List<DataGridRow> addedRows, List<DataGridRow> removedRows) {
        DetailStockItem _stockSymbol;
        if (removedRows.length != 0) {
          _stockSymbol =
              removedRows[removedRows.length - 1].getCells()[0].value;
          print("_stockSymbol.stockSymbol: " +
              _stockSymbol.stockSymbol.toString());
        } else {
          _stockSymbol = _dataGridController.selectedRow!.getCells()[0].value;
          print("_stockSymbol.stockSymbol: " +
              _stockSymbol.stockSymbol.toString());
        }
        //SelectedRow
        Navigator.pushNamed(context, '/sharedetail',
            arguments: _stockSymbol.stockSymbol);
      },
      selectionMode: SelectionMode.multiple,

      source: priceboardDataSource,
      //columnWidthMode: ColumnWidthMode.fitByColumnName,
      horizontalScrollPhysics: const ClampingScrollPhysics(),
      frozenColumnsCount: 2,
      columns: <GridColumn>[
        GridColumn(
            columnName: 'indicator',
            width: 6,
            label: Container(
                padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  '',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                ))),
        GridColumn(
            columnName: 'code',
            label: Container(
                padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  'Code',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                ))),
        GridColumn(
            columnName: 'last',
            label: Container(
                padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  'Last',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                ))),
        GridColumn(
            columnName: 'change',
            label: Container(
                padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  'Chg',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  overflow: TextOverflow.ellipsis,
                ))),
        GridColumn(
            columnName: 'perchange',
            label: Container(
                padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  '%Chg',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  overflow: TextOverflow.ellipsis,
                ))),
        GridColumn(
            columnName: 'val',
            label: Container(
                padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  'Val',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                ))),
        GridColumn(
            columnName: 'vol',
            label: Container(
                padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  'Vol',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                ))),
      ],
    );
  }

  @override
  void deactivate() {
    print("HienDB priceboard deactivate");
    if (PriceboardBlocController().priceboardBloc != null) {
      HubConnectionCustomController().hubConnectioBloc.unSubStockList();
      //  HubConnectionCustomController(). hubConnectioBloc.subStockList(listMarketModel1[selectIndexCode].code);
    }
    super.deactivate();
  }
}

/// An object to set the employee collection data source to the datagrid. This
/// is used to map the employee data to the datagrid widget.
class PriceboardDataSource extends DataGridSource {
  int i = 0;
  //var nfDouble = NumberFormat("###0.00", "vi_VI");

  PriceboardDataSource({required List<DetailStockItem> priceboardData}) {
    _priceboardData = priceboardData
        .map<DataGridRow>((dataItem) => DataGridRow(cells: [
              DataGridCell<DetailStockItem>(
                  columnName: 'indicator', value: dataItem),
              DataGridCell<DetailStockItem>(
                  columnName: 'code', value: dataItem),
              DataGridCell<DetailStockItem>(
                  columnName: 'last', value: dataItem),
              DataGridCell<DetailStockItem>(
                  columnName: 'change', value: dataItem),
              DataGridCell<DetailStockItem>(
                  columnName: 'perchange', value: dataItem),
              DataGridCell<DetailStockItem>(columnName: 'val', value: dataItem),
              DataGridCell<DetailStockItem>(columnName: 'vol', value: dataItem),
            ]))
        .toList();
  }

  List<DataGridRow> _priceboardData = [];

  @override
  List<DataGridRow> get rows => _priceboardData;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(
      cells: row.getCells().map<Widget>(
        (dataGridCell) {
          Color getColor(Color? changedColor) {
            if (dataGridCell.columnName == 'last') {
              DetailStockItem item = dataGridCell.value;
              if (item.lastSalePrice == true) {
                return changedColor!;
              }
            }
            return Colors.transparent;
          }

          TextStyle? getTextStyle() {
            DetailStockItem dataItem = dataGridCell.value;
            if (dataGridCell.columnName == 'indicator' ||
                dataGridCell.columnName == 'last' ||
                dataGridCell.columnName == 'change' ||
                dataGridCell.columnName == 'perchange') {
              if (dataItem.priorClose == dataItem.lastSalePrice ||
                  dataItem.priorClose == null ||
                  dataItem.lastSalePrice == null ||
                  dataItem.lastSalePrice == 0) {
                return GlobalStyles.normalStyle.copyWith(
                  color: ColorConstants().yellow3MBKE,
                  backgroundColor: getColor(ColorConstants().yellow3MBKE),
                );
              }
              if (dataItem.priorClose! < dataItem.lastSalePrice!) {
                return GlobalStyles.normalStyle.copyWith(
                  color: dataItem.lastSalePrice == true
                      ? Colors.white
                      : ColorConstants().green1MBKE,
                  backgroundColor: getColor(ColorConstants().green1MBKE),
                );
              }
              if (dataItem.priorClose! > dataItem.lastSalePrice!) {
                return GlobalStyles.normalStyle.copyWith(
                  color: dataItem.lastSalePrice == true
                      ? Colors.white
                      : ColorConstants().red1MBKE,
                  backgroundColor: getColor(ColorConstants().red1MBKE),
                );
              }
            }
            /*if (dataGridCell.columnName == 'change' ||
                dataGridCell.columnName == 'perchange') {
              return GlobalStyles.boldStyle.copyWith(
                color: (dataItem.changedChange == true)
                    ? ColorConstants().grey1MBKE
                    : ColorConstants().grey6MBKE,
                backgroundColor: getColor(null),
              );
            }*/
            if (dataGridCell.columnName == 'val') {
              return GlobalStyles.boldStyle.copyWith(
                color: (dataItem.totalValue == true)
                    ? ColorConstants().grey1MBKE
                    : ColorConstants().grey6MBKE,
                backgroundColor: getColor(null),
              );
            }

            if (dataGridCell.columnName == 'vol') {
              return GlobalStyles.boldStyle.copyWith(
                color: (dataItem.totalShares == true)
                    ? ColorConstants().grey1MBKE
                    : ColorConstants().grey6MBKE,
                backgroundColor: getColor(null),
              );
            }

            return GlobalStyles.boldStyle.copyWith(
              color: ColorConstants().grey1MBKE,
              backgroundColor: getColor(null),
            );
          }

          AutoSizeText getTextChild() {
            DetailStockItem dataItem = dataGridCell.value;
            String textChild = "";
            if (dataGridCell.columnName == 'code') {
              textChild = dataItem.stockSymbol ?? "";
            }
            if (dataGridCell.columnName == 'last') {
              textChild = nfDouble.format((dataItem.lastSalePrice ?? 0) / 1000);
            }
            if (dataGridCell.columnName == 'change') {
              String sign = "";
              if ((dataItem.change ?? 0) > 0) {
                sign = "+";
              }
              textChild =
                  "${sign}${nfDouble.format((dataItem.change ?? 0) / 1000)}";
            }
            if (dataGridCell.columnName == 'perchange') {
              String sign = "";
              if ((dataItem.changePercent ?? 0) > 0) {
                sign = "+";
              }
              textChild = "${sign}${nfDouble.format(dataItem.changePercent)}%";
            }
            if (dataGridCell.columnName == 'val') {
              textChild = (dataItem.totalValue ?? 0).kMBGenerator();
            }
            if (dataGridCell.columnName == 'vol') {
              textChild = (dataItem.totalShares ?? 0).kMBGenerator();
            }
            return AutoSizeText(
              textChild,
              maxFontSize: 18,
              minFontSize: 14,
              style: getTextStyle(),
            );
          }

          return Container(
            alignment: (dataGridCell.columnName == 'val' ||
                    dataGridCell.columnName == 'vol')
                ? Alignment.centerRight
                : Alignment.center,
            padding: dataGridCell.columnName == 'indicator'
                ? EdgeInsets.all(1.0)
                : EdgeInsets.all(8.0),
            child: dataGridCell.columnName == 'indicator'
                ? Container(
                    color: getTextStyle()?.color,
                  )
                : getTextChild(),
          );
        },
      ).toList(),
    );
  }
}
