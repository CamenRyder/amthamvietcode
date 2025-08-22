import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';

import 'stock_transfer_screen.dart';

class StockTransferProvider extends StatefulWidget {
  const StockTransferProvider({super.key});

  @override
  State<StockTransferProvider> createState() => _StockTransferProviderState();
}

class _StockTransferProviderState extends State<StockTransferProvider>
    with TickerProviderStateMixin {
  late TabController tabController;
  @override
  void initState() {
    // TODO: implement initState
    tabController = TabController(initialIndex: 0, length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StockTransfetScreen(tabController: tabController);
  }
}
