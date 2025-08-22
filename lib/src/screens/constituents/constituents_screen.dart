import 'package:flutter/material.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:msvn/main.dart';

class Constituents extends StatefulWidget {
  String marketName;
  Constituents({Key? key, required this.marketName}) : super(key: key);

  @override
  State<Constituents> createState() => _PriceboardState();
}

class _PriceboardState extends State<Constituents> {
  final DataGridController _dataGridController = DataGridController();
  late PriceboardDataSource priceboardDataSource;

  @override
  void initState() {
    super.initState();
    priceboardDataSource = PriceboardDataSource(priceboardData: []);
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PriceboardBloc>().state;
    return Scaffold(
      body: _body(state),
    );
  }

  Widget _body(PriceboardState state) {
    if (state is PriceboardLoaded) {
      priceboardDataSource = PriceboardDataSource(priceboardData: state.items);
        return SfDataGrid(
          controller: _dataGridController,
        // onSelectionChanging: (addedRows, removedRows) {
        //   print("vô ");

        //   // Navigator.pushNamed(
        //   //   context,
        //   //   "/sharedetail",
        //   //   arguments: addedRows,
        //   // );

        //   return true;
        // },
        onCellTap: (ssss) {
          var _stockSymbol = ssss.rowColumnIndex.rowIndex;

          // _dataGridController.selectedRow!.getCells()[0].value;

          var _selectedIndex = _dataGridController.selectedIndex;
          print("cel: " +
              _selectedIndex.toString() +
              " " +
              "row: " +
              _stockSymbol.toString());
          //SelectedRow

          // Navigator.pushNamed(context, '/sharedetail', arguments: _stockSymbol);
        },

        selectionMode: SelectionMode.singleDeselect,
        // onSelectionChanging: (addedRows, removedRows) {
        //   removedRows.length!=0;
        // print(removedRows[0].getCells()[0].value);
        //   return true;
        // },
        onSelectionChanged:
            (List<DataGridRow> addedRows, List<DataGridRow> removedRows) {
          var _stockSymbol = "";
          if (removedRows.length != 0) {
            _stockSymbol = removedRows[0].getCells()[0].value;
          } else {
            _stockSymbol = _dataGridController.selectedRow!.getCells()[0].value;
            _stockSymbol = _stockSymbol;
          }

          print("removedRows.length: " + _stockSymbol.toString());

          //SelectedRow

          Navigator.pushNamed(context, '/sharedetail', arguments: _stockSymbol);
        },

        source: priceboardDataSource,
        //columnWidthMode: ColumnWidthMode.fill,
        horizontalScrollPhysics: const ClampingScrollPhysics(),
        frozenColumnsCount: 1,
        columns: <GridColumn>[
          GridColumn(
              columnName: 'code',
              label: Container(
                  padding: EdgeInsets.all(16.0),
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
          GridColumn(
            visible: false,
            columnName: 'priorClose',
            label: Container(
              padding: EdgeInsets.all(16.0),
              alignment: Alignment.center,
              child: AutoSizeText(
                'priorClose',
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey1MBKE),
              ),
            ),
          ),
          GridColumn(
            visible: false,
            columnName: 'lastSalePrice',
            label: Container(
              padding: EdgeInsets.all(16.0),
              alignment: Alignment.center,
              child: AutoSizeText(
                'lastSalePrice',
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants().grey1MBKE),
              ),
            ),
          ),
        ],
      );
      /*return ListView(
        children: state.items
            .map(
              (item) => PriceboardItemListTile(item: item),
            )
            .toList(),
      );*/
    }
    if (state is PriceboardError) {
      return AutoSizeText(state.message);
    }
    return const Center(child: CircularProgressIndicator());
  }
}

/// An object to set the employee collection data source to the datagrid. This
/// is used to map the employee data to the datagrid widget.
class PriceboardDataSource extends DataGridSource {
  int i = 0;
  //var nfDouble = NumberFormat("###0.00", "vi_VI");
  String comparePrice(num? priorClose, num? lastSalePrice) {
    try {
      if (lastSalePrice == 0) {
        return "PLAIN";
      } else if (priorClose! > lastSalePrice!) {
        return "DOWN";
      } else if (priorClose < lastSalePrice) {
        return "UP";
      } else if (lastSalePrice == 0) {
        return "PLAIN";
      } else {
        return "PLAIN";
      }
    } catch (e) {
      return "PLAIN";
    }
  }

  /// Creates the employee data source class with required details.
  PriceboardDataSource({required List<PriceboardItemModel> priceboardData}) {
    _priceboardData = priceboardData.map<DataGridRow>((dataItem) {
      if (dataItem.stockSymbol == "VNM") {}
      return DataGridRow(cells: [
        DataGridCell<String>(columnName: 'code', value: dataItem.stockSymbol),
        DataGridCell<String>(
            columnName: 'last',
            value: nfDouble.format((dataItem.lastSalePrice ?? 0) / 1000)),
        DataGridCell<String>(
            columnName: 'change',
            value: nfDouble.format((dataItem.change ?? 0) / 1000)),
        DataGridCell<String>(
            columnName: 'perchange',
            value: "${nfDouble.format(dataItem.changePercent)}%"),
        DataGridCell<String>(
            columnName: 'val', value: dataItem.totalValue.toString()),
        DataGridCell<String>(
            columnName: 'vol', value: dataItem.totalShares.toString()),
        // luôn nằm cuối cùng
        DataGridCell<num>(columnName: 'priorClose', value: dataItem.priorClose),
        DataGridCell<num>(
            columnName: 'lastSalePrice', value: dataItem.lastSalePrice),
      ]);
    }).toList();
  }

  List<DataGridRow> _priceboardData = [];

  @override
  List<DataGridRow> get rows => _priceboardData;
  List<Widget> _customGridRow(DataGridRow row) {
    List<Widget> cells = [];
    for (int i = 0; i < row.getCells().length; i++) {
      if (i == 0) {
        cells.add(Padding(
          padding: const EdgeInsets.only(left: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                  margin: EdgeInsets.only(left: 5),
                  width: 3,
                  color: comparePrice(
                              row.getCells()[row.getCells().length - 2].value,
                              row
                                  .getCells()[row.getCells().length - 1]
                                  .value) ==
                          "UP"
                      ? ColorConstants().green1MBKE
                      : comparePrice(
                                  row
                                      .getCells()[row.getCells().length - 2]
                                      .value,
                                  row
                                      .getCells()[row.getCells().length - 1]
                                      .value) ==
                              "DOWN"
                          ? ColorConstants().red1MBKE
                          : ColorConstants().yellow3MBKE),
              Container(
                alignment: Alignment.center,
                padding: EdgeInsets.all(8.0),
                child: AutoSizeText(
                  row.getCells()[i].value.toString(),
                  maxFontSize: 18,
                  minFontSize: 14,
                  style: GlobalStyles.boldStyle.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ));
      } else {
        if (row.getCells()[i].columnName != "last" &&
            row.getCells()[i].columnName != "change" &&
            row.getCells()[i].columnName != "perchange") {
          cells.add(Container(
            alignment: Alignment.center,
            padding: EdgeInsets.all(8.0),
            child: AutoSizeText(
              row.getCells()[i].value.toString(),
              maxFontSize: 18,
              minFontSize: 14,
              style: GlobalStyles.boldStyle.copyWith(color: Colors.white),
            ),
          ));
        } else {
          cells.add(Container(
            alignment: Alignment.center,
            padding: EdgeInsets.all(8.0),
            child: AutoSizeText(
              row.getCells()[i].value.toString(),
              maxFontSize: 18,
              minFontSize: 14,
              style: GlobalStyles.boldStyle.copyWith(
                  color: comparePrice(
                              row.getCells()[row.getCells().length - 2].value,
                              row
                                  .getCells()[row.getCells().length - 1]
                                  .value) ==
                          "UP"
                      ? ColorConstants().green1MBKE
                      : comparePrice(
                                  row
                                      .getCells()[row.getCells().length - 2]
                                      .value,
                                  row
                                      .getCells()[row.getCells().length - 1]
                                      .value) ==
                              "DOWN"
                          ? ColorConstants().red1MBKE
                          : ColorConstants().yellow3MBKE),
            ),
          ));
        }
      }
    }
    return cells;
  }

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(cells: _customGridRow(row)
        // row.getCells().map<Widget>((e) {
        //   print(comparePrice(row.getCells()[row.getCells().length - 2].value,
        //       row.getCells()[row.getCells().length - 1].value));
        //   return Container(
        //     alignment: Alignment.center,
        //     padding: EdgeInsets.all(8.0),
        //     child: AutoSizeText(
        //       e.value.toString(),
        //       style: GlobalStyles.boldStyle.copyWith(
        //           color: comparePrice(
        //                       row.getCells()[row.getCells().length - 2].value,
        //                       row.getCells()[row.getCells().length - 1].value) ==
        //                   "UP"
        //               ? Colors.green
        //               : Colors.red),
        //     ),
        //   );
        // }).toList(),
        );
  }
}
