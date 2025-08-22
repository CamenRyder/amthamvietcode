import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/place_order/model/group_order_model.dart';
import 'package:shared/modules/order_book/model/to_day_new_list_order_moldel.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_core/theme.dart';

class StatistocalGroupOrderDataGrid extends StatefulWidget {
  List<GroupOrderModel> listGroupOrderModel;
  ToDayNewListOrderResponse? toDayNewListOrderResponse;
  Function(List<GroupOrderModel>) onCheckbox;
  StatistocalGroupOrderDataGrid(
      {super.key,
      required this.listGroupOrderModel,
      this.toDayNewListOrderResponse,
      required this.onCheckbox});

  @override
  State<StatistocalGroupOrderDataGrid> createState() =>
      _StatistocalGroupOrderDataGridState();
}

class _StatistocalGroupOrderDataGridState
    extends State<StatistocalGroupOrderDataGrid> {
  late PriceboardDataSource source;
  final DataGridController _dataGridController = DataGridController();
  @override
  void initState() {
    // TODO: implement initState
    source = PriceboardDataSource(priceboardData: widget.listGroupOrderModel);
    source.dataGridRows[0];
    // setState(() {
    //   source;
    // });
    // print(source[2].toString());
    for (int i = 0; i < widget.listGroupOrderModel.length; i++) {
      _dataGridController.selectedRows.add(source.dataGridRows[i]);
    }

    super.initState();
  }

  DataGridController getDataGridController() {
    _dataGridController.selectedRows.add(source[0]);
    return _dataGridController;
  }

  Widget build(BuildContext context) {
    return _body();
  }

  Widget _body() {
    if (widget.toDayNewListOrderResponse != null) {
      for (int i = 0; i < _dataGridController.selectedRows.length; i++) {
        GroupOrderModel groupOrderModel =
            _dataGridController.selectedRows[i].getCells()[0].value;
        for (int j = 0; j < widget.listGroupOrderModel.length; j++) {
          if (groupOrderModel.id == widget.listGroupOrderModel[j].id) {
            print("duy groupOrderModel true " +
                j.toString() +
                "retcode " +
                widget.toDayNewListOrderResponse!.result![i].retCode
                    .toString());
            widget.listGroupOrderModel[j].status =
                widget.toDayNewListOrderResponse!.result![i].retCode ?? "";
            break;
          } else {
            print("duy groupOrderModel false " + j.toString());
            //  widget.listGroupOrderModel[j].status = "-2";
          }
        }
      }
      for (int i = 0; i < widget.listGroupOrderModel.length; i++) {
        if (widget.listGroupOrderModel[i].status == "-1") {
          widget.listGroupOrderModel[i].status = "-2";
        }
      }
      // for(int i=0;i<widget)
    } else {
      print("duy toDayNewListOrderResponse false");
    }

    // _dataGridController.selectedRows.add(source[2]);
    return SfDataGridTheme(
      data: SfDataGridThemeData(
          // rowHoverColor: ColorConstants().grey16MBKE,
          // filterIconColor: Colors.blue,
          gridLineColor: ColorConstants().grey16MBKE.withOpacity(0.2),
          headerColor: ColorConstants().grey16MBKE.withOpacity(0.1)),
      child: SfDataGrid(
        headerGridLinesVisibility: GridLinesVisibility.both,
        gridLinesVisibility: GridLinesVisibility.both,
        // checkboxShape: RoundedRectangleBorder(
        //     borderRadius: BorderRadius.all(Radius.circular(15))),

        controller: _dataGridController,
        showCheckboxColumn: true,
        selectionMode: SelectionMode.multiple,
        // selectionManager: Custom
        // onSelectionChanged: ((addedRows, removedRows) {}),
        // onSelectionChanged: ((addedRows, removedRows) {
        //   print(_dataGridController.selectedRows.length.toS)
        //   ;

        //   //  controller.selectedRows.chec
        // }),

        // checkboxColumnSettings: DataGridCheckboxColumnSettings(
        //     // label: Text("duy"),
        //     showCheckboxOnHeader: true,
        //     backgroundColor: ColorConstants.darkScaffoldBackgroundColor,
        //     width: 50),

        source: source, verticalScrollPhysics: NeverScrollableScrollPhysics(),
        columnWidthMode: ColumnWidthMode.fill,

        // tableSummaryRows: getTableSummaryRows(),
        rowHeight: 40,
        onSelectionChanged: (details, remove) {
          List<GroupOrderModel> _listGroupOrder = [];
          for (int i = 0; i < _dataGridController.selectedRows.length; i++) {
            _listGroupOrder
                .add(_dataGridController.selectedRows[i].getCells()[0].value);
          }
          widget.onCheckbox(_listGroupOrder);
        },
        columnWidthCalculationRange: ColumnWidthCalculationRange.allRows,
        // horizontalScrollPhysics: const ClampingScrollPhysics(),
        // frozenColumnsCount: 1,
        columnSizer: ColumnSizer(),
        columns: <GridColumn>[
          GridColumn(
            // width: GetSize().getWidth(context) * 3 / 8,
            width: 35,
            columnName: 'id',
            label: Center(
              child: AutoSizeText(
                LocaleKeys.id.tr(),
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
                maxFontSize: 14,
                minFontSize: 10,
                style: GlobalStyles.normalStyle.copyWith(
                  color: ColorConstants().grey6MBKE,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
          // GridColumn(
          //   columnName: 'check',
          //   label: Container(
          //     padding: EdgeInsets.only(left: 8.0, right: 8.0),
          //     child: Center(
          //       child: AutoSizeText(
          //         "",
          //         overflow: TextOverflow.clip,
          //         textAlign: TextAlign.center,
          //         maxFontSize: 14,
          //         minFontSize: 10,
          //         style: GlobalStyles.normalStyle.copyWith(
          //             color: ColorConstants().grey6MBKE,
          //             fontWeight: FontWeight.normal),
          //       ),
          //     ),
          //   ),
          // ),

          GridColumn(
            columnName: 'vol',
            label: Container(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
              child: Center(
                child: AutoSizeText(
                  LocaleKeys.vol.tr(),
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.center,
                  maxFontSize: 14,
                  minFontSize: 10,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants().grey6MBKE,
                      fontWeight: FontWeight.normal),
                ),
              ),
            ),
          ),
          GridColumn(
            columnName: 'price',
            label: Container(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
              child: Center(
                child: AutoSizeText(
                  LocaleKeys.price.tr(),
                  maxFontSize: 14,
                  minFontSize: 10,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants().grey6MBKE,
                      fontWeight: FontWeight.normal),
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          GridColumn(
            columnName: 'status',
            width: GetSize().getWidth(context) / 2.5,
            label: Container(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
              child: Center(
                child: AutoSizeText(
                  LocaleKeys.status.tr(),
                  maxFontSize: 14,
                  minFontSize: 10,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants().grey6MBKE,
                      fontWeight: FontWeight.normal),
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.center,
                ),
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
  List<DataGridRow> dataGridRows = <DataGridRow>[];
  PriceboardDataSource({required List<GroupOrderModel> priceboardData}) {
    dataGridRows = priceboardData
        .map<DataGridRow>((dataItem) => DataGridRow(cells: [
              // DataGridCell<GroupOrderModel>(
              //     columnName: 'check', value: dataItem),

              DataGridCell<GroupOrderModel>(columnName: 'id', value: dataItem),
              DataGridCell<GroupOrderModel>(columnName: 'vol', value: dataItem),
              DataGridCell<GroupOrderModel>(
                  columnName: 'price', value: dataItem),
              DataGridCell<GroupOrderModel>(
                  columnName: 'status', value: dataItem),
            ]))
        .toList();
  }

  // List<DataGridRow> _priceboardData = [];

  @override
  List<DataGridRow> get rows => dataGridRows;
  Color getColor(Set<MaterialState> states) {
    const Set<MaterialState> interactiveStates = <MaterialState>{
      MaterialState.pressed,
      MaterialState.hovered,
      MaterialState.focused,
    };
    if (states.any(interactiveStates.contains)) {
      return Colors.blue;
    }
    return Colors.red;
  }

  List<bool> checkStatus = [];
  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    // final int rowIndex = _priceboardData.indexOf(row);
    Color backgroundColor = Colors.transparent;
    bool check = false;
    return DataGridRowAdapter(
      color: backgroundColor,
      cells: row.getCells().map<Widget>(
        (dataGridCell) {
          Widget getTextChild() {
            GroupOrderModel dataItem = dataGridCell.value;
            String textChild = "";
            Color colorChild = ColorConstants().white1MBKE;
            // if (dataGridCell.columnName == 'checkbox') {
            //   return Container(
            //     width: 5,
            //     height: 5,
            //     decoration: BoxDecoration(
            //       color: Colors.blue,
            //       shape: BoxShape.circle,
            //     ),
            //   );
            // }
            if (dataGridCell.columnName == 'id') {
              return Center(
                child: AutoSizeText(
                  dataItem.id.toString(),
                  maxFontSize: 12,
                  minFontSize: 8,
                  style: GlobalStyles.normalStyle
                      .copyWith(color: ColorConstants().white1MBKE),
                ),
              );
            }
            if (dataGridCell.columnName == 'vol') {
              return Center(
                child: AutoSizeText(
                  dataItem.vol.convertNumber(),
                  maxFontSize: 12,
                  minFontSize: 8,
                  style: GlobalStyles.normalStyle
                      .copyWith(color: ColorConstants().white1MBKE),
                ),
              );
            }
            if (dataGridCell.columnName == 'price') {
              return Center(
                child: AutoSizeText(
                  dataItem.price.convertDoubleNumber(),
                  maxFontSize: 12,
                  minFontSize: 8,
                  style: GlobalStyles.normalStyle
                      .copyWith(color: ColorConstants().white1MBKE),
                ),
              );
            }
            if (dataGridCell.columnName == 'status') {
              String text = '';
              switch (dataItem.status.toString()) {
                case "-2":
                  text = LocaleKeys.TO_OrderInfo_StatusRejectedTooltip.tr();
                  break;
                case "-1":
                  text = LocaleKeys.waiting_for_progressing.tr();
                  break;
                case "0":
                  text = LocaleKeys.your_order_has_been_received.tr() + "!";
                  break;
                default:
                  getCodeECS(num.parse(dataItem.status));
              }
              return Center(
                child: AutoSizeText(
                  text,
                  overflow: TextOverflow.clip,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  maxFontSize: 12,
                  minFontSize: 8,
                  style: GlobalStyles.normalStyle
                      .copyWith(color: ColorConstants().white1MBKE),
                ),
              );
            }
            // if (dataGridCell.columnName == 'check') {
            //   return Center(
            //     child: Checkbox(
            //       checkColor: Colors.white,
            //       fillColor: MaterialStateProperty.resolveWith(getColor),
            //       value: dataItem.check,
            //       onChanged: (bool? value) {
            //         dataItem.check = value!;
            //       },
            //     ),
            //   );
            // }
            return Center(
              child: AutoSizeText(
                textChild,
                maxFontSize: 12,
                minFontSize: 8,
                style: GlobalStyles.normalStyle.copyWith(color: colorChild),
              ),
            );
          }

          return getTextChild();
        },
      ).toList(),
    );
  }
}
