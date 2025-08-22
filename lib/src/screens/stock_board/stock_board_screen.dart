import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/stock_board/widget/appbar_stock_board_widget.dart';
import 'package:msvn/src/screens/stock_board/widget/stockboard_widget.dart';
import 'package:shared/socket_stockboard/bloc/socket_stockboard_bloc.dart';
import 'package:shared/socket_stockboard/bloc/socket_stockboard_controller.dart';

class StockBoardScreen extends StatefulWidget {
  const StockBoardScreen({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _StockBoardScreenState();
  }
}

class _StockBoardScreenState extends State<StockBoardScreen> {
  late SocketStockboardBloc socketStockboardBloc;
  initState() {
    super.initState();
    socketStockboardBloc = SocketStockboardController().socketStockboardBloc;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorConstants().black1MBKE,
        body: Column(
          children: [
            AppbarStockBoardWidget(),
            Expanded(
                child: StockBoardWidget(
                    socketStockboardBloc: socketStockboardBloc))
          ],
        ));
  }
}
