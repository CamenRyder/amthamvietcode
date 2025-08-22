import 'package:flutter/material.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';

import '../../stock_detail/stock_detail_screen.dart';

class PriceboardItemListTile extends StatelessWidget {
  const PriceboardItemListTile({super.key, required this.item});

  final PriceboardItemModel item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {

        Navigator.pushNamed(
          context,
          "/stockdetail",
          arguments: StockDetailScreenArguments(item.stockSymbol ?? ""),
        );
      },
      child: ListTile(
        trailing: const Icon(Icons.check),
        title: Text(item.stockSymbol ?? ""),
        //subtitle: Text(item.description),
      ),
    );
  }
}
