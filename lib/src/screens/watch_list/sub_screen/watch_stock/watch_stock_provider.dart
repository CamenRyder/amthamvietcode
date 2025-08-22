import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/watch_list/model/watch_list_view_model.dart';
import 'package:shared/modules/watch_list/models/detail_stock_model.dart';

import 'datagird_warch_stock.dart';
import 'watch_stock_screen.dart';

class WatchStockProvider extends StatefulWidget {
  WatchListBloc watchListBloc;
  WatchListViewModel watchListViewModel;

  WatchStockProvider(
      {super.key,
      required this.watchListBloc,
      required this.watchListViewModel});

  @override
  State<WatchStockProvider> createState() => _WatchStockProviderState();
}

class _WatchStockProviderState extends State<WatchStockProvider> {
  List<DetailStockItem> listDetailStockItem = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.watchListBloc.add(WatchListGetDetailStockList(
        stockList: widget.watchListViewModel.listValue));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<WatchListBloc, WatchListState>(
      bloc: widget.watchListBloc,
      listener: (BuildContext context, WatchListState state) {
        print("WatchListState: " + state.toString());
        if (state is WatchListGetDetailStockListDone) {
          setState(() {
            listDetailStockItem = state.detailStockResponse.result!;
          });
          widget.watchListBloc.emit(WatchListInitial());
        }
        if (state is WatchListFavouriteActionsDone) {
          widget.watchListBloc.add(WatchListGetDetailStockList(
              stockList: widget.watchListViewModel.listValue));
        }
      },
      child: WatchStockScreen(
        listDetailStockItem: listDetailStockItem,
        watchListBloc: widget.watchListBloc,
        stockList: widget.watchListViewModel.listValue,
        watchListViewModel: widget.watchListViewModel,
      ),
    );
  }
}
