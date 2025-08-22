import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:shared/modules/priceboard/bloc/priceboard/model/FO_TF_MI_Favourite_OrderByResponse.dart';
import 'package:shared/modules/priceboard/bloc/priceboard/model/model_sort_data.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';
import 'package:shared/modules/priceboard/resources/priceboard_repository.dart';
import 'package:shared/modules/priceboard/resources/priceboard_repository_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:shared/globals.dart' as globals;

class DataGridRowStock extends StatefulWidget {
  String listSymbol;
  PriceboardBloc? priceboardBloc;
  DataGridRowStock(
      {Key? key, required this.listSymbol, required this.priceboardBloc})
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
  }
  Future<FO_TF_MI_Favourite_OrderByResponse> check(
      ModelSortData modelSortData) async {
    final PriceboardRepository _priceboardRepository;
    final SharedPreferences sharedPreferences = await prefs;
    String customerId =
        sharedPreferences.getString('userId') ?? globals.accountNo;
    String sessionID =
        sharedPreferences.getString('sessionID') ?? globals.sessionID;
    String url = sharedPreferences.getString("linkURL") ??
        "https://apiapp.yuanta.com.vn/api";
    _priceboardRepository =
        PriceboardRepositoryController().priceboardRepository!;
    final data = await _priceboardRepository.FO_TF_MI_Favourite_OrderBy(
        sessionID, customerId, modelSortData);
    FO_TF_MI_Favourite_OrderByResponse resData =
        FO_TF_MI_Favourite_OrderByResponse.fromJson(data);
    return resData;
  }

  Widget build(BuildContext context) {
    // final state = context.watch<PriceboardBloc>().state;

    return BlocBuilder<PriceboardBloc, PriceboardState>(
      bloc: widget.priceboardBloc,
      builder: (context, state) {
        if (state is PriceboardLoaded) {
          print("Load State");
          priceboardDataSource =
              PriceboardDataSource(priceboardData: state.items);
          return SfDataGrid(
            controller: _dataGridController,
            onSelectionChanged:
                (List<DataGridRow> addedRows, List<DataGridRow> removedRows) {
              PriceboardItemModel _stockSymbol;
              if (removedRows.length != 0) {
                _stockSymbol =
                    removedRows[removedRows.length - 1].getCells()[0].value;
                print("_stockSymbol.stockSymbol: " +
                    _stockSymbol.stockSymbol.toString());
              } else {
                _stockSymbol =
                    _dataGridController.selectedRow!.getCells()[0].value;
                print("_stockSymbol.stockSymbol: " +
                    _stockSymbol.stockSymbol.toString());
              }
              //SelectedRow
              HubConnectionCustomController().hubConnectioBloc.unSubStockList();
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
        if (state is PriceboardError) {
          return AutoSizeText(state.message);
        } else
          return const Center(child: CircularProgressIndicator());
      },
    );
  }

  @override
  void deactivate() {
    print("HienDB priceboard deactivate");
    if (widget.priceboardBloc != null) {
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

  PriceboardDataSource({required List<PriceboardItemModel> priceboardData}) {
    _priceboardData = priceboardData
        .map<DataGridRow>((dataItem) => DataGridRow(cells: [
              DataGridCell<PriceboardItemModel>(
                  columnName: 'indicator', value: dataItem),
              DataGridCell<PriceboardItemModel>(
                  columnName: 'code', value: dataItem),
              DataGridCell<PriceboardItemModel>(
                  columnName: 'last', value: dataItem),
              DataGridCell<PriceboardItemModel>(
                  columnName: 'change', value: dataItem),
              DataGridCell<PriceboardItemModel>(
                  columnName: 'perchange', value: dataItem),
              DataGridCell<PriceboardItemModel>(
                  columnName: 'val', value: dataItem),
              DataGridCell<PriceboardItemModel>(
                  columnName: 'vol', value: dataItem),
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
              PriceboardItemModel item = dataGridCell.value;
              if (item.changedLastSalePrice == true) {
                return changedColor!;
              }
            }
            return Colors.transparent;
          }

          TextStyle? getTextStyle() {
            PriceboardItemModel dataItem = dataGridCell.value;
            if (dataGridCell.columnName == 'indicator' ||
                dataGridCell.columnName == 'last') {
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
                  color: dataItem.changedLastSalePrice == true
                      ? Colors.grey
                      : ColorConstants().green1MBKE,
                  backgroundColor: getColor(ColorConstants().green1MBKE),
                );
              }
              if (dataItem.priorClose! > dataItem.lastSalePrice!) {
                return GlobalStyles.normalStyle.copyWith(
                  color: dataItem.changedLastSalePrice == true
                      ? Colors.grey
                      : ColorConstants().red1MBKE,
                  backgroundColor: getColor(ColorConstants().red1MBKE),
                );
              }
            }
            if (dataGridCell.columnName == 'change' || dataGridCell.columnName == 'perchange') {
              var color = ColorConstants().red1MBKE;
              if (dataItem.priorClose! == dataItem.lastSalePrice! || dataItem.lastSalePrice! == 0) {
                color =  ColorConstants().yellow1MBKE;
              } else {
                if (dataItem.lastSalePrice! > dataItem.priorClose!) {
                  color =  ColorConstants().green1MBKE;
                } else {
                  color = ColorConstants().red1MBKE;
                }
              }
              return GlobalStyles.normalStyle.copyWith(
                color: dataItem.changedChange == true
                    ? Colors.grey
                    : color,
                backgroundColor: getColor(Colors.transparent),
              );
            }
            if (dataGridCell.columnName == 'val') {
              return GlobalStyles.boldStyle.copyWith(
                color: (dataItem.changedTotalValue == true)
                    ? ColorConstants().grey1MBKE
                    : ColorConstants().grey6MBKE,
                backgroundColor: getColor(null),
              );
            }

            if (dataGridCell.columnName == 'vol') {
              return GlobalStyles.boldStyle.copyWith(
                color: (dataItem.changedTotalShares == true)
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
            PriceboardItemModel dataItem = dataGridCell.value;
            String textChild = "";
            if (dataGridCell.columnName == 'code') {
              textChild = dataItem.stockSymbol ?? "";
            }
            if (dataGridCell.columnName == 'last') {
              if (dataItem.lastSalePrice == 0) {
                textChild =
                    nfDouble.format((dataItem.priorClose ?? 0) / 1000);
              } else {
                textChild =
                    nfDouble.format((dataItem.lastSalePrice ?? 0) / 1000);
              }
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
