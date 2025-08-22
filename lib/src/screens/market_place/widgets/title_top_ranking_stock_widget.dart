import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/stock_board/widget/selector_dropdown_widget.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_bloc.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_event.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_state.dart';

// ignore: must_be_immutable
class TitleTopRankingStockWidget extends StatelessWidget {
  TitleTopRankingStockWidget({super.key, required this.bloc});

  final StockRankingBloc bloc;
  List<String> listIndexCodeName = ["HSX", "HNX", "UPCOM"];

  String indexName = "HSX";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 12, vertical: 12),
      child: Row(children: [
        Text(LocaleKeys.rank_the_topics_as_hot.tr(),
            style: GlobalStyles.normalStyle.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: ColorConstants().white1MBKE)),
        Spacer(),
        BlocBuilder<StockRankingBloc, StockRankingState>(
          bloc: bloc,
          buildWhen: (previous, current) =>
              previous.filterByMarketId != current.filterByMarketId,
          builder: (context, state) {
            return SelectorDropdownWidget(
                listFilter: listIndexCodeName,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.normal,
                  color: ColorConstants().white1MBKE,
                ),
                title: indexName,
                onChange: (index) {
                  indexName = listIndexCodeName[index];
                  bloc.add(OnLoadingStockRanking(marketId: "${index + 1}"));
                });
          },
        )
      ]),
    );
  }
}
