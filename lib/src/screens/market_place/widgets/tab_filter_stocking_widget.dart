import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_bloc.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_state.dart';

class TabFilterStockingWidget extends StatefulWidget {
  const TabFilterStockingWidget(
      {super.key, required this.onTabChange, required this.bloc});
  @override
  State<TabFilterStockingWidget> createState() =>
      _TabFilterStockingWidgetState();
  final Function onTabChange;
  final StockRankingBloc bloc;
}

class _TabFilterStockingWidgetState extends State<TabFilterStockingWidget> {
  List<String> title = [
    // đổi thành Enlish
    "Top tăng trưởng",
    "Top giảm",
    "Top giao dịch lớn nhất",
    "Top giá trị lớn nhất"
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StockRankingBloc, StockRankingState>(
      bloc: widget.bloc,
      buildWhen: (previous, current) => previous.indexTab != current.indexTab,
      builder: (context, state) {
        currentIndex = state.indexTab;
        return SizedBox(
          height: 30,
          width: double.infinity,
          child: ListView.builder(
            padding: EdgeInsets.only(left: 12),
            scrollDirection: Axis.horizontal,
            itemCount: title.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  widget.onTabChange(index);
                },
                child: Container(
                  height: 50,
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(right: 7),
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? const Color.fromARGB(255, 84, 26, 150)
                        : const Color.fromARGB(255, 24, 162, 180),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    title[index],
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                        fontSize: 13,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
