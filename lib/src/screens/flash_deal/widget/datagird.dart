import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/stock_order_type.dart';
import 'package:msvn/src/screens/analysis_screen/analysis_screen.dart';
import 'package:msvn/src/screens/flash_deal/widget/custom_dialog.dart';
import 'package:msvn/src/screens/flash_deal/widget/model_test/datagird_model.dart';
import 'package:msvn/src/screens/market/widgets/datagird/model_datagird.dart';
import 'package:msvn/src/screens/place_order/place_order_provider.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_core/theme.dart';

class TopSecurities extends StatefulWidget {
  const TopSecurities({super.key});

  @override
  State<TopSecurities> createState() => _TopSecuritiesState();
}

class _TopSecuritiesState extends State<TopSecurities> {
  List<DataGridRow> listDataSelect = [];
  List<DatagirdModel> listData = getDatagirdModeles(listTopIncreasesmodel);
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
        // showCheckboxColumn: false,
        // selectionMode: SelectionMode.multiple,
        // selectionManager: SelectionManagerBase(),
        onSelectionChanged: (List<DataGridRow> list1, List<DataGridRow> list2) {
          listDataSelect = list1;
        },
        onCellTap: (data) {
          // listData[data.rowColumnIndex.rowIndex - 1].symbol;
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => AnanlysisScreen(
                        symbol:
                            listData[data.rowColumnIndex.rowIndex - 1].symbol,
                      )));
        },
        // checkboxColumnSettings: DataGridCheckboxColumnSettings(
        //     showCheckboxOnHeader: false,
        //     backgroundColor: ColorConstants.darkScaffoldBackgroundColor,
        //     width: 20),
        source:
            PriceboardDataSource(priceboardData: listData, context: context),
        // columnWidthMode: ColumnWidthMode.fill,
        // // tableSummaryRows: getTableSummaryRows(),
        // rowHeight: 60,
        // columnWidthCalculationRange: ColumnWidthCalculationRange.allRows,
        horizontalScrollPhysics: const ClampingScrollPhysics(),
        frozenColumnsCount: 1,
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
            columnName: 'symbol',
            label: Container(
              alignment: Alignment.centerLeft,
              child: AutoSizeText(
                LocaleKeys.code_update.tr(),
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
                maxFontSize: 12,
                minFontSize: 12,
                style: GlobalStyles.normalStyle.copyWith(
                  color: ColorConstants().grey6MBKE,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
          GridColumn(
            columnName: 'present',
            label: Container(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
              alignment: Alignment.centerLeft,
              child: AutoSizeText(
                LocaleKeys.present.tr(),
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
                maxFontSize: 12,
                minFontSize: 12,
                style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().grey6MBKE,
                    fontWeight: FontWeight.normal),
              ),
            ),
          ),
          GridColumn(
            columnName: 'recommendations',
            label: Container(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
              alignment: Alignment.center,
              child: AutoSizeText(
                LocaleKeys.recommendations.tr(),
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
                maxFontSize: 12,
                minFontSize: 12,
                style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().grey6MBKE,
                    fontWeight: FontWeight.normal),
              ),
            ),
          ),
          GridColumn(
            columnName: 'losses',
            label: Container(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
              alignment: Alignment.center,
              child: AutoSizeText(
                LocaleKeys.target_stop_loss.tr(),
                maxFontSize: 12,
                minFontSize: 12,
                style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().grey6MBKE,
                    fontWeight: FontWeight.normal),
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          GridColumn(
            columnName: 'profit',
            label: Container(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
              alignment: Alignment.center,
              child: AutoSizeText(
                LocaleKeys.profit_target.tr(),
                maxFontSize: 12,
                minFontSize: 12,
                style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().grey6MBKE,
                    fontWeight: FontWeight.normal),
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          GridColumn(
            columnName: 'time',
            label: Container(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
              alignment: Alignment.center,
              child: AutoSizeText(
                LocaleKeys.time.tr(),
                maxFontSize: 12,
                minFontSize: 12,
                style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().grey6MBKE,
                    fontWeight: FontWeight.normal),
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          GridColumn(
            width: 80,
            columnName: 'button',
            label: Container(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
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

  PriceboardDataSource(
      {required List<DatagirdModel> priceboardData, required this.context}) {
    _priceboardData = priceboardData
        .map<DataGridRow>((dataItem) => DataGridRow(cells: [
              // DataGridCell<DatagirdModel>(
              //     columnName: 'checkbox', value: dataItem),
              DataGridCell<DatagirdModel>(
                  columnName: 'symbol', value: dataItem),
              DataGridCell<DatagirdModel>(
                  columnName: 'present', value: dataItem),
              DataGridCell<DatagirdModel>(
                  columnName: 'recommendations', value: dataItem),
              DataGridCell<DatagirdModel>(
                  columnName: 'losses', value: dataItem),
              DataGridCell<DatagirdModel>(
                  columnName: 'profit', value: dataItem),
              DataGridCell<DatagirdModel>(columnName: 'time', value: dataItem),
              DataGridCell<DatagirdModel>(
                  columnName: 'button', value: dataItem),
            ]))
        .toList();
  }

  List<DataGridRow> _priceboardData = [];
  BuildContext context;

  @override
  List<DataGridRow> get rows => _priceboardData;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    // final int rowIndex = _priceboardData.indexOf(row);
    Color backgroundColor = Colors.transparent;
    bool check = false;
    return DataGridRowAdapter(
      color: backgroundColor,
      cells: row.getCells().map<Widget>(
        (dataGridCell) {
          if (dataGridCell.columnName == 'button') {
            DatagirdModel dataItem = dataGridCell.value;
            return Container(
              height: 25,
              width: double.infinity,
              margin: EdgeInsets.fromLTRB(5, 15, 5, 15),
              child: InkWell(
                onTap: () {
                  FlashDealDialogUtils.banerDialog(context, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PlaceOrderProvider(
                          stockSymbol: dataItem.symbol,
                          stockOrderType: StockOrderType.BUY,
                          priorClose: 0,
                          // priceboardItemModel: priceboardItemModel,
                        ),
                      ),
                    );
                  });
                },
                child: Center(
                  child: AutoSizeText(
                    LocaleKeys.Buy.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().blackRelease,
                        fontSize: smallSize,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
              decoration: BoxDecoration(
                color: ColorConstants().yellow2MBKE,
                borderRadius: BorderRadius.circular(10),
                shape: BoxShape.rectangle,
              ),
            );
          }
          Widget getTextChild() {
            DatagirdModel dataItem = dataGridCell.value;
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
            if (dataGridCell.columnName == 'symbol') {
              return Padding(
                padding: EdgeInsets.only(left: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      dataItem.symbol,
                      maxFontSize: 12,
                      minFontSize: 8,
                      style: GlobalStyles.normalStyle
                          .copyWith(color: ColorConstants().white1MBKE),
                    ),
                    AutoSizeText(
                      "${dataItem.dateTime.day}/${dataItem.dateTime.month}/${dataItem.dateTime.year}",
                      overflow: TextOverflow.ellipsis,
                      maxFontSize: 12,
                      minFontSize: 8,
                      style: GlobalStyles.normalStyle
                          .copyWith(color: ColorConstants.grey6MBKED),
                    )
                  ],
                ),
              );
            }
            if (dataGridCell.columnName == 'present') {
              textChild = dataItem.pricePersent.convertDoubleNumber() ?? "";
              colorChild = ColorConstants().green2MBKE;
            }
            if (dataGridCell.columnName == 'recommendations') {
              textChild = dataItem.recommendations.toString() ?? "";
            }
            if (dataGridCell.columnName == 'losses') {
              return Padding(
                padding: EdgeInsets.only(left: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AutoSizeText(
                      dataItem.maxProfit.convertDoubleNumber(),
                      maxFontSize: 12,
                      minFontSize: 8,
                      style: GlobalStyles.normalStyle
                          .copyWith(color: ColorConstants().green2MBKE),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    AutoSizeText(
                      dataItem.minLoss.convertDoubleNumber(),
                      overflow: TextOverflow.ellipsis,
                      maxFontSize: 12,
                      minFontSize: 8,
                      style: GlobalStyles.normalStyle
                          .copyWith(color: ColorConstants().red1MBKE),
                    )
                  ],
                ),
              );
            }
            if (dataGridCell.columnName == 'profit') {
              textChild = ((dataItem.target.convertDoubleNumber() + "%"));

              colorChild = ColorConstants().green2MBKE;
            }
            if (dataGridCell.columnName == 'time') {
              textChild = ((dataItem.investmentTime.toString()));

              // if (dataGridCell.columnName == 'profit') {
              //   textChild = ((dataItem.investmentTime ));

              // }
            }
            return Center(
              child: AutoSizeText(
                textChild,
                maxFontSize: 12,
                minFontSize: 8,
                style: GlobalStyles.normalStyle.copyWith(color: colorChild),
              ),
            );
            // Color getColor(Color? changedColor) {
            //   if (dataGridCell.columnName == 'last') {
            //     DatagirdModel item = dataGridCell.value;
            //     if (item.changedLastSalePrice == true) {
            //       return changedColor!;
            //     }
            //   }
            //   return Colors.transparent;
            // }

            // TextStyle? getTextStyle() {
            //   DatagirdModel dataItem = dataGridCell.value;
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
            //   if (dataGridCell.columnName == 'losses' ||
            //       dataGridCell.columnName == 'perchange') {
            //     return GlobalStyles.normalStyle.copyWith(
            //       color: (dataItem.changedChange == true)
            //           ? ColorConstants().grey1MBKE
            //           : ColorConstants().grey6MBKE,
            //       backgroundColor: getColor(null),
            //     );
            //   }
            //   if (dataGridCell.columnName == 'val') {
            //     return GlobalStyles.normalStyle.copyWith(
            //       color: (dataItem.changedTotalValue == true)
            //           ? ColorConstants().grey1MBKE
            //           : ColorConstants().grey6MBKE,
            //       backgroundColor: getColor(null),
            //     );
            //   }

            //   if (dataGridCell.columnName == 'vol') {
            //     return GlobalStyles.normalStyle.copyWith(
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
