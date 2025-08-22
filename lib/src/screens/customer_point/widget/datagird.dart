import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import '../model/datagird_model.dart';

class DataGrid extends StatefulWidget {
  DataGirdModel? dataGirdModel;
  DataGrid({Key? key, required this.dataGirdModel}) : super(key: key);

  @override
  State<DataGrid> createState() => _PriceboardState();
}

class _PriceboardState extends State<DataGrid> {
  late PriceboardDataSource priceboardDataSource;

  final DataGridController _dataGridController = DataGridController();
  @override
  void initState() {
    super.initState();
    List<DataGirdModel> _list = [];
    if (widget.dataGirdModel != null) {
      _list = [widget.dataGirdModel!];
    }

    priceboardDataSource = PriceboardDataSource(priceboardData: _list);
    print("HienDB priceboard init State");

    if (PriceboardBlocController().priceboardBloc != null) {
      HubConnectionCustomController().hubConnectioBloc.unSubStockList();
     HubConnectionCustomController(). hubConnectioBloc.subStockList("VN30");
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
    List<DataGirdModel> _list = [];
    if (widget.dataGirdModel != null) {
      _list = [widget.dataGirdModel!];
    }

    priceboardDataSource = PriceboardDataSource(priceboardData: _list);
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
          DataGirdModel _stockSymbol;
        },
        selectionMode: SelectionMode.multiple,

        source: priceboardDataSource,
        //columnWidthMode: ColumnWidthMode.fitByColumnName,
        horizontalScrollPhysics: const ClampingScrollPhysics(),

        columns: <GridColumn>[
          GridColumn(
              columnName: 'available',
              label: Container(
                  alignment: Alignment.center,
                  child: AutoSizeText(
                    'Tổng điểm tích luỹ',
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ))),
          GridColumn(
              columnName: 'total_redemption',
              label: Container(
                  alignment: Alignment.center,
                  child: AutoSizeText(
                    'Tổng điểm đổi quà',
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ))),
          GridColumn(
              columnName: 'recorded',
              label: Container(
                  alignment: Alignment.center,
                  child: AutoSizeText(
                    'Tổng điểm ghi nhận',
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE),
                  ))),
          GridColumn(
              columnName: 'application',
              label: Container(
                  alignment: Alignment.center,
                  child: AutoSizeText(
                    'Tổng điểm khả dụng',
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

  PriceboardDataSource({required List<DataGirdModel> priceboardData}) {
    _priceboardData = priceboardData
        .map<DataGridRow>((dataItem) => DataGridRow(cells: [
              DataGridCell<DataGirdModel>(
                  columnName: 'available', value: dataItem),
              DataGridCell<DataGirdModel>(
                  columnName: 'total_redemption', value: dataItem),
              DataGridCell<DataGirdModel>(
                  columnName: 'recorded', value: dataItem),
              DataGridCell<DataGirdModel>(
                  columnName: 'application', value: dataItem),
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
          DataGirdModel value = dataGridCell.value;

          return Container(
              alignment: Alignment.center,
              child: AutoSizeText(
                value.application.toString(),
                maxFontSize: 18,
                minFontSize: 14,
                style: GlobalStyles.normalStyle.copyWith(
                    color: Colors.white, backgroundColor: Colors.transparent),
              ));
        },
      ).toList(),
    );
  }
}
