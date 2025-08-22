import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market_place/widgets/banner_widget.dart';
import 'package:msvn/src/screens/market_place/widgets/list_stock_of_industry_widget.dart';
import 'package:msvn/src/screens/market_place/widgets/maybe_interested_widget.dart';
import 'package:msvn/src/screens/market_place/widgets/new_market_place_widget.dart';
import 'package:msvn/src/screens/market_place/widgets/snapshot_index_widget.dart';
import 'package:msvn/src/screens/market_place/widgets/top_ranking_stock_widget.dart';
import 'package:shared/modules/market/bloc/stock_of_industry/stock_of_industry_bloc.dart';
import 'package:shared/modules/market/bloc/stock_of_industry/stock_of_industry_event.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_bloc.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_event.dart';
import 'package:shared/modules/snapshot_index/bloc/snapshot_index_bloc_public.dart';

class MarketScreen extends StatefulWidget {
  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  late SnapshotIndexBloc snapshotIndexBloc;
  late StockOfIndustryBloc stockOfIndustryBloc;
  late StockRankingBloc stockRankingBloc;

  @override
  void initState() {
    super.initState();
    // khởi tạo bloc
    snapshotIndexBloc = MarketTabBlocController().snapshotIndexBloc;
    snapshotIndexBloc.add(GetSnapshotIndexEvent());
    stockOfIndustryBloc = MarketTabBlocController().stockOfIndustryBloc;
    stockOfIndustryBloc.add(OnLoadingIndustries());
    stockRankingBloc = MarketTabBlocController().stockRankingBloc;
    stockRankingBloc.add(OnLoadingStockRanking(marketId: "1"));
    // khởi tạo controller
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFF1A1A1A),
        appBar: AppBar(
          title: appBarWidget(),
        ),
        body: SingleChildScrollView(
            child: Column(
          children: [
            SnapshotIndexWidget(),
            BannerMarketPlaceWidget(),
            ListStockOfIndustryWidget(
              bloc: stockOfIndustryBloc,
            ),
            TopRankingStockWidget(
              bloc: stockRankingBloc,
            ),
            MaybeInterestedWidget(),
            NewsWidget()
          ],
        )));
  }

  Widget appBarWidget() {
    return Row(
      children: [
        Text(
          LocaleKeys.explore.tr(),
          style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Spacer(),
        IconButton(
            onPressed: () {},
            icon: Icon(
              LucideIcons.search,
              size: 20,
            ))
      ],
    );
  }
}
