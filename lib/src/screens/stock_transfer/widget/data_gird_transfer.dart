import 'dart:math';

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:msvn/main.dart';

import 'dialog_stock_transfer.dart';

class DataGiridTransferTab extends StatefulWidget {
  DataGiridTransferTab({
    super.key,
  });

  @override
  State<DataGiridTransferTab> createState() => _DataGiridSummaryState();
}

class _DataGiridSummaryState extends State<DataGiridTransferTab> {
  @override
  Widget build(BuildContext context) {
    return SfDataGridTheme(
      data: SfDataGridThemeData(
          headerColor: ColorConstants().black1MBKE.withOpacity(0.3)),
      child: SfDataGrid(
          columnWidthMode: ColumnWidthMode.fitByColumnName,
          horizontalScrollPhysics: const ClampingScrollPhysics(),
          source: BranchDataGridSource(branches: ["Duy"], context: context),
          // rowHeight: 150.0,
          allowSorting: true,
          columns: <GridColumn>[
            GridColumn(
              columnName: 'symbol',
              label: Container(
                alignment: Alignment.center,
                child: Text(
                  LocaleKeys.symbol.tr(),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  softWrap: true,
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants.grey1MBKED, fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            GridColumn(
              columnName: 'vol',
              label: Container(
                alignment: Alignment.center,
                child: Text(
                  LocaleKeys.avai.tr(),
                  softWrap: true,
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants.grey1MBKED, fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            GridColumn(
              columnName: 'price',
              label: Container(
                alignment: Alignment.center,
                child: Text(
                  "Transfer vol",
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  softWrap: true,
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants.grey1MBKED, fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            GridColumn(
                columnName: 'investVal',
                label: Text(
                  LocaleKeys.action.tr(),
                  softWrap: true,
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants.grey1MBKED, fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                )),
          ]),
    );
  }
}

class Employee {
  /// Creates the employee class with required details.
  Employee({
    required this.symbol,
  });

  /// Id of an employee.
  String symbol;

  /// Name of an employee.
}

class BranchDataGridSource extends DataGridSource {
  /// Creates the customer data source class with required details.
  BranchDataGridSource({required this.branches, required this.context}) {
    // customerInfo = getEmployeeData(branches, context);
    buildDataGridRows();
  }

  /// Determine to decide whether the platform is web or desktop.
  List<String> branches;
  BuildContext context;

  /// Instance of DataGridRow.
  List<DataGridRow> dataGridRows = <DataGridRow>[];

  /// Instance of customer info.
  List<Employee> customerInfo = [Employee(symbol: "Duy")];

  /// Building DataGridRows
  void buildDataGridRows() {
    Random random = new Random();
    dataGridRows = customerInfo.map<DataGridRow>((Employee dataGridRow) {
      return DataGridRow(cells: <DataGridCell>[
        DataGridCell<String>(columnName: 'symbol', value: dataGridRow.symbol),
        DataGridCell<Widget>(
          columnName: 'vol',
          value: Text(
            (random.nextInt(90) + 10).toString(),
            textAlign: TextAlign.center,
            maxLines: 2,
            softWrap: true,
            style: GlobalStyles.normalStyle
                .copyWith(color: ColorConstants.white1MBKED, fontSize: 14),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        DataGridCell<Widget>(
          columnName: 'price',
          value: Container(
            height: 25,
            width: 70,
            decoration: BoxDecoration(
              border: Border.all(
                width: 1.0,
                color: ColorConstants.grey1MBKED,
              ),
            ),
          ),
        ),
        DataGridCell<Widget>(
            columnName: 'investVal',
            value: InkWell(
              onTap: () {
                showDialog(
                    context: context,
                    builder: (context) => DialogStockTransfer());
              },
              child: Text(
                "Transfer",
                textAlign: TextAlign.center,
                maxLines: 2,
                softWrap: true,
                style: GlobalStyles.normalStyle.copyWith(
                  color: ColorConstants().mainColor,
                  fontSize: 14,
                  decoration: TextDecoration.underline,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            )),
        // DataGridCell<Widget>(columnName: 'pl', value: ),
      ]);
    }).toList(growable: false);
  }

  // Overrides

  @override
  List<DataGridRow> get rows => dataGridRows;

  Widget _buildDealer(dynamic value) {
    return Center(
      child: value,
    );
  }

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    final int rowIndex = dataGridRows.indexOf(row);
    Color backgroundColor = Colors.transparent;
    if ((rowIndex % 2) != 0) {
      backgroundColor = ColorConstants().black1MBKE.withOpacity(0.3);
    }
    return DataGridRowAdapter(color: backgroundColor, cells: <Widget>[
      Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(8.0),
        child: AutoSizeText(
          minFontSize: 8,
          maxFontSize: 12,
          row.getCells()[0].value.toString(),
          overflow: TextOverflow.ellipsis,
          style: GlobalStyles.boldStyle.copyWith(
            color: Colors.white,
          ),
        ),
      ),
      _buildDealer(row.getCells()[1].value),
      _buildDealer(row.getCells()[2].value),
      _buildDealer(row.getCells()[3].value),
    ]);
  }
}
