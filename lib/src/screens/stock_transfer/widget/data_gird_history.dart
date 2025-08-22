import 'dart:math';

import 'package:flutter/material.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:msvn/main.dart';

import 'dialog_stock_transfer.dart';

class DataGiridHistoryTab extends StatefulWidget {
  DataGiridHistoryTab({
    super.key,
  });

  @override
  State<DataGiridHistoryTab> createState() => _DataGiridSummaryState();
}

class _DataGiridSummaryState extends State<DataGiridHistoryTab> {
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
              columnName: 'time',
              label: Container(
                alignment: Alignment.center,
                child: Text(
                  LocaleKeys.time.tr(),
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
              columnName: 'to',
              label: Container(
                alignment: Alignment.center,
                child: Text(
                  "To",
                  softWrap: true,
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants.grey1MBKED, fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            GridColumn(
              columnName: 'sym',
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
              label: Text(
                LocaleKeys.vol.tr(),
                softWrap: true,
                style: GlobalStyles.boldStyle
                    .copyWith(color: ColorConstants.grey1MBKED, fontSize: 14),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            GridColumn(
                columnName: 'status',
                label: Text(
                  LocaleKeys.status.tr(),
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
        DataGridCell<String>(
            columnName: 'time', value: convertDateDateTime(DateTime.now())),
        DataGridCell<Widget>(
          columnName: 'to',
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
          columnName: 'sym',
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
            columnName: 'vol',
            value: Text( 
              (random.nextInt(90) + 10).toString(),
              textAlign: TextAlign.center,
              maxLines: 2,
              softWrap: true,
              style: GlobalStyles.normalStyle.copyWith(
                color: ColorConstants().white1MBKE,
                fontSize: 14,
              ),
              overflow: TextOverflow.ellipsis,
            )),
        DataGridCell<Widget>(
          columnName: 'status',
          value: Text(
            "Finish at MBKE",
            textAlign: TextAlign.center,
            maxLines: 2,
            softWrap: true,
            style: GlobalStyles.normalStyle
                .copyWith(color: ColorConstants.green1MBKED, fontSize: 14),
            overflow: TextOverflow.ellipsis,
          ),
        ),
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
      _buildDealer(row.getCells()[4].value),
    ]);
  }
}
