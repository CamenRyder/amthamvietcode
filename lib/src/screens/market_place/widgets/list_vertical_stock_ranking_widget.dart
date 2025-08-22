import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market/model/item_stock_model.dart';
import 'package:msvn/src/screens/market_place/model/stock_ranking_view_model.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_bloc.dart';
import 'package:shared/modules/market/bloc/stock_ranking/stock_ranking_state.dart';

// ignore: must_be_immutable
class ListVerticalStockRankingWidget extends StatelessWidget {
  double height;
  StockRankingBloc bloc;

  ListVerticalStockRankingWidget({required this.height, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StockRankingBloc, StockRankingState>(
      bloc: bloc,
      builder: (context, state) {
        if (state.isLoading) return Center(child: CircularProgressIndicator());
        if (state.stockRankings != null && state.stockRankings!.isEmpty)
          return Container();
        if (state.isError) return Container();
        List<StockRankingViewModel> listStockDummy =
            StockRankingViewModel.toListStockRankingViewModel(
                state.stockRankings?[state.indexTab] ?? [], state.indexTab);
        return Container(
            height: height,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: BoxDecoration(
              color: ColorConstants().black5MBKE,
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(19),
                  bottomRight: Radius.circular(19)),
            ),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) => _component(
                          index: index,
                          model: listStockDummy[index],
                          indexTab: state.indexTab),
                      itemCount: 5),
                ),
                // write a button "see more"
                Container(
                    height: 55,
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Xem thêm",
                          style: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().grey11MBKE,
                              fontWeight: FontWeight.normal),
                        ),
                        Icon(
                          LucideIcons.chevronRight,
                          color: ColorConstants().grey11MBKE,
                        )
                      ],
                    )),
              ],
            ));
      },
    );
  }

  _component(
      {required int index,
      required StockRankingViewModel model,
      required int indexTab}) {
    String rightText = "";
    Color colorPrimary = Colors.green.shade500;
    if (indexTab < 2) {
      rightText = model.getStringPercentChange();
      colorPrimary = model.getColorChart();
    } else if (indexTab == 2) {
      rightText = model.totalVol;
    } else if (indexTab == 3) {
      rightText = model.totalVal;
    }
    return Container(
      height: 45,
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 7),
      width: double.infinity,
      decoration: BoxDecoration(
        color: ColorConstants().black5MBKE,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 9,
          ),
          Text(
            (index + 1).toString(),
            style: GlobalStyles.normalStyle.copyWith(
                color: index < 3
                    ? ColorConstants().purple2
                    : ColorConstants().white1MBKE,
                fontWeight: FontWeight.bold),
          ),
          SizedBox(
            width: 12,
          ),
          Text(
            model.code,
            style: GlobalStyles.normalStyle.copyWith(
                color: ColorConstants().white1MBKE,
                fontWeight: FontWeight.bold),
          ),
          Spacer(),
          Text(
            rightText,
            style: GlobalStyles.normalStyle
                .copyWith(color: colorPrimary, fontWeight: FontWeight.normal),
          ),
          SizedBox(
            width: 9,
          ),
        ],
      ),
    );
  }
}
