import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:msvn/main.dart';
import 'package:shared/socket_stockboard/bloc/socket_stockboard_controller.dart';
import 'package:shared/socket_stockboard/model/stockboard_model.dart';

import '../market/model/item_stock_model.dart';

// ignore: must_be_immutable
class StockOfIndustryScreen extends StatefulWidget {
  @override
  _StockListScreenState createState() => _StockListScreenState();
  int sectorId;
  StockOfIndustryScreen({required this.sectorId});
}

class _StockListScreenState extends State<StockOfIndustryScreen>
    with TickerProviderStateMixin {
  late TabController tabController;

  final List<String> _tabs = ['Tất cả', 'HSX', 'HNX', 'UPCOM'];

  List<ItemStockViewModel> _allStocks = [];
  String nameOfIndustry = "";
  List<Stocks> stocks = [];
  @override
  void initState() {
    super.initState();
    tabController = TabController(length: _tabs.length, vsync: this);
    final bloc = MarketTabBlocController().stockOfIndustryBloc;
    var industryModel = bloc.state.industries!
        .firstWhere((element) => element.sectorId == widget.sectorId);
    stocks = industryModel.stocks;
    nameOfIndustry = industryModel.sectorName;
    // sort descending by change percent
    stocks.sort((a, b) => b.l!.compareTo(a.l!));
    Map<String, String> nameOfStockMapping = SocketStockboardController()
            .socketStockboardBloc
            .state
            .listMappingStockName ??
        {};
    _allStocks = ItemStockViewModel.toListFormDataModel(
        stocks: stocks, mappingNameStock: nameOfStockMapping);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A1A),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
                child: TabBarView(
                    physics: const NeverScrollableScrollPhysics(),
                    controller: tabController,
                    children: [
                  ListView.builder(
                    itemCount: _allStocks.length,
                    itemBuilder: (context, index) {
                      return _buildStockItem(_allStocks[index]);
                    },
                  ),
                  ListView.builder(
                    itemCount: _allStocks.length,
                    itemBuilder: (context, index) {
                      return _buildStockItem(_allStocks[index]);
                    },
                  ),
                  ListView.builder(
                    itemCount: _allStocks.length,
                    itemBuilder: (context, index) {
                      return _buildStockItem(_allStocks[index]);
                    },
                  ),
                  ListView.builder(
                    itemCount: _allStocks.length,
                    itemBuilder: (context, index) {
                      return _buildStockItem(_allStocks[index]);
                    },
                  ),
                ])),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 9),
      decoration: BoxDecoration(color: Color(0xFF2A2A2A)),
      child: Column(
        children: [
          _buildTopBar(),
          _buildTabBar(),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        IconButton(
          icon: Icon(
            LucideIcons.arrowLeft,
            color: Colors.white,
            size: 24,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        SizedBox(
          width: 12,
        ),
        AutoSizeText(
          nameOfIndustry,
          style: GlobalStyles.boldStyle
              .copyWith(color: Colors.white, fontSize: 18),
        ),
      ],
    );
  }

  Widget _buildTabBar() {
    return Container(
      alignment: Alignment.center,
      child: TabBar(
          controller: tabController,
          physics: const NeverScrollableScrollPhysics(),
          isScrollable: false,
          dividerHeight: 4,
          onTap: (value) {},
          dividerColor: Colors.white,
          dragStartBehavior: DragStartBehavior.down,
          indicatorColor: Colors.green,
          indicatorWeight: 4,
          tabAlignment: TabAlignment.center,
          indicatorSize: TabBarIndicatorSize.tab,
          labelPadding:
              EdgeInsets.only(top: 9.5, bottom: 13.5, left: 13, right: 13),
          labelStyle: TextStyle(
            color: Colors.blueGrey,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
          labelColor: Colors.green,
          unselectedLabelStyle: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
          tabs: _tabs.map((e) {
            return Container(
                width: MediaQuery.sizeOf(context).width / 4 - 30,
                color: Colors.transparent,
                child: Center(
                  child: Text(
                    e,
                    textAlign: TextAlign.center,
                  ),
                ));
          }).toList()),
    );
  }

  Widget _buildStockItem(ItemStockViewModel stock) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withOpacity(0.1),
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          _buildStockInfo(stock),
          Spacer(),
          _buildPriceInfo(stock),
          SizedBox(width: 16),
          _buildChangeInfo(stock),
        ],
      ),
    );
  }

  Widget _buildStockInfo(ItemStockViewModel stock) {
    return Expanded(
      flex: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            stock.codeStockName,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 2),
          Text(
            stock.nameStockName,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceInfo(ItemStockViewModel stock) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          ItemStockViewModel.formatCurrencyHandler(stock.changeStockValue),
          style: TextStyle(
            color: stock.getColor(),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          ItemStockViewModel.formatNumber(stock.totalChangeValue),
          style: TextStyle(
            color: Colors.white70,
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _buildChangeInfo(ItemStockViewModel stock) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          stock.getStringPercentChange(),
          style: TextStyle(
            color: stock.getColor(),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          '${ItemStockViewModel.formatCurrencyHandler(stock.axisChartCrossAt)}',
          style: TextStyle(
            color: stock.getColor(),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
