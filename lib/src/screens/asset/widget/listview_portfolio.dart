import 'package:flutter/material.dart';
import 'package:msvn/src/screens/asset/widget/model.dart';
import 'package:msvn/src/screens/asset/widget/orderinfo_datagridsource.dart';
import 'package:shared/modules/asset/bloc/portfolio/portfolio_bloc_public.dart';
import 'package:shared/modules/asset/models/portfolio_model.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:msvn/main.dart';

class DataGiridSummary extends StatefulWidget {
  List<PortfolioItem> portfolioItemes;
  AssetBloc assetBloc;
  DataGiridSummary(
      {super.key, required this.portfolioItemes, required this.assetBloc});

  @override
  State<DataGiridSummary> createState() => _DataGiridSummaryState();
}

class _DataGiridSummaryState extends State<DataGiridSummary> {
  List<Portfolio> portfolio = [];
  changeData(List<PortfolioItem> _portfolioItemes) {
    print("leght: " + _portfolioItemes.length.toString());
    portfolio = [];
    for (int i = 0; i < widget.portfolioItemes.length; i++) {
      portfolio.add(Portfolio(
          _portfolioItemes[i].symbol.toString(),
          _portfolioItemes[i].total!,
          _portfolioItemes[i].available!,
          _portfolioItemes[i].averagePrice!,
          _portfolioItemes[i].marketPrice!,
          _portfolioItemes[i].investValue! / 1000,
          _portfolioItemes[i].currentInvestValue! / 1000,
          _portfolioItemes[i].tempProfit!,
          _portfolioItemes[i].percentProfit!));
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    portfolio = [];
    changeData(widget.portfolioItemes);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AssetBloc, AssetState>(
      bloc: widget.assetBloc,
      listener: (BuildContext context, AssetState state) {
        // if (state is PortfolioGetDone) {
        //   changeData(state.portfolioModelResponse.result!.itemList!);
        // }
      },
      child: SfDataGridTheme(
        data: SfDataGridThemeData(
            headerColor: ColorConstants().black1MBKE.withOpacity(0.3)),
        child: SfDataGrid(
            columnWidthMode: ColumnWidthMode.fitByColumnName,
            horizontalScrollPhysics: const ClampingScrollPhysics(),
            source: BranchDataGridSource(branches: portfolio, context: context),
            rowHeight: 65.0,
            allowSorting: true,
            columns: <GridColumn>[
              GridColumn(
                columnName: 'symbol',
                label: Container(
                  alignment: Alignment.center,
                  child: AutoSizeText(
                    minFontSize: 12,
                    maxFontSize: 16,
                    LocaleKeys.symbol.tr(),
                    softWrap: true,
                    style: GlobalStyles.boldStyle.copyWith(
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              GridColumn(
                columnName: 'vol',
                label: Container(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AutoSizeText(
                          minFontSize: 8,
                          maxFontSize: 12,
                          LocaleKeys.vol.tr(),
                          softWrap: true,
                          style: GlobalStyles.boldStyle.copyWith(
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        AutoSizeText(
                          minFontSize: 8,
                          maxFontSize: 12,
                          LocaleKeys.avai.tr(),
                          softWrap: true,
                          style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().grey3MBKE,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              GridColumn(
                columnName: 'price',
                label: Container(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AutoSizeText(
                          minFontSize: 8,
                          maxFontSize: 12,
                          LocaleKeys.aPrice.tr(),
                          softWrap: true,
                          style: GlobalStyles.boldStyle.copyWith(
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        AutoSizeText(
                          minFontSize: 8,
                          maxFontSize: 12,
                          LocaleKeys.mPrice.tr(),
                          softWrap: true,
                          style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().grey3MBKE,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              GridColumn(
                columnName: 'investVal',
                label: Container(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AutoSizeText(
                          minFontSize: 8,
                          maxFontSize: 12,
                          LocaleKeys.investValue.tr(),
                          softWrap: true,
                          style: GlobalStyles.boldStyle.copyWith(
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.clip,
                        ),
                        AutoSizeText(
                          minFontSize: 8,
                          maxFontSize: 12,
                          LocaleKeys.marketValue.tr(),
                          softWrap: true,
                          style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().grey3MBKE,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              GridColumn(
                columnName: 'pl',
                columnWidthMode: ColumnWidthMode.fitByCellValue,
                label: Container(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AutoSizeText(
                          minFontSize: 8,
                          maxFontSize: 12,
                          'P/L',
                          softWrap: true,
                          style: GlobalStyles.boldStyle.copyWith(
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        AutoSizeText(
                          minFontSize: 8,
                          maxFontSize: 12,
                          '% P/L',
                          softWrap: true,
                          style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().grey3MBKE,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ]),
      ),
    );
  }
}
