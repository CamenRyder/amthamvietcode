import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/account_Information/account_information_provider.dart';

import 'package:msvn/src/screens/filter_screen/filter_screen.dart';
import 'package:msvn/src/screens/market/model/advances_model.dart';
import 'package:msvn/src/screens/market/widgets/chart/chart_combine_market.dart';
import 'package:msvn/src/screens/market/widgets/chart/colum_change_chart.dart';
import 'package:msvn/src/screens/market/widgets/chart/net_flow_chart.dart';
import 'package:msvn/src/screens/market/widgets/circle_chart.dart';
import 'package:msvn/src/screens/market/widgets/datagird/model_datagird.dart';
import 'package:msvn/src/screens/market/widgets/datagird/top_securities.dart';
import 'package:msvn/src/screens/market/widgets/list_button.dart';
import 'package:msvn/src/screens/market/widgets/list_index_snapshot.dart';
import 'package:msvn/src/screens/market/widgets/list_stock_snapshot.dart';
import 'package:msvn/src/screens/noutification/noutification_screen.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/load_icon.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/modules/index_getIndex/bloc/index_getIndexes/index_getIndexes_event.dart';
import 'package:shared/modules/index_getIndex/bloc/index_getIndexes/index_getIndexes_state.dart';
import 'package:shared/modules/index_getIndex/model/index_getIndexes.dart';
import 'package:shared/modules/index_resolution/models/index_resolution_model.dart';
import 'package:shared/modules/market/bloc/market_tab/market_tab_bloc_public.dart';
import 'package:shared/modules/snapshot_index/bloc/snapshot_index_bloc.dart';
import 'package:shared/modules/snapshot_index/bloc/snapshot_index_event.dart';
import 'package:shared/modules/snapshot_stock/bloc/snapshot_stock_bloc.dart';
import 'package:shared/modules/snapshot_stock/bloc/snapshot_stock_event.dart';
import 'search_screen.dart';

// ignore: must_be_immutable
class BodyMarketScreen extends StatefulWidget {
  PageController pagecontroller = PageController();
  BodyMarketScreen({super.key, required this.pagecontroller});

  @override
  State<BodyMarketScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<BodyMarketScreen> {
  ScrollController scrollController = new ScrollController();
  late MarketTabBloc marketTabBloc;
  List<Stock> lstStock = [];
  bool iShow = false;
  late IndexGetIndexesBloc indexesBloc;
  late SnapshotIndexBloc snapshotIndexBloc;
  late SnapshotStockBloc snapshotStockBloc;
  bool isSearch = false;
  @override
  void initState() {
    // TODO: implement initState
    indexesBloc = IndexGetIndexesController().indexesBloc;
    marketTabBloc = MarketTabBlocController().marketTabBloc;
    indexesBloc.add(GetIndexGetIndexes(
        indexList: ["VN30", "VN", "HNX30", "HNXIndex", "HNXUpcomIndex"]));
    marketTabBloc.add(ChangeTab(stock: Stock(), market: "HNXIndex"));
    snapshotIndexBloc = MarketTabBlocController().snapshotIndexBloc;
    snapshotIndexBloc.add(GetSnapshotIndexEvent());
    snapshotStockBloc = MarketTabBlocController().snapshotStockBloc;
    snapshotStockBloc.add(GetSnapshotStockEvent());

    super.initState();
  }

  num sumVolum(List<AdvancesModel> list) {
    num sum = 0;
    for (int i = 0; i < list.length; i++) {
      sum = sum + list[i].volum;
    }
    return sum;
  }

  List<ModelDataGrid> listModel =
      getTopModelDataGrid(listTopIncreasesmodel, true);
  int selectTop = 0;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          leading: Padding(
              padding: EdgeInsets.fromLTRB(20, 12, 0, 12),
              child: Image.asset('assets/images/png/logo_square1.png')),
          title: SearchScreen(
            itemSubmitted: (String) {
              Navigator.pushNamed(context, '/sharedetail', arguments: String);
            },
          ),
          centerTitle: false,
          actions: <Widget>[
            InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => NoutificationScreen()),
                  );
                },
                child: SvgPicture.asset('assets/images/svg/nouti_icon.svg')),
            const SizedBox(
              width: 5,
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => AccoutInformationProvider(
                            isSetting: false,
                          )),
                );
              },
              child: CircleAvatar(
                radius: 11,
                backgroundImage: avatar == null
                    ? Image.network(
                        'https://w7.pngwing.com/pngs/340/946/png-transparent-avatar-user-computer-icons-software-developer-avatar-child-face-heroes-thumbnail.png',
                      ).image
                    : FileImage(
                        avatar!,
                      ),
              ),
            ),
            SizedBox(
              width: 20,
            )
          ],
          shadowColor: Colors.transparent,
        ),
        // backgroundColor: ColorConsta nts().black2MBKE,
        body: Column(
          children: [
            Expanded(
              child: CustomScrollView(slivers: <Widget>[
                // SliverAppBar(
                //   backgroundColor: ColorConstants().black2MBKE,
                //   elevation: 0,
                //   shadowColor: ColorConstants().transparentMBKE,
                //   leading: Padding(
                //       padding: EdgeInsets.all(12),
                //       child: Image.asset('assets/images/png/logo_square.png')),
                //   title: Container(
                //     width: double.infinity,
                //     height: 35,
                //     decoration: BoxDecoration(
                //       color: ColorConstants().black3MBKE,
                //       borderRadius: BorderRadius.circular(5),
                //     ),
                //     child: Row(
                //       mainAxisSize: MainAxisSize.max,
                //       children: [
                //         Padding(
                //             padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                //             child:
                //                 SvgPicture.asset("assets/images/svg/search_icon.svg")),
                //         AutoSizeText(
                //           'Tìm kiếm mã CK',
                //           style: GlobalStyles.normalStyle.copyWith(
                //               fontSize: 14, color: ColorConstants().grey1MBKE),
                //         )
                //       ],
                //     ),
                //   ),
                //   centerTitle: false,
                //   actions: <Widget>[
                //     SvgPicture.asset('assets/images/svg/nouti_icon.svg'),
                //     const SizedBox(
                //       width: 5,
                //     ),
                //      Padding(
                //       padding: EdgeInsets.only(left: 8.0, right: 8.0),
                //       child: CircleAvatar(
                //         radius: 11,
                //         backgroundColor: ColorConstants().red1MBKE,
                //       ),
                //     )
                //   ],
                // ),
                SliverList(
                  delegate: SliverChildListDelegate([
                    Container(
                      height: GetSize().getHeight(context) < 700
                          ? GetSize().getHeight(context) * 1.8 / 4
                          : GetSize().getHeight(context) * 1 / 3,
                      // ignore: sort_child_properties_last
                      child: Stack(
                        children: [
                          Container(
                            color: const Color.fromRGBO(35, 35, 35, 0.65),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Row(
                                  // ignore: prefer_const_literals_to_create_immutables
                                  children: [
                                    AutoSizeText(
                                        LocaleKeys.yourNetWorth.tr() + " ",
                                        maxFontSize: 16,
                                        minFontSize: 14,
                                        style: GlobalStyles.normalStyle
                                            .copyWith(
                                                fontWeight: FontWeight.w400)),
                                    Expanded(
                                        child:
                                            ChangeAccout(spaceBetween: false)),
                                  ],
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    AutoSizeText("1,306,630,000",
                                        minFontSize: 20,
                                        maxFontSize: 24,
                                        style: GlobalStyles.boldStyle.copyWith(
                                            color:
                                                ColorConstants().white1MBKE)),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        AutoSizeText(
                                            LocaleKeys.lastUpdate.tr() +
                                                " " +
                                                DateTime.now().hour.toString() +
                                                ":" +
                                                DateTime.now()
                                                    .minute
                                                    .toString(),
                                            maxFontSize: 14,
                                            minFontSize: 12,
                                            style: GlobalStyles.normalStyle),
                                        Icon(
                                          size: 20,
                                          Icons.update_sharp,
                                          color: ColorConstants().grey1MBKE,
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                                PieChartSample2()
                              ],
                            ),
                          ),
                        ],
                      ),
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: Image.asset(
                            'assets/images/png/martket_background.png',
                          ).image,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 25.0, 20, 0),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(5),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const FilterScreen()),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: ColorConstants().buttonColor,
                          ),
                          width: double.infinity,
                          height: 50,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.filter_alt,
                                  size: 20, color: ColorConstants().grey1MBKE),
                              Text(
                                LocaleKeys.Filter.tr(),
                                style: GlobalStyles.normalStyle.copyWith(
                                    fontSize: 15,
                                    color: ColorConstants().white1MBKE),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    SnapshotIndexList(
                      snapshotIndexBloc: snapshotIndexBloc,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 25.0, 20, 15),
                      child: AutoSizeText(
                        LocaleKeys.marketOverview.tr(),
                        minFontSize: 20,
                        maxFontSize: 24,
                        style: GlobalStyles.boldStyle.copyWith(
                            // fontWeight: FontWeight.w500,
                            color: ColorConstants().white1MBKE),
                      ),
                    )
                  ]),
                ),

                //Market Overview
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: GetSize().getHeight(context) / 2 + 25,
                    child: Column(
                      children: [
                        BlocBuilder<IndexGetIndexesBloc, IndexGetIndexesState>(
                          bloc: indexesBloc,
                          builder: (BuildContext context,
                              IndexGetIndexesState state) {
                            print("IndexGetIndexesState: " + state.toString());
                            if (state is IndexGetIndexesGetDone) {
                              for (int i = 0;
                                  i < state.indexeses.stockes!.length;
                                  i++) {
                                if (state.indexeses.stockes![i].market == "O") {
                                  //
                                  listMarketModel[0].webTradingStatus = state
                                      .indexeses.stockes![i].webTradingStatus!;
                                  lstStock.add(state.indexeses.stockes![i]);
                                } else if (state.indexeses.stockes![i].market ==
                                    "V") {
                                  listMarketModel[0].webTradingStatus = state
                                      .indexeses.stockes![i].webTradingStatus!;
                                  lstStock.add(state.indexeses.stockes![i]);
                                } else if (state.indexeses.stockes![i].market ==
                                    "N") {
                                  listMarketModel[0].webTradingStatus = state
                                      .indexeses.stockes![i].webTradingStatus!;
                                  lstStock.add(state.indexeses.stockes![i]);
                                } else if (state.indexeses.stockes![i].market ==
                                    "H") {
                                  listMarketModel[0].webTradingStatus = state
                                      .indexeses.stockes![i].webTradingStatus!;
                                  lstStock.add(state.indexeses.stockes![i]);
                                } else if (state.indexeses.stockes![i].market ==
                                    "U") {
                                  listMarketModel[0].webTradingStatus = state
                                      .indexeses.stockes![i].webTradingStatus!;
                                  lstStock.add(state.indexeses.stockes![i]);
                                }
                              }
                              //return Text("Market Item 2", style: GlobalStyles.boldStyle .copyWith(color: ColorConstants().green1MBKE));
                            }
                            if (state is IndexGetIndexesGetFailure) {
                              ShowToarCustom().showError(state.message);
                              indexesBloc.emit(IndexGetIndexesInitial());
                            }
                            return LoadIcon();
                          },
                        ),
                        BlocBuilder<MarketTabBloc, MarketTabState>(
                          bloc: marketTabBloc,
                          builder:
                              (BuildContext context, MarketTabState state) {
                            if (state is ChangeTabDone) {
                              var resoution = state.resolutiones;
                              print("d");
                              //return Text("Market Item 33", style: GlobalStyles.boldStyle .copyWith(color: ColorConstants().green1MBKE));
                              Stock? stock = state.stock;
                              List<IndexResolutionItem> resolution =
                                  state.resolutiones.result!;
                              return ChartCombineMarket(
                                  listResolution:
                                      state.resolutiones.result ?? []);
                            }
                            //if (state is IndexGetIndexesGetFailure) {
                            //}
                            return LoadIcon();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                // SliverToBoxAdapter(
                //   child: SizedBox(
                //     height: GetSize().getHeight(context) / 6,
                //     child: ListView.builder(
                //         // controller: scrollController,
                //         // physics: NeverScrollableScrollPhysics(),
                //         scrollDirection: Axis.horizontal,
                //         itemBuilder: ((context, index) {
                //           return ChildMarketOverview(§
                //             percent: 30,
                //             change: 20,
                //             indexValue: 500,
                //             deciline: 3,
                //             advance: 3,
                //             nochange: 3,
                //             title: "op",
                //           );
                //         })),
                //   ),
                // ),

                SliverList(
                  delegate: SliverChildListDelegate([
                    SizedBox(
                      height: 30,
                    ),
                    ColumnChangeChart(),
                    SizedBox(
                      height: 15,
                    ),
                    NetFlowChart(),
                    SizedBox(
                      height: 15,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: Row(
                        children: [
                          AutoSizeText(
                            LocaleKeys.topSecurities.tr(),
                            maxFontSize: 24,
                            minFontSize: 20,
                            style: GlobalStyles.boldStyle
                                .copyWith(color: ColorConstants().white1MBKE),
                          ),
                          Spacer(),
                          PullDownButton(
                            itemBuilder: (context) => [
                              // PullDownMenuTitle(title: Text(LocaleKeys.language.tr())),
                              // const PullDownMenuDivider(),
                              PullDownMenuItem.selectable(
                                title: 'Increases',
                                selected: selectTop == 0 ? true : false,
                                onTap: () async {
                                  selectTop = 0;
                                  setState(() {
                                    listModel = getTopModelDataGrid(
                                        listTopIncreasesmodel, true);
                                  });
                                },
                              ),

                              PullDownMenuItem.selectable(
                                title: 'Decrease',
                                selected: selectTop == 1 ? true : false,
                                onTap: () async {
                                  selectTop = 1;
                                  setState(() {
                                    listModel = getTopModelDataGrid(
                                        listTopIncreasesmodel, false);
                                  });
                                },
                              ),
                            ],
                            position: PullDownMenuPosition.automatic,
                            buttonBuilder: (context, showMenu) =>
                                CupertinoButton(
                                    onPressed: showMenu,
                                    padding: EdgeInsets.zero,
                                    child: Text(
                                      selectTop == 0 ? "Increases" : "Decrease",
                                      style: GlobalStyles.normalStyle
                                          .copyWith(color: Colors.white),
                                    )),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    ListOptionButton(
                      onTap: (number) {
                        if (selectTop == 0) {
                          setState(() {
                            listModel = getTopModelDataGrid(
                                listTopIncreasesmodel, true);
                          });
                        } else {
                          setState(() {
                            listModel = getTopModelDataGrid(
                                listTopIncreasesmodel, false);
                          });
                        }
                      },
                      listTitle: [
                        LocaleKeys.toDay.tr(),
                        LocaleKeys.aWeek.tr(),
                        LocaleKeys.aMonth.tr()
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: SizedBox(
                          height: 360,
                          child: TopSecurities(
                            listmodel: listModel,
                          )),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: AutoSizeText(
                        LocaleKeys.topForeignTrading.tr(),
                        maxFontSize: 24,
                        minFontSize: 20,
                        style: GlobalStyles.boldStyle
                            .copyWith(color: ColorConstants().white1MBKE),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    ListOptionButton(
                      onTap: (number) {},
                      listTitle: [
                        'Buy Net',
                        "Sell Net",
                        "F buy volume",
                        'F sell volume',
                        "F buy volume",
                        "F sell volume"
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: SizedBox(
                          height: 360,
                          child: TopSecurities(
                            listmodel: listModel,
                          )),
                    ),
                    ListStockSnapshot(
                      bloc: snapshotStockBloc,
                    ),
                  ]),
                ),
                // //Market news
                // SliverList(
                //   delegate: SliverChildListDelegate([
                //     Padding(
                //       padding: const EdgeInsets.fromLTRB(20, 25.0, 20, 25.0),
                //       child: AutoSizeText(LocaleKeys.marketNews.tr(),
                //           minFontSize: 18,
                //           maxFontSize: 24,
                //           style: Theme.of(context).textTheme.headline2!.copyWith(
                //                 fontWeight: FontWeight.w500,
                //               )),
                //     )
                //   ]),
                // ),

                // SliverList(
                //   delegate: SliverChildBuilderDelegate(((context, index) {
                //     return ChildMarketNew();
                //   })),
                // ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  // getCode(String codeExchanges) {
  //   for (int i = 0; i < listMarketModel.length; i++) {
  //     if (codeExchanges == listMarketModel[i].market) {
  //       return listMarketModel[i].marketCode;
  //     }
  //   }
  // }
}
