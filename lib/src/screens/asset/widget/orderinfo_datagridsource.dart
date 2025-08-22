/// Dart import
import 'dart:math' as math;

import 'package:auto_size_text/auto_size_text.dart';

/// Packages import
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/enums/text_stock_exchange_type.dart';
import 'package:msvn/src/screens/asset/widget/model.dart';
import 'package:msvn/src/screens/stock_exchange/widget/custom_text.dart';

/// DataGrid import
// ignore: depend_on_referenced_packages
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

/// Set customer's data collection to data grid source.
///
///
///

class Employee {
  /// Creates the employee class with required details.
  Employee(this.symbol, this.vol, this.price, this.invest, this.pl);

  /// Id of an employee.
  final String symbol;

  /// Name of an employee.
  final Widget vol;

  /// Salary of an employee.
  final Widget price;
  final Widget invest;
  final Widget pl;
}

Widget action(Portfolio portfolio, BuildContext context) {
  return Center(
    child: Row(children: [
      TextButton(
        onPressed: () {},
        child: Text(
          'edit',
          style: GlobalStyles.boldStyle
              .copyWith(color: Colors.white, fontSize: 15),
        ),
        style: TextButton.styleFrom(backgroundColor: Colors.green),
      ),
      SizedBox(
        width: 10,
      ),
      TextButton(
        onPressed: () {},
        child: Text(
          "delete",
          style: GlobalStyles.boldStyle
              .copyWith(color: Colors.white, fontSize: 15),
        ),
        style: TextButton.styleFrom(backgroundColor: Colors.red),
      )
    ]),
  );
}

Widget widgetText(
    num title,
    num value,
    bool isDouble,
    bool isRaito,
    TextStockExchangeType? textStockExchangeType1,
    TextStockExchangeType? textStockExchangeType2) {
  return SizedBox(
    width: 150,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
      child:
          Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        CustomTextStockExchange(
            text: isDouble
                ? title.convertDoubleNumberZero()
                : title.convertNumberZero(),
            textStockExchangeType: textStockExchangeType1 == null
                ? value > 0
                    ? TextStockExchangeType.UP
                    : value < 0
                        ? TextStockExchangeType.DOWN
                        : TextStockExchangeType.PLAIN
                : textStockExchangeType1),
        Container(height: 0.1, color: ColorConstants().grey6MBKE),
        CustomTextStockExchange(
          text: isDouble
              ? value.convertDoubleNumberZero() + (isRaito ? "%" : "")
              : value.convertNumberZero() + (isRaito ? "%" : ""),
          textStockExchangeType: textStockExchangeType2 == null
              ? value > 0
                  ? TextStockExchangeType.UP
                  : value < 0
                      ? TextStockExchangeType.DOWN
                      : TextStockExchangeType.PLAIN
              : textStockExchangeType2,
        ),
      ]),
    ),
  );
}

Widget widgetText1(
    String title, String value, TextStockExchangeType textStockExchangeType) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
    child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      CustomTextStockExchange(
          text: title, textStockExchangeType: TextStockExchangeType.UP),
      CustomTextStockExchange(
        text: value,
        textStockExchangeType: TextStockExchangeType.DOWN,
      ),
    ]),
  );
}

List<Employee> getEmployeeData(
    List<Portfolio> portfolios, BuildContext context) {
  List<Employee> employes = [];
  for (int i = 0; i < portfolios.length; i++) {
    employes.add(Employee(
        portfolios[i].symbol,
        widgetText(portfolios[i].vol, portfolios[i].avai, false, false,
            TextStockExchangeType.NORMAL, TextStockExchangeType.NORMAL),
        widgetText(portfolios[i].aPrice, portfolios[i].mPrice, false, false,
            TextStockExchangeType.NORMAL, TextStockExchangeType.NORMAL),
        widgetText(portfolios[i].investVal, portfolios[i].marketVal, false,
            false, TextStockExchangeType.NORMAL, TextStockExchangeType.NORMAL),
        widgetText(
            portfolios[i].pl, portfolios[i].ratioPL, true, true, null, null)));
  }
  return employes;
}

class BranchDataGridSource extends DataGridSource {
  /// Creates the customer data source class with required details.
  BranchDataGridSource({required this.branches, required this.context}) {
    customerInfo = getEmployeeData(branches, context);
    buildDataGridRows();
  }

  /// Determine to decide whether the platform is web or desktop.
  List<Portfolio> branches;
  BuildContext context;

  /// Instance of DataGridRow.
  List<DataGridRow> dataGridRows = <DataGridRow>[];

  /// Instance of customer info.
  List<Employee> customerInfo = <Employee>[];

  /// Building DataGridRows
  void buildDataGridRows() {
    dataGridRows = customerInfo.map<DataGridRow>((Employee dataGridRow) {
      return DataGridRow(cells: <DataGridCell>[
        DataGridCell<String>(columnName: 'symbol', value: dataGridRow.symbol),
        DataGridCell<Widget>(columnName: 'vol', value: dataGridRow.vol),
        DataGridCell<Widget>(columnName: 'price', value: dataGridRow.price),
        DataGridCell<Widget>(
            columnName: 'investVal', value: dataGridRow.invest),
        DataGridCell<Widget>(columnName: 'pl', value: dataGridRow.pl),
      ]);
    }).toList(growable: false);
  }

  // Overrides

  @override
  List<DataGridRow> get rows => dataGridRows;

  Widget _buildDealer(dynamic value) {
    return Container(
      alignment: Alignment.center,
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
      _buildDealer(row.getCells()[4].value)
    ]);
  }
}
