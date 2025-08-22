import 'package:flutter/material.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/watch_list/model/watch_list_view_model.dart';
import 'package:msvn/src/screens/watch_list/sub_screen/add_stock/add_stock_screen.dart';
import 'package:msvn/src/screens/watch_list/watch_list_provider.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/data_grid_row/data_grid_row_stock.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:shared/modules/index_getIndex/model/stockes.dart';
import 'package:shared/modules/priceboard/bloc/priceboard/model/model_sort_data.dart';
// import 'package:shared/modules/priceboard/bloc/priceboard/model/model_sort_data.dart';

import '../put_through/widget/textfiel_search.dart';
import '../watch_list/watch_list_screen.dart';
import 'model/sort_model.dart';
import 'widget/pulldown_filter.dart';

class PriceBoardScreen extends StatefulWidget {
  int selectIndexCode;
  String? nameWatchlist;
  PriceBoardScreen({super.key, this.selectIndexCode = 0, this.nameWatchlist});

  @override
  State<PriceBoardScreen> createState() => _PriceBoardScreenState();
}

class _PriceBoardScreenState extends State<PriceBoardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late CGMOperationScreenBloc cgmOperationScreenBloc;
  WatchListViewModel? _watchListViewModel;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    cgmOperationScreenBloc =
        CGMOperationScreenController().cgmOperationScreenBloc;
    cgmOperationScreenBloc.add(CGMOperationScreenEventGetStockList(
        listName: listMarketModel1[selectIndexCode].code));
    selectIndexCode = widget.selectIndexCode;
    if (priceboardBloc != null) {
      _getDataPriceBoartd(
          indexCode: _watchListViewModel == null
              ? listMarketModel1[selectIndexCode].code
              : "",
          modelSortData: getModelSortData(
              indexPack: _watchListViewModel == null ? selectIndexCode : null,
              indexCondition: indexCondition,
              model: _watchListViewModel));
      HubConnectionCustomController().hubConnectioBloc.unSubStockList();
      HubConnectionCustomController()
          .hubConnectioBloc
          .subStockList(listMarketModel1[selectIndexCode].code);
      // priceboardBloc!.subStockList(listMarketModel1[selectIndexCode].code);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  PriceboardBloc priceboardBloc = PriceboardBlocController().priceboardBloc;
  int selectIndexCode = 0;
  int indexCondition = 0;
  String listSymbol = "";
  bool iShow = false;
  bool isLoading = false;
  WatchListBloc watchListBloc = WatchListController().watchListBloc;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: InkWell(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        WatchListProvider(onTap: (model, index) {
                          print("d,las,aosf");
                          if (model == null) {
                            setState(() {
                              selectIndexCode = index!;
                              _watchListViewModel = null;
                            });
                            print("Duy: Load new " +
                                listMarketModel1[index!].name);
                            _getDataPriceBoartd(
                                indexCode: _watchListViewModel == null
                                    ? listMarketModel1[selectIndexCode].code
                                    : "",
                                modelSortData: getModelSortData(
                                    indexPack: _watchListViewModel == null
                                        ? selectIndexCode
                                        : null,
                                    indexCondition: indexCondition,
                                    model: model));
                          } else {
                            setState(() {
                              _watchListViewModel = model;
                            });
                            _getDataPriceBoartd(
                                indexCode: _watchListViewModel == null
                                    ? listMarketModel1[selectIndexCode].code
                                    : "",
                                modelSortData: getModelSortData(
                                    indexPack: _watchListViewModel == null
                                        ? selectIndexCode
                                        : null,
                                    indexCondition: indexCondition,
                                    model: model));
                          }

                          Navigator.pop(context);
                        })));
          },
          child: Row(
            children: [
              Text(
                _watchListViewModel != null
                    ? _watchListViewModel!.name
                    : listMarketModel1[selectIndexCode].name,
                style: GlobalStyles.normalStyle
                    .copyWith(color: Colors.white, fontSize: 20),
              ),
              if (iShow == true) ...[
                Icon(Icons.keyboard_arrow_right,
                    size: 30, color: ColorConstants().white1MBKE)
              ] else ...[
                Icon(Icons.keyboard_arrow_down,
                    size: 30, color: ColorConstants().white1MBKE)
              ]
            ],
          ),
        ),
        actions: [
          InkWell(
            onTap: () {
              _getDataPriceBoartd(
                  indexCode: _watchListViewModel == null
                      ? listMarketModel1[selectIndexCode].code
                      : "",
                  modelSortData: getModelSortData(
                      indexPack:
                          _watchListViewModel == null ? selectIndexCode : null,
                      indexCondition: indexCondition,
                      model: _watchListViewModel));
            },
            child: const Padding(
              padding: EdgeInsets.all(16.0),
              child: Icon(
                Icons.refresh,
                size: 25,
              ),
            ),
          ),
          SizedBox(
            width: 5,
          ),
          SizedBox(
            width: 5,
          ),
          PullDownFilter(
            onChange: (index) {
              setState(() {
                indexCondition = index;
              });
              _getDataPriceBoartd(
                  indexCode: _watchListViewModel == null
                      ? listMarketModel1[selectIndexCode].code
                      : "",
                  modelSortData: getModelSortData(
                      indexPack:
                          _watchListViewModel == null ? selectIndexCode : null,
                      indexCondition: indexCondition,
                      model: _watchListViewModel));

              cgmOperationScreenBloc.add(CGMOperationScreenEventGetStockList(
                  listName: listMarketModel1[selectIndexCode].code));
              PriceboardBlocController()
                  .priceboardBloc!
                  .emit(PriceboardLoading());
              HubConnectionCustomController()
                  .hubConnectioBloc!
                  .unSubStockList();
              HubConnectionCustomController()
                  .hubConnectioBloc!
                  .subStockList(listMarketModel1[selectIndexCode].code);
            },
          ),
          SizedBox(
            width: 10,
          ),
        ],
      ),
      body: BlocListener<CGMOperationScreenBloc, CGMOperationScreenState>(
        bloc: cgmOperationScreenBloc,
        listener: (BuildContext context, CGMOperationScreenState state) {
          print("CGMOperationScreenState: " + state.toString());
          if (state is CGMOperationScreenGetStockListDone) {
            setState(() {
              listSymbol = state.listStock.join(",");
            });
          }
        },
        // child: Container(),
        child: Column(
          children: [
            if (_watchListViewModel != null) ...[
              BlocListener<WatchListBloc, WatchListState>(
                bloc: watchListBloc,
                listener: (BuildContext context, WatchListState state) {
                  print("WatchListState: " + state.toString());
                  if (state is WatchListInitial) {
                    setState(() {
                      isLoading = false;
                    });
                  }
                  if (state is WatchListLoading) {
                    setState(() {
                      isLoading = true;
                    });
                  }
                  if (state is WatchListFavouriteActionsDone) {
                    // _getListFavourite();
                    _getDataPriceBoartd(
                        indexCode: _watchListViewModel == null
                            ? listMarketModel1[selectIndexCode].code
                            : "",
                        modelSortData: getModelSortData(
                            indexPack: _watchListViewModel == null
                                ? selectIndexCode
                                : null,
                            indexCondition: indexCondition,
                            model: _watchListViewModel));
                    isLoading = false;
                    Navigator.pop(context);
                  }
                  if (state is WatchListDeleteFavouriteActionsDone) {
                    _getListFavourite();
                    isLoading = false;
                    Navigator.pop(context);
                  }
                  if (state is WatchListError) {
                    // if (isError == false) {
                    isLoading = false;
                    if (state.retCode == null) {
                      showErrorAlertBVSC(context, state.message!, null, () {
                        watchListBloc.emit(WatchListInitial());
                      });
                    } else {
                      showErrorAlertBVSC(
                          context,
                          getCodeECS(
                            int.parse(state.retCode!),
                          ),
                          state.retCode, () {
                        if (state.retCode != null) {
                          if (state.retCode == "9" ||
                              state.retCode == "30" ||
                              state.retCode == "37") {
                            print("WatchListState: Outttttt");

                            AuthenticationBloc authenticationBloc =
                                AuthenticationBlocController()
                                    .authenticationBloc;
                            authenticationBloc.add(AuthenticationLogOut());
                            Future.delayed(const Duration(milliseconds: 50),
                                () {
                              authenticationBloc.add(AuthenticationLogOut());
                              Navigator.pushNamedAndRemoveUntil(
                                  context, '/auth', (route) => false);
                            });
                          }
                        }
                        watchListBloc.emit(WatchListInitial());
                      });
                    }
                  }
                },
                child: MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                  child: Container(
                    // height: 40,
                    margin: EdgeInsets.fromLTRB(15, 10, 15, 10),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Theme.of(context).shadowColor,
                    ),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                          textSelectionTheme: TextSelectionThemeData(
                              selectionColor: Colors.blue)),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                            color: Theme.of(context).shadowColor,
                            borderRadius: BorderRadius.circular(14)),
                        child: TextField(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AddStockProvider(
                                  watchListBloc: watchListBloc,
                                  watchListViewModel: _watchListViewModel!,
                                ),
                              ),
                            );
                          },
                          readOnly: true,
                          inputFormatters: [
                            UpperCaseTextFormatter(),
                          ],
                          onChanged: (value) {
                            // setState(() {
                            //   searchNormal = widget.searchController.text;
                            // });
                          },
                          onEditingComplete: () {
                            FocusManager.instance.primaryFocus?.unfocus();

                            // filterHistory(status, type);
                            // setState(() {
                            //   searchNormal = widget.searchController.text;
                            // });
                          },
                          style: GlobalStyles2.normalStyle.copyWith(
                            color: Theme.of(context).primaryColorDark,
                            fontSize: titleSize,
                          ),
                          // controller: widget.controller,
                          cursorColor: Theme.of(context).primaryColorDark,
                          decoration: InputDecoration(
                            labelStyle: GlobalStyles2.normalStyle.copyWith(
                              fontSize: textSize,
                              color: Theme.of(context).primaryColorDark,
                            ),
                            hintText: LocaleKeys.searchIdStock.tr(),
                            hintStyle: GlobalStyles2.normalStyle.copyWith(
                              color: ColorConstants().grey1IDP,
                              fontSize: titleSize,
                            ),
                            border: InputBorder.none,
                            icon: GestureDetector(
                              onTap: () {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              child: SvgPicture.asset(
                                'assets/images/svg/search.svg',
                                color: ColorConstants().grey1IDP,
                              ),
                            ),
                            // suffixIcon: SvgPicture.asset(
                            //   'assets/images/svg/microphone.svg',
                            //   color: ColorConstants().grey1IDP,
                            // ),
                            suffixIconConstraints: const BoxConstraints(
                              maxHeight: 16,
                              maxWidth: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
            Expanded(
              child: DataGridRowStock(
                priceboardBloc: priceboardBloc,
                listSymbol: listSymbol,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _getListFavourite() {
    watchListBloc
        .add(WatchListGetFavouriteList(accountNo: selectAccout, isBVSC: false));
  }

  _getDataPriceBoartd(
      {required String indexCode, required ModelSortData modelSortData}) {
    priceboardBloc.reload(indexCode: indexCode, modelSortData: modelSortData);
  }
}
