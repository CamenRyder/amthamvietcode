import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market_place/model/stock_ranking_view_model.dart';

class LeaderBoardStocksWidget extends StatefulWidget {
  const LeaderBoardStocksWidget(
      {super.key,
      required this.listStockRanking,
      required this.height,
      required this.indexTab});
  final List<StockRankingViewModel> listStockRanking; // Dữ liệu cổ phiếu>
  final double height;
  final int indexTab;

  @override
  State<LeaderBoardStocksWidget> createState() =>
      LeaderBoardStocksWidgetState();
}

class LeaderBoardStocksWidgetState extends State<LeaderBoardStocksWidget>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _chartAnimationController;
  late Animation<double> _slideAnimation;

  // Dữ liệu cổ phiếu

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _chartAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            // Chart Section
            SizedBox(
              height: 9,
            ),
            _buildLeaderBoard(stocks: widget.listStockRanking),
          ],
        ));
  }

  Widget _buildLeaderBoard({required List<StockRankingViewModel> stocks}) {
    List<StockRankingViewModel> stocks = widget.listStockRanking;
    StockRankingViewModel top1 = stocks[0];
    StockRankingViewModel top2 = stocks[1];
    StockRankingViewModel top3 = stocks[2];

    _animationController = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );

    _chartAnimationController = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );

    _slideAnimation = Tween<double>(
      begin: 30.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
    // Bắt đầu animation
    _animationController.forward();
    _chartAnimationController.forward();

    return AnimatedBuilder(
      animation: _chartAnimationController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _slideAnimation.value * 0.6),
          child: Container(
            height: widget.height,
            child: Row(
              children: [
                _buildChartBar(model: top2, index: 2, heightFactor: 0.29),
                SizedBox(width: 9),
                _buildChartBar(
                    model: top1, heightFactor: 0.5, index: 1, isTop: true),
                SizedBox(width: 9),
                _buildChartBar(model: top3, index: 3, heightFactor: 0.2),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildChartBar({
    required StockRankingViewModel model,
    double heightFactor = 0.5,
    int index = 0,
    bool isTop = false,
  }) {
    String textInfor = "";
    Color colorPrimary = Colors.green.shade500;
    if (widget.indexTab < 2) {
      textInfor = model.getStringPercentChange();
      colorPrimary = model.getColorChart();
    } else if (widget.indexTab == 2) {
      textInfor = model.totalVol;
    } else if (widget.indexTab == 3) {
      textInfor = model.totalVal;
    }
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Crown icon for top performer
          if (isTop == true)
            Container(
              margin: EdgeInsets.only(bottom: 3),
              child: Icon(LucideIcons.crown, color: Colors.amber, size: 18),
            ),
          Text(
            model.code,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          // Percentage text
          AutoSizeText(textInfor,
              maxFontSize: 14,
              minFontSize: 10,
              style: GlobalStyles.boldStyle.copyWith(color: Colors.white)),
          // Animated bar
          AnimatedBuilder(
            animation: _chartAnimationController,
            builder: (context, child) {
              return Container(
                width: double.infinity,
                alignment: Alignment.bottomCenter,
                height: 100 * heightFactor * _chartAnimationController.value,
                child: Text(
                  '$index',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                decoration: BoxDecoration(
                  color: colorPrimary,
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
