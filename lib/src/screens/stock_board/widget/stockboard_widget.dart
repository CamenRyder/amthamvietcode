import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market/model/item_stock_model.dart';
import 'package:msvn/src/screens/market/widgets/list_stock_snapshot.dart';
import 'package:shared/socket_stockboard/bloc/socket_stockboard_bloc.dart';
import 'package:shared/socket_stockboard/bloc/socket_stockboard_state.dart';

class StockBoardWidget extends StatelessWidget {
  const StockBoardWidget({super.key, required this.socketStockboardBloc});
  final SocketStockboardBloc socketStockboardBloc;
  @override
  Widget build(BuildContext context) {
    var width = GetSize().getWidth(context);
    var height = GetSize().getHeight(context);
    var heightStockSnapshotComponent = height * 0.2 * 0.5;
    var backgroundColor = const Color(0xFF1A1A1A);
    return Container(
        width: width,
        color: backgroundColor,
        child: BlocBuilder<SocketStockboardBloc, SocketStockboardState>(
          bloc: socketStockboardBloc,
          builder: (context, state) {
            if (state.stockBoardData != null) {
              return ListView.builder(
                  padding: const EdgeInsets.all(0),
                  itemCount: state.stockBoardData!.stocks!.length,
                  itemBuilder: (context, index) {
                    var item = state.stockBoardData!.stocks![index];
                    String codeStockName = item.s ?? "";
                    Map<String, dynamic> charts =
                        state.stockBoardData?.charts![codeStockName] ?? {};
                    int axisChartCrossAt = item.r ?? 0;
                    int currentStockValue = item.p ?? 0;
                    int changeStockValue = item.l ?? 0;
                    double percentStockValueChange = item.e ?? 0.0;
                    List<int> dataChart = List.from(charts['o']);
                    Map<String, String> mappingData =
                        state.listMappingStockName ?? {};
                    int totalChangeValue = item.u ?? 0;
                    ItemStockViewModel model = ItemStockViewModel(
                        // dùng chung view model vố snapshot stock bên ngoài market tab.
                        codeStockName: codeStockName,
                        nameStockName: ItemStockViewModel.getBankName(
                            mappingData[codeStockName] ?? ""),
                        axisChartCrossAt: axisChartCrossAt,
                        chartStockData: dataChart,
                        totalChangeValue: totalChangeValue,
                        currentStockValue: currentStockValue,
                        changeStockValue: changeStockValue,
                        percentStockValueChange: percentStockValueChange);
                    return ItemStockSnapshotWidget(
                      // dùng chung widget ở bên ngoài market tab.
                      heightComponent: heightStockSnapshotComponent,
                      width: width,
                      model: model,
                    );
                  });
            }
            return Container();
          },
        ));
  }
}
