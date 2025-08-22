import 'package:flutter/material.dart';
import 'package:shared/modules/trade_log/bloc/trade_log/trade_log_bloc_public.dart';
import 'package:shared/modules/trade_log/bloc/trade_log_socket/trade_log_socket_bloc.dart';
import 'package:shared/modules/trade_log/bloc/trade_log_socket/trade_log_socket_state.dart';
import 'package:shared/modules/trade_log/model/trade_log_model.dart';
import 'package:shared/modules/trade_log/resources/trade_log_repository.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:msvn/main.dart';

// ignore: must_be_immutable
class TradeLogTab extends StatefulWidget {
  TradeLogSocketBloc tradeLogSocketBloc;
  num priceClose;
  String stockSymbol;

  TradeLogTab(
      {Key? key,
      required this.tradeLogSocketBloc,
      required this.priceClose,
      required this.stockSymbol})
      : super(key: key);

  @override
  State<TradeLogTab> createState() => _TradeLogState();
}

class _TradeLogState extends State<TradeLogTab> {
  late TradeLogDataSource priceboardDataSource;
  late TradeLogBloc tradeLogBloc;
  List<TradeLogItem> _listTradeLog = [];
  @override
  void initState() {
    super.initState();
    tradeLogBloc = TradeLogController().tradeLogBloc;
    tradeLogBloc.add(GetTradeLog(codeExchanges: widget.stockSymbol));


    widget.tradeLogSocketBloc.emit(TradeLogSocketAdSocket([]));
  }

  @override
  void deactivate() {
    // TODO: implement deactivate
  HubConnectionCustomController().hubConnectioBloc.unSubTradeLogStock();
    super.deactivate();
  }

  Widget build(BuildContext context) {
    // final state = context.watch<TradeLogBloc>().state;

    return BlocBuilder<TradeLogBloc, TradeLogState>(
        bloc: tradeLogBloc,
        builder: (BuildContext context, TradeLogState state) {
          if (state is TradeLogGetDone) {
            _listTradeLog = state.tradeLogResponse.result!.reversed.toList();
            return BlocBuilder<TradeLogSocketBloc, TradeLogSocketState>(
                bloc: widget.tradeLogSocketBloc,
                builder: (context, state1) {
                  print("TradeLogSocketState: " + state1.toString());
                  if (state1 is TradeLogSocketAdSocket) {
                    _listTradeLog = state1.listTradeLogItem + _listTradeLog;
                    return Scaffold(
                      body: _body(_listTradeLog),
                    );
                  } else {
                    return Scaffold(
                      body: _body(_listTradeLog),
                    );
                  }
                });
          } else {
            return Scaffold(
              backgroundColor: ColorConstants().black2MBKE,
              body: Center(
                child: CircularProgressIndicator(
                  color: ColorConstants().yellow2MBKE,
                ),
              ),
            );
          }
        });
  }

  Widget _body(List<TradeLogItem> tradeLogItems) {
    try {
      priceboardDataSource = TradeLogDataSource(
          priceboardData: tradeLogItems,
          priceClose: double.parse(widget.priceClose.toString()),
          sequence: double.parse(
              tradeLogItems[tradeLogItems.length - 1].sequence.toString()),
          stockSymbol: widget.stockSymbol);
    } catch (e) {
      priceboardDataSource = TradeLogDataSource(
          priceboardData: tradeLogItems,
          priceClose: double.parse(widget.priceClose.toString()),
          sequence: double.parse("0"),
          stockSymbol: widget.stockSymbol);
    }
    return SfDataGrid(
      // verticalScrollController: ,
      source: priceboardDataSource,
      columnWidthMode: ColumnWidthMode.fill,
      loadMoreViewBuilder: (BuildContext context, LoadMoreRows loadMoreRows) {
        Future<String> loadRows() async {
          await loadMoreRows();
          return Future<String>.value('Completed');
        }

        return FutureBuilder<String>(
          initialData: 'loading',
          future: loadRows(),
          builder: (context, snapShot) {
            if (snapShot.data == 'loading') {
              return Container(
                  height: 60.0,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: ColorConstants.darkScaffoldBackgroundColor,
                      border: BorderDirectional(
                          top: BorderSide(
                              width: 1.0,
                              color: Color.fromRGBO(0, 0, 0, 0.26)))),
                  alignment: Alignment.center,
                  child: CircularProgressIndicator(
                    color: ColorConstants().yellow1MBKE,
                    backgroundColor: ColorConstants().black2MBKE,
                  ));
            } else {
              return SizedBox.fromSize(size: Size.zero);
            }
          },
        );
      },
      allowSorting: true,
      columns: <GridColumn>[
        GridColumn(
            autoFitPadding: EdgeInsets.all(0),
            columnName: 'time',
            label: Container(
                // padding: EdgeInsets.all(16.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  'Time',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                ))),
        GridColumn(
            columnName: 'price',
            label: Container(
                // //padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  'Price',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                ))),
        GridColumn(
            columnName: 'plusorminus',
            label: Container(
                // //padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  '+/-',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  overflow: TextOverflow.ellipsis,
                ))),
        GridColumn(
            columnName: 'vol',
            label: Container(
                // //padding: EdgeInsets.all(8.0),f
                alignment: Alignment.center,
                child: AutoSizeText(
                  'Vol',
                  textAlign: TextAlign.end,
                  style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().grey1MBKE,
                  ),
                  overflow: TextOverflow.ellipsis,
                ))),
        GridColumn(
            columnName: 'bors',
            label: Container(
                // //padding: EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: AutoSizeText(
                  'B/S',
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().grey1MBKE),
                  overflow: TextOverflow.ellipsis,
                ))),
      ],
    );
  }
}

/// An object to set the employee collection data source to the datagrid. This
/// is used to map the employee data to the datagrid widget.
class TradeLogDataSource extends DataGridSource {
  int i = 0;

  String comparePrice(double priorClose, double lastSalePrice) {
    if (priorClose < lastSalePrice) {
      return "DOWN";
    } else if (priorClose > lastSalePrice) {
      return "UP";
    } else if (lastSalePrice == 0) {
      return "PLAIN";
    } else {
      return "PLAIN";
    }
  }
  //Custom model defaut

  /// Creates the employee data source class with required details.
  TradeLogDataSource(
      {required List<TradeLogItem> priceboardData,
      required double priceClose,
      required String stockSymbol,
      required double sequence}) {
    _priceboardData = priceboardData
        .map<DataGridRow>(
          (dataItem) => DataGridRow(cells: [
            DataGridCell<String>(
                columnName: 'time',
                value:
                    "${dataItem.time![0]}${dataItem.time![1]}:${dataItem.time![2]}${dataItem.time![3]}:${dataItem.time![4]}${dataItem.time![5]}"),
            DataGridCell<String>(
                columnName: 'price',
                value: nfDouble.format((dataItem.price ?? 0) / 1000)),
            DataGridCell<String>(
                columnName: 'plusorminus',
                value: ((dataItem.price! - priceClose) / 1000).toString()),
            DataGridCell<String>(
                columnName: 'vol', value: "${nf.format(dataItem.vol)}"),
            DataGridCell<String>(
                columnName: 'bors', value: dataItem.tranType == 1 ? "B" : "S"),
            // luôn nằm cuối cùng
            // DataGridCell<num>(
            //     columnName: 'numerator', value: dataItem.numerator),
            // DataGridCell<num>(
            //     columnName: 'denominator', value: dataItem.denominator),
          ]),
        )
        .toList();
    _stockSymbol = stockSymbol;
    _priceClose = priceClose;
    _sequence = sequence;
  }

  List<DataGridRow> _priceboardData = [];
  String _stockSymbol = "";
  double _sequence = 0;
  double _priceClose = 0;

  @override
  List<DataGridRow> get rows => _priceboardData;
  List<Widget> _customGridRow(DataGridRow row) {
    List<Widget> cells = [];
    for (int i = 0; i < row.getCells().length; i++) {
      if (i == row.getCells().length - 1) {
        cells.add(Padding(
          padding: const EdgeInsets.only(left: 5),
          child: Container(
            alignment: Alignment.center,
            //padding: EdgeInsets.all(8.0),
            child: AutoSizeText(
              row.getCells()[i].value.toString(),
              maxFontSize: 18,
              minFontSize: 12,
              style: GlobalStyles.boldStyle.copyWith(
                  color: row.getCells()[i].value == "B"
                      ? ColorConstants().green1MBKE
                      : row.getCells()[i].value == "S"
                          ? ColorConstants().red1MBKE
                          : ColorConstants().yellow3MBKE,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ));
      } else {
        if (row.getCells()[i].columnName != "price" &&
            row.getCells()[i].columnName != "plusorminus") {
          cells.add(Container(
            alignment: Alignment.center,
            //padding: EdgeInsets.all(8.0),
            child: AutoSizeText(
              row.getCells()[i].value.toString(),
              maxFontSize: 18,
              minFontSize: 12,
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().white1MBKE),
            ),
          ));
        } else if (row.getCells()[i].columnName == "plusorminus") {
          String text = row.getCells()[i].value.toString();
          if (double.parse(row.getCells()[i].value) > 0) {
            text = "+" + row.getCells()[i].value.toString();
          }
          cells.add(Container(
            alignment: Alignment.center,
            //padding: EdgeInsets.all(8.0),
            child: AutoSizeText(
              text,
              maxFontSize: 18,
              minFontSize: 12,
              style: GlobalStyles.boldStyle.copyWith(
                  color: comparePrice(
                              double.parse(row.getCells()[2].value), 0) ==
                          "UP"
                      ? ColorConstants().green1MBKE
                      : comparePrice(
                                  double.parse(row.getCells()[2].value), 0) ==
                              "DOWN"
                          ? ColorConstants().red1MBKE
                          : ColorConstants().yellow3MBKE),
            ),
          ));
        } else {
          cells.add(Container(
            alignment: Alignment.center,
            //padding: EdgeInsets.all(8.0),
            child: AutoSizeText(
              row.getCells()[i].value.toString(),
              maxFontSize: 18,
              minFontSize: 12,
              style: GlobalStyles.boldStyle.copyWith(
                  color: comparePrice(
                              double.parse(row.getCells()[2].value), 0) ==
                          "UP"
                      ? ColorConstants().green1MBKE
                      : comparePrice(
                                  double.parse(row.getCells()[2].value), 0) ==
                              "DOWN"
                          ? ColorConstants().red1MBKE
                          : ColorConstants().yellow3MBKE),
            ),
          ));
        }
      }
    }
    return cells;
  }

  void _addMoreRows(
      int count, List<TradeLogItem> dataItems, double priceClose) {
    int startIndex = dataItems.isNotEmpty ? dataItems.length : 0,
        endIndex = startIndex + count;

    for (int i = startIndex; i < endIndex; i++) {
      _priceboardData.add(
        DataGridRow(cells: [
          DataGridCell<String>(
              columnName: 'time',
              value:
                  "${dataItems[i - startIndex].time![0]}${dataItems[i - startIndex].time![1]}:${dataItems[i - startIndex].time![2]}${dataItems[i - startIndex].time![3]}:${dataItems[i - startIndex].time![4]}${dataItems[i - startIndex].time![5]}"),
          DataGridCell<String>(
              columnName: 'price',
              value: nf.format((dataItems[i - startIndex].price ?? 0) / 1000)),
          DataGridCell<String>(
              columnName: 'plusorminus',
              value: nf.format(
                  (dataItems[i - startIndex].price! - priceClose) / 1000)),
          DataGridCell<String>(
              columnName: 'vol',
              value: "${nf.format(dataItems[i - startIndex].vol)}"),
          DataGridCell<String>(
              columnName: 'bors',
              value: dataItems[i - startIndex].tranType == 1 ? "B" : "S"),
        ]),
      );
    }
  }

  @override
  Future<void> handleLoadMoreRows() async {
    await Future.delayed(Duration(seconds: 2));
    final data = await TradeLogRepository()
        .getStockGetTransLogs(_stockSymbol, _sequence);
    TradeLogResponse resData = TradeLogResponse.fromJson(data);
    if (resData != null) {
      _sequence = double.parse(resData.result![0].sequence.toString());
      _addMoreRows(20, resData.result!.reversed.toList(), _priceClose);
    }

    notifyListeners();
  }

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(cells: _customGridRow(row));
  }
}
