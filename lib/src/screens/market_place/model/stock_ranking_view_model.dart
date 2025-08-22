import 'package:flutter/material.dart';
import 'package:msvn/src/screens/market/model/item_stock_model.dart';
import 'package:shared/modules/market/model/stock_ranking_model.dart';

class StockRankingViewModel {
  final String code;
  final double changePercent; // % thay đổi giá cổ phiếu
  final String totalVol; // top khối noại mua ròng
  final String totalVal; //top khối ngoại bán ròng
  int totalVolInt = 0;
  int totalValInt = 0;
  StockRankingViewModel({
    required this.code,
    required this.changePercent,
    required this.totalVol,
    required this.totalVal,
    this.totalVolInt = 0,
    this.totalValInt = 0,
  });

  Color getColorChart() {
   
    if (changePercent > 0) {
      return Colors.green.shade500;
    } else if (changePercent < 0) {
      return Colors.redAccent;
    } else {
      return Colors.white;
    }
  }

  static List<StockRankingViewModel> toListStockRankingViewModel(
      List<StockRankingModel> stocks, int type) {
    List<StockRankingViewModel> result = [];
    for (int i = 0; i < stocks.length; i++) {
      var item = stocks[i];
      StockRankingViewModel model = StockRankingViewModel(
        code: item.symbol,
        changePercent: item.changePercent,
        totalVal: ItemStockViewModel.formatNumber(item.totalVal),
        totalVol: ItemStockViewModel.formatNumber(item.totalVol),
        totalValInt: item.totalVal,
        totalVolInt: item.totalVol,
      );
      result.add(model);
    }

    if (type == 0) {
      result.sort((a, b) => b.changePercent.compareTo(a.changePercent));
    } else if (type == 1) {
      result.sort((a, b) => a.changePercent.compareTo(b.changePercent));
    } else if (type == 2) {
      result.sort((a, b) => b.totalVolInt.compareTo(a.totalVolInt));
    } else {
      result.sort((a, b) => b.totalValInt.compareTo(a.totalValInt));
    }

    return result;
  }

  String getStringPercentChange() {
    if (changePercent > 0) {
      return "+${changePercent.toStringAsFixed(2)}%";
    } else if (changePercent < 0) {
      return "${changePercent.toStringAsFixed(2)}%";
    } else {
      return "${changePercent.toStringAsFixed(2)}%";
    }
  }
}
