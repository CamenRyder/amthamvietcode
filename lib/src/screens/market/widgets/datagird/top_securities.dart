import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

import 'package:msvn/src/screens/market/widgets/datagird/model_datagird.dart';

import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_core/theme.dart';

class TopSecurities extends StatefulWidget {
  List<ModelDataGrid> listmodel;
  TopSecurities({super.key, required this.listmodel});

  @override
  State<TopSecurities> createState() => _TopSecuritiesState();
}

class _TopSecuritiesState extends State<TopSecurities> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _body(),
    );
  }

  Widget _body() {
    return SfDataGridTheme(
      data: SfDataGridThemeData(
          headerColor: ColorConstants().black1MBKE.withOpacity(0.3)),
      child: SfDataGrid(
        source: PriceboardDataSource(priceboardData: widget.listmodel),
        columnWidthMode: ColumnWidthMode.fill, allowSorting: false,
        verticalScrollPhysics: NeverScrollableScrollPhysics(),
        // tableSummaryRows: getTableSummaryRows(),
        rowHeight: 60,
        columnWidthCalculationRange: ColumnWidthCalculationRange.allRows,
        // horizontalScrollPhysics: const ClampingScrollPhysics(),
        // frozenColumnsCount: 1,

        columns: <GridColumn>[
          GridColumn(
            width: GetSize().getWidth(context) * 3 / 8,
            columnName: 'ticket',
            label: Container(
              padding: EdgeInsets.fromLTRB(20, 8, 8, 8),
              alignment: Alignment.centerLeft,
              child: AutoSizeText(
                LocaleKeys.symbol.tr(),
                style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().grey6MBKE,
                    fontWeight: FontWeight.normal),
              ),
            ),
          ),
          GridColumn(
            columnName: 'price',
            label: Container(
              padding: EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: AutoSizeText(
                LocaleKeys.last.tr(),
                style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().grey6MBKE,
                    fontWeight: FontWeight.normal),
              ),
            ),
          ),
          GridColumn(
            columnName: 'change',
            label: Container(
              padding: EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: AutoSizeText(
                "Chg",
                style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().grey6MBKE,
                    fontWeight: FontWeight.normal),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          GridColumn(
            columnName: 'chag',
            label: Container(
              padding: EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: AutoSizeText(
                "% Chg",
                style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().grey6MBKE,
                    fontWeight: FontWeight.normal),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PriceboardDataSource extends DataGridSource {
  int i = 0;
  //var nf = NumberFormat("###0.00", "vi_VI");

  PriceboardDataSource({required List<ModelDataGrid> priceboardData}) {
    _priceboardData = priceboardData
        .map<DataGridRow>((dataItem) => DataGridRow(cells: [
              DataGridCell<ModelDataGrid>(
                  columnName: 'ticket', value: dataItem),
              DataGridCell<ModelDataGrid>(columnName: 'price', value: dataItem),
              DataGridCell<ModelDataGrid>(
                  columnName: 'change', value: dataItem),
              DataGridCell<ModelDataGrid>(
                  columnName: 'isChange', value: dataItem),
            ]))
        .toList();
  }

  List<DataGridRow> _priceboardData = [];

  @override
  List<DataGridRow> get rows => _priceboardData;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    final int rowIndex = _priceboardData.indexOf(row);
    Color backgroundColor = Colors.transparent;
    if ((rowIndex % 2) != 0) {
      backgroundColor = ColorConstants().black1MBKE.withOpacity(0.3);
    }
    return DataGridRowAdapter(
      color: backgroundColor,
      cells: row.getCells().map<Widget>(
        (dataGridCell) {
          Widget getTextChild() {
            ModelDataGrid dataItem = dataGridCell.value;
            String textChild = "";
            Color colorChild = ColorConstants().white1MBKE;
            if (dataGridCell.columnName == 'ticket') {
              return Padding(
                padding: EdgeInsets.only(left: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      dataItem.sympol,
                      style: GlobalStyles.boldStyle
                          .copyWith(color: ColorConstants().white1MBKE),
                    ),
                    AutoSizeText(
                      dataItem.nameCompany,
                      maxFontSize: 12,
                      minFontSize: 10,
                      overflow: TextOverflow.ellipsis,
                      style: GlobalStyles.normalStyle
                          .copyWith(color: ColorConstants.grey6MBKED),
                    )
                  ],
                ),
              );
            }
            if (dataGridCell.columnName == 'price') {
              textChild = dataItem.price.convertDoubleNumber() ?? "";
              if (dataItem.change > 0) {
                colorChild = ColorConstants().green2MBKE;
              } else if (dataItem.change < 0) {
                colorChild = ColorConstants().red1MBKE;
              } else {
                colorChild = ColorConstants().yellow1MBKE;
              }
            }
            if (dataGridCell.columnName == 'change') {
              textChild = ((dataItem.change.convertDoubleNumber()));
              if (dataItem.change > 0) {
                colorChild = ColorConstants().green2MBKE;
              } else if (dataItem.change < 0) {
                colorChild = ColorConstants().red1MBKE;
              } else {
                colorChild = ColorConstants().yellow1MBKE;
              }
            }
            if (dataGridCell.columnName == 'isChange') {
              textChild = (dataItem.isChange + " %");

              if (dataItem.change > 0) {
                colorChild = ColorConstants().green2MBKE;
              } else if (dataItem.change < 0) {
                colorChild = ColorConstants().red1MBKE;
              } else {
                colorChild = ColorConstants().yellow1MBKE;
              }
            }
            return Center(
              child: AutoSizeText(
                textChild,
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.normalStyle.copyWith(color: colorChild),
              ),
            );
            // Color getColor(Color? changedColor) {
            //   if (dataGridCell.columnName == 'last') {
            //     ModelDataGrid item = dataGridCell.value;
            //     if (item.changedLastSalePrice == true) {
            //       return changedColor!;
            //     }
            //   }
            //   return Colors.transparent;
            // }

            // TextStyle? getTextStyle() {
            //   ModelDataGrid dataItem = dataGridCell.value;
            //   // if (dataGridCell.columnName == 'last') {
            //   //   if (dataItem.priorClose == dataItem.lastSalePrice ||
            //   //       dataItem.priorClose == null ||
            //   //       dataItem.lastSalePrice == null ||
            //   //       dataItem.lastSalePrice == 0) {
            //   //     return GlobalStyles.normalStyle.copyWith(
            //   //       color: ColorConstants().yellow3MBKE,
            //   //       backgroundColor: getColor(ColorConstants().yellow3MBKE),
            //   //     );
            //   //   }
            //   //   if (dataItem.priorClose! < dataItem.lastSalePrice!) {
            //   //     return GlobalStyles.normalStyle.copyWith(
            //   //       color: dataItem.changedLastSalePrice == true
            //   //           ? Colors.white
            //   //           : ColorConstants().green1MBKE,
            //   //       backgroundColor: getColor(ColorConstants().green1MBKE),
            //   //     );
            //   //   }
            //   //   if (dataItem.priorClose! > dataItem.lastSalePrice!) {
            //   //     return GlobalStyles.normalStyle.copyWith(
            //   //       color: dataItem.changedLastSalePrice == true
            //   //           ? Colors.white
            //   //           : ColorConstants().red1MBKE,
            //   //       backgroundColor: getColor(ColorConstants().red1MBKE),
            //   //     );
            //   //   }
            //   // }
            //   if (dataGridCell.columnName == 'change' ||
            //       dataGridCell.columnName == 'perchange') {
            //     return GlobalStyles.boldStyle.copyWith(
            //       color: (dataItem.changedChange == true)
            //           ? ColorConstants().grey1MBKE
            //           : ColorConstants().grey6MBKE,
            //       backgroundColor: getColor(null),
            //     );
            //   }
            //   if (dataGridCell.columnName == 'val') {
            //     return GlobalStyles.boldStyle.copyWith(
            //       color: (dataItem.changedTotalValue == true)
            //           ? ColorConstants().grey1MBKE
            //           : ColorConstants().grey6MBKE,
            //       backgroundColor: getColor(null),
            //     );
            //   }

            //   if (dataGridCell.columnName == 'vol') {
            //     return GlobalStyles.boldStyle.copyWith(
            //       color: (dataItem.changedTotalShares == true)
            //           ? ColorConstants().grey1MBKE
            //           : ColorConstants().grey6MBKE,
            //       backgroundColor: getColor(null),
            //     );
            //   }
          }

          return getTextChild();
        },
      ).toList(),
    );
  }
}
