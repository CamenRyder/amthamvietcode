import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/manage_device/model/manage_device_model.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_core/theme.dart';

class ManageDeviceDataGrid extends StatefulWidget {
  List<ManageDeviceModel> listManageDeviceModel;
  ManageDeviceDataGrid({super.key, required this.listManageDeviceModel});

  @override
  State<ManageDeviceDataGrid> createState() =>
      _StatistocalGroupOrderDataGridState();
}

class _StatistocalGroupOrderDataGridState extends State<ManageDeviceDataGrid> {
  late PriceboardDataSource source;
  final DataGridController _dataGridController = DataGridController();
  @override
  void initState() {
    // TODO: implement initState
    source = PriceboardDataSource(priceboardData: widget.listManageDeviceModel);
    // source.dataGridRows[0];
    // setState(() {
    //   source;
    // });
    // print(source[2].toString());

    super.initState();
  }

  DataGridController getDataGridController() {
    _dataGridController.selectedRows.add(source[0]);
    return _dataGridController;
  }

  Widget build(BuildContext context) {
    source = PriceboardDataSource(priceboardData: widget.listManageDeviceModel);
    for (int i = 0; i < widget.listManageDeviceModel.length; i++) {
      _dataGridController.selectedRows.add(source.dataGridRows[i]);
    }

    return _body();
  }

  Widget _body() {
    //   if (widget.toDayNewListOrderResponse != null) {
    //   for (int i = 0; i < _dataGridController.selectedRows.length; i++) {
    //     ManageDeviceModel groupOrderModel =
    //         _dataGridController.selectedRows[i].getCells()[0].value;
    //     for (int j = 0; j < widget.listGroupOrderModel.length; j++) {
    //       if (groupOrderModel.id == widget.listGroupOrderModel[j].id) {
    //         print("duy groupOrderModel true");
    //         widget.listGroupOrderModel[j].status =
    //             widget.toDayNewListOrderResponse!.result![i].retCode ?? "";
    //       } else {
    //         print("duy groupOrderModel false");
    //       }
    //     }
    //   }
    // } else {
    //   print("duy toDayNewListOrderResponse false");
    // }
    // _dataGridController.selectedRows.add(source[2]);
    return SfDataGridTheme(
      data: SfDataGridThemeData(
          gridLineColor: ColorConstants().grey6MBKE,
          headerHoverColor: Colors.red,
          filterIconColor: Colors.green,
          rowHoverColor: Colors.blue,
          sortOrderNumberBackgroundColor: Colors.orange,
          headerColor: ColorConstants().grey10MBKE.withOpacity(0.2)),
      child: SfDataGrid(
        gridLinesVisibility: GridLinesVisibility.both,

        headerGridLinesVisibility: GridLinesVisibility.both,

        allowColumnsResizing: true,
        controller: _dataGridController,

        showCheckboxColumn: false, selectionMode: SelectionMode.multiple,
        // selectionManager: Custom
        // onSelectionChanged: ((addedRows, removedRows) {}),
        // onSelectionChanged: ((addedRows, removedRows) {
        //   print(_dataGridController.selectedRows.length.toS)
        //   ;

        //   //  controller.selectedRows.chec
        // }),
        checkboxColumnSettings: DataGridCheckboxColumnSettings(
            showCheckboxOnHeader: true,
            backgroundColor: ColorConstants.darkScaffoldBackgroundColor,
            width: 50),
        source: source, verticalScrollPhysics: NeverScrollableScrollPhysics(),
        columnWidthMode: ColumnWidthMode.fill,
        // tableSummaryRows: getTableSummaryRows(),
        rowHeight: 40,
        onSelectionChanged: (details, remove) {
          List<ManageDeviceModel> _listGroupOrder = [];
          for (int i = 0; i < _dataGridController.selectedRows.length; i++) {
            _listGroupOrder
                .add(_dataGridController.selectedRows[i].getCells()[0].value);
          }
          // widget.onCheckbox(_listGroupOrder);
        },
        columnWidthCalculationRange: ColumnWidthCalculationRange.allRows,
        // horizontalScrollPhysics: const ClampingScrollPhysics(),
        // frozenColumnsCount: 1,
        columnSizer: ColumnSizer(),
        columns: <GridColumn>[
          // GridColumn(
          //     // visible: false,
          //     autoFitPadding: const EdgeInsets.all(1),
          //     // width: GetSize().getWidth(context) * 3 / 8,
          //     columnName: 'checkbox',
          //     label: SizedBox()),
          GridColumn(
            // width: GetSize().getWidth(context) * 3 / 8,
            columnName: 'name',
            label: Center(
              child: AutoSizeText(
                "Tên thiết bị",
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

          GridColumn(
            columnName: 'type',
            label: Container(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
              child: Center(
                child: AutoSizeText(
                  "Loại thiết bị",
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
            columnName: 'date',
            label: Container(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
              child: Center(
                child: AutoSizeText(
                  "Ngày đăng ký",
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
  PriceboardDataSource({required List<ManageDeviceModel> priceboardData}) {
    dataGridRows = [];
    dataGridRows = priceboardData
        .map<DataGridRow>((dataItem) => DataGridRow(cells: [
              // DataGridCell<ManageDeviceModel>(
              //     columnName: 'check', value: dataItem),

              DataGridCell<ManageDeviceModel>(
                  columnName: 'name', value: dataItem),
              DataGridCell<ManageDeviceModel>(
                  columnName: 'type', value: dataItem),
              DataGridCell<ManageDeviceModel>(
                  columnName: 'date', value: dataItem),
              DataGridCell<ManageDeviceModel>(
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
            ManageDeviceModel dataItem = dataGridCell.value;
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
            if (dataGridCell.columnName == 'name') {
              return Center(
                child: AutoSizeText(
                  dataItem.name.toString(),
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
                  dataItem.type.toString(),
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
                  dataItem.date,
                  maxFontSize: 12,
                  minFontSize: 8,
                  style: GlobalStyles.normalStyle
                      .copyWith(color: ColorConstants().white1MBKE),
                ),
              );
            }
            if (dataGridCell.columnName == 'status') {
              return Center(
                child: AutoSizeText(
                  LocaleKeys.pending.tr(),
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
                dataItem.status.toString(),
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
