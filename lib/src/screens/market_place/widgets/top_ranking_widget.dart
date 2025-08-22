import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market_place/model/stock_ranking_view_model.dart';
import 'package:msvn/src/screens/market_place/widgets/leader_board_stock_widget.dart';
import 'package:msvn/src/screens/market_place/widgets/list_vertical_stock_ranking_widget.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_bloc.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_state.dart';

class TopRankingWidget extends StatelessWidget {
  const TopRankingWidget({required this.bloc});
  final StockRankingBloc bloc;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(12),
      decoration:
          BoxDecoration(borderRadius: BorderRadius.circular(19), boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          spreadRadius: 0,
          blurRadius: 6,
          offset: Offset(0, 2),
        ),
      ]),
      child: Column(
        children: [
          Stack(children: [
            Container(
              height: 127,
              width: double.infinity,
              decoration: BoxDecoration(
                color: ColorConstants().black2MBKE,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(19),
                    topRight: Radius.circular(19)),
              ),
            ),
            BlocBuilder<StockRankingBloc, StockRankingState>(
              bloc: bloc,
              builder: (context, state) {
                if (state.isLoading)
                  return Center(child: CircularProgressIndicator());
                if (state.stockRankings?.isEmpty ?? true) return Container();
                return LeaderBoardStocksWidget(
                  indexTab: state.indexTab, 
                  listStockRanking:
                      StockRankingViewModel.toListStockRankingViewModel(
                          state.stockRankings?[state.indexTab] ?? [],
                          state.indexTab),
                  height: 122,
                );
              },
            )
          ]),
          ListVerticalStockRankingWidget(height: 280, bloc: bloc),
        ],
      ),
    );
  }
}
