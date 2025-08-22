import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import '../model/datagird_detail_model.dart';
import '../model/datagird_model.dart';

class DataGirdDetail extends StatefulWidget {
  const DataGirdDetail({Key? key}) : super(key: key);

  @override
  State<DataGirdDetail> createState() => _PriceboardState();
}

class _PriceboardState extends State<DataGirdDetail> {
  late PriceboardDataSource priceboardDataSource;

  final DataGridController _dataGridController = DataGridController();
  @override
  void initState() {
    super.initState();
    priceboardDataSource = PriceboardDataSource(priceboardData: [
      DataGirdDetailModel(
          time: DateTime.now(),
          account: "123232",
          sumValue: 99149129,
          total_converted: 823892)
    ]);

    if (PriceboardBlocController().priceboardBloc != null) {
      HubConnectionCustomController().hubConnectioBloc.unSubStockList();
      HubConnectionCustomController().hubConnectioBloc.subStockList("VN30");
    }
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
    return SfDataGridTheme(
      data: SfDataGridThemeData(headerColor: ColorConstants().grey24MBKE),
      child: SfDataGrid(
        rowHeight: 50,
        gridLinesVisibility: GridLinesVisibility.both,
        headerGridLinesVisibility: GridLinesVisibility.both,
        controller: _dataGridController,
        columnWidthMode: ColumnWidthMode.fill,
        onSelectionChanged:
            (List<DataGridRow> addedRows, List<DataGridRow> removedRows) {
          DataGirdDetailModel _stockSymbol;
        },
        selectionMode: SelectionMode.multiple,

        source: priceboardDataSource,
        //columnWidthMode: ColumnWidthMode.fitByColumnName,
        horizontalScrollPhysics: const ClampingScrollPhysics(),

        columns: <GridColumn>[
          GridColumn(
              columnName: 'time',
              label: Container(
                  alignment: Alignment.center,
                  child: AutoSizeText(
                    'Thời gian',
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ))),
          GridColumn(
              columnName: 'account',
              label: Container(
                  alignment: Alignment.center,
                  child: AutoSizeText(
                    'Tài khoản',
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ))),
          GridColumn(
              columnName: 'sumValue',
              label: Container(
                  alignment: Alignment.center,
                  child: AutoSizeText(
                    'Tổng giá trị',
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ))),
          GridColumn(
              columnName: 'total_converted',
              label: Container(
                  alignment: Alignment.center,
                  child: AutoSizeText(
                    'Tổng điểm quy đổi',
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                    overflow: TextOverflow.ellipsis,
                  ))),
        ],
      ),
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

  PriceboardDataSource({required List<DataGirdDetailModel> priceboardData}) {
    _priceboardData = priceboardData
        .map<DataGridRow>((dataItem) => DataGridRow(cells: [
              DataGridCell<DataGirdDetailModel>(
                  columnName: 'time', value: dataItem),
              DataGridCell<DataGirdDetailModel>(
                  columnName: 'account', value: dataItem),
              DataGridCell<DataGirdDetailModel>(
                  columnName: 'sumValue', value: dataItem),
              DataGridCell<DataGirdDetailModel>(
                  columnName: 'total_converted', value: dataItem),
            ]))
        .toList();
  }

  List<DataGridRow> _priceboardData = [];

  @override
  List<DataGridRow> get rows => _priceboardData;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(
      color: ColorConstants().grey5MBKE,
      cells: row.getCells().map<Widget>(
        (dataGridCell) {
          DataGirdDetailModel value = dataGridCell.value;
          if (dataGridCell.columnName == "time") {
            return Container(
                alignment: Alignment.center,
                child: AutoSizeText(
                  convertDateTimetoString(value.time),
                  maxFontSize: 18,
                  minFontSize: 14,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: Colors.white, backgroundColor: Colors.transparent),
                ));
          } else if (dataGridCell.columnName == "account") {
            return Container(
                alignment: Alignment.center,
                child: AutoSizeText(
                  value.account.toString(),
                  maxFontSize: 18,
                  minFontSize: 14,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: Colors.white, backgroundColor: Colors.transparent),
                ));
          } else if (dataGridCell.columnName == "sumValue") {
            return Container(
                alignment: Alignment.center,
                child: AutoSizeText(
                  value.sumValue.toString(),
                  maxFontSize: 18,
                  minFontSize: 14,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: Colors.white, backgroundColor: Colors.transparent),
                ));
          } else {
            return Container(
                alignment: Alignment.center,
                child: AutoSizeText(
                  value.total_converted.toString(),
                  maxFontSize: 18,
                  minFontSize: 14,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: Colors.white, backgroundColor: Colors.transparent),
                ));
          }
        },
      ).toList(),
    );
  }
}
