import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market_place/model/industry_model.dart';
import 'package:msvn/src/screens/market_place/model/stock_ranking_view_model.dart';
import 'package:msvn/src/screens/market_place/widgets/stock_of_industry_widget.dart';
import 'package:shared/modules/market/bloc/stock_of_industry/stock_of_industry_bloc.dart';
import 'package:shared/modules/market/bloc/stock_of_industry/stock_of_industry_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

// ignore: must_be_immutable
class ListStockOfIndustryWidget extends StatelessWidget {
  StockOfIndustryBloc bloc;
  ListStockOfIndustryWidget({required this.bloc});

  @override
  Widget build(BuildContext context) {
    final widthWidget = MediaQuery.of(context).size.width * 0.4;
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 7),
        child: Column(
          children: [
            SizedBox(height: 15),
            Material(
              // nếu sử dụng thẻ Material + inkwell => customize note splash khi nhấn. còn gesture thì ko :)
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/industries');
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      AutoSizeText(LocaleKeys.branch.tr(),
                          maxFontSize: 20,
                          minFontSize: 18,
                          style: GlobalStyles.normalStyle.copyWith(
                              fontWeight: FontWeight.bold,
                              color: ColorConstants().white1MBKE)),
                      Spacer(),
                      Icon(
                        LucideIcons.chevronRight,
                        size: 18,
                        color: ColorConstants().white1MBKE,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            BlocBuilder<StockOfIndustryBloc, StockOfIndustryState>(
                bloc: bloc,
                builder: (context, state) {
                  if (state.isLoading == true) {
                    return SizedBox(
                      // loading with skeleton
                      height: widthWidget,
                      child: Skeletonizer(
                        enabled: true,
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) =>
                              StockOfIndustryWidget(
                                  widgetWidth: widthWidget,
                                  industry: dummyData[index],
                                  onTap: () {},
                                  onPinTap: () {}),
                          itemCount: dummyData.length,
                        ),
                      ),
                    );
                  }
                  if (state.isError == true) {
                    // package data local or api error
                    return SizedBox(
                      height: widthWidget,
                      child: Center(
                        child: Text("Error"),
                      ),
                    );
                  }
                  if (state.industries != null &&
                      state.industries!.length > 4) {
                    // have data (get from api)
                    List<IndustryModel> industries = [];
                    for (int i = 0; i < 5; i++) {
                      var dataModel = state.industries![i];
                      List<StockRankingViewModel> stocks = dataModel.stocks
                          .map((e) => StockRankingViewModel(
                              code: e.s ?? "",
                              changePercent: e.e ?? 0,
                              totalVal: "",
                              totalVol: ""))
                          .toList();
                      IndustryModel industryViewModel = IndustryModel(
                          name: dataModel.sectorName, stocks: stocks);
                      industries.add(industryViewModel);
                    }

                    return SizedBox(
                      height: widthWidget,
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) => StockOfIndustryWidget(
                            widgetWidth: widthWidget,
                            industry: industries[index],
                            onTap: () {
                              int sector = state.industries![index].sectorId;
                              Navigator.pushNamed(context, '/stockofindustry',
                                  arguments: {'sectorId': sector});
                            },
                            onPinTap: () {}),
                        itemCount: 5,
                      ),
                    );
                  }
                  return SizedBox(
                    height: widthWidget,
                    child: Text(
                      // sub state
                      "Chưa có dữ liệu",
                    ),
                  );
                }),
          ],
        ));
  }

  final List<IndustryModel> dummyData = [
    // dummy data -> use for skeleton ( do not delete)
    IndustryModel(
      name: "Y tế",
      stocks: List.generate(
          5,
          (index) => StockRankingViewModel(
              code: "BHA${index + 1}",
              changePercent: index + 1.2,
              totalVal: "",
              totalVol: "")),
    ),
    IndustryModel(
      name: "Nuôi trồng sản xuất",
      stocks: List.generate(
          5,
          (index) => StockRankingViewModel(
              code: "BHA${index + 1}",
              changePercent: index + 1.2,
              totalVal: "",
              totalVol: "")),
    ),
    IndustryModel(
      name: "Khoa học và công nghệ",
      stocks: List.generate(
          5,
          (index) => StockRankingViewModel(
              code: "BHA${index + 1}",
              changePercent: index + 1.2,
              totalVal: "",
              totalVol: "")),
    ),
  ];
}
