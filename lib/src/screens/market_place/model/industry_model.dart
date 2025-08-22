import 'package:msvn/src/screens/market_place/model/stock_ranking_view_model.dart';
// viewmodel showing stock of industry view
class IndustryModel {
  final String name;
  final List<StockRankingViewModel>
      topStocks; // chỉ lấy 3 mã tăng trưởng cao nhất

  IndustryModel({
    required this.name,
    required List<StockRankingViewModel> stocks,
  }) : topStocks = (stocks
              ..sort((a, b) => b.changePercent.compareTo(a.changePercent)))
            .toList();
}
