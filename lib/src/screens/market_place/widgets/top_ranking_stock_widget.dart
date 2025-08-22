import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market_place/widgets/leader_board_stock_widget.dart';
import 'package:msvn/src/screens/market_place/widgets/list_vertical_stock_ranking_widget.dart';
import 'package:msvn/src/screens/market_place/widgets/tab_filter_stocking_widget.dart';
import 'package:msvn/src/screens/market_place/widgets/title_top_ranking_stock_widget.dart';
import 'package:msvn/src/screens/market_place/widgets/top_ranking_widget.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_bloc.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_event.dart';

// ignore: must_be_immutable
class TopRankingStockWidget extends StatefulWidget {
  TopRankingStockWidget({required this.bloc});

  StockRankingBloc bloc;
  @override
  State<TopRankingStockWidget> createState() => _TopRankingStockWidgetState();
}

class _TopRankingStockWidgetState extends State<TopRankingStockWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleTopRankingStockWidget(
          bloc: widget.bloc,
        ),
        TabFilterStockingWidget(
          bloc: widget.bloc,
          onTabChange: (index) {
            widget.bloc.add(OnChangeStockTab(index: index));
          },
        ),
        TopRankingWidget(bloc: widget.bloc)
      ],
    );
  }
}
