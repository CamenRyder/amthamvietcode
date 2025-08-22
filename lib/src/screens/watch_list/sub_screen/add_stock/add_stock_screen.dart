import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/watch_list/model/add_stock_view_model.dart';
import 'package:msvn/src/screens/watch_list/model/watch_list_view_model.dart';
import 'package:msvn/src/screens/watch_list/widget/Item_add_stock.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:shared/modules/watch_list/models/stock_static_item_model.dart';

import '../../../statement_msvn/widget/textFielSearch.dart';

class AddStockProvider extends StatefulWidget {
  WatchListBloc watchListBloc;
  WatchListViewModel watchListViewModel;
  AddStockProvider({
    super.key,
    required this.watchListBloc,
    required this.watchListViewModel,
  });

  @override
  State<AddStockProvider> createState() => _AddStockProviderState();
}

class _AddStockProviderState extends State<AddStockProvider> {
  List<StockStaticItem> _listStockStaticItem = [];

  TextEditingController controller = new TextEditingController();
  List<AddStockViewModel> _listStockView = [];
  List<String> _stockList = [];
  @override
  void initState() {
    widget.watchListBloc.add(WatchListGetStockList());
    // TODO: implement initState
    _stockList = widget.watchListViewModel.listValue;
    super.initState();
  }

  bool _checkInStockList(String value) {
    for (int i = 0; i < _stockList.length; i++) {
      if (_stockList[i] == value) {
        return true;
      }
    }
    return false;
  }

  List<AddStockViewModel> mapAddStockViewModel(List<StockStaticItem> list) {
    List<AddStockViewModel> _list = [];
    for (int i = 0; i < list.length; i++) {
      _list.add(AddStockViewModel(
          id: i,
          symbol: list[i].stockSymbol!,
          fullName: list[i].securityName!,
          isCheck: _checkInStockList(list[i].stockSymbol!)));
    }
    return _list;
  }

  List<AddStockViewModel> _searchStock(
      {required String searchText, required List<AddStockViewModel> list}) {
    String key = searchText.toString().toUpperCase();
    // ignore: unnecessary_cast
    List<AddStockViewModel> showList = list
        .where((element) => element.symbol.contains(key))
        .toList() as List<AddStockViewModel>;
    return showList;
  }

  String mapValue(List<String> list) {
    String commaSeparatedNames = list.map((item) => item).toList().join(",");
    print("commaSeparatedNames: " + commaSeparatedNames);
    return commaSeparatedNames;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: BlocListener<WatchListBloc, WatchListState>(
        bloc: widget.watchListBloc,
        listener: (BuildContext context, WatchListState state) {
          print("WatchListState: " + state.toString());
          if (state is WatchListGetAllStockListDone) {
            setState(() {
              _listStockStaticItem = state.staticResponse.result!;
              _listStockView = mapAddStockViewModel(_listStockStaticItem);
            });
          }
          if (state is WatchListAddListStock) {
            for (int i = 0; i < state.listStock.length; i++) {
              print(i.toString() + ": " + state.listStock[i]);
            }
            setState(() {
              _stockList = state.listStock;
              _searchStock(
                  searchText: controller.text,
                  list: mapAddStockViewModel(_listStockStaticItem));
            });
            widget.watchListBloc.emit(WatchListInitial());
          }
        },
        child: Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                child: Container(
                  // height: 40,
                  margin: EdgeInsets.fromLTRB(5, 10, 5, 10),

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
                        inputFormatters: [
                          UpperCaseTextFormatter(),
                        ],
                        onChanged: (value) {
                          print("onChanged");
                          setState(() {
                            _listStockView = _searchStock(
                                searchText: value,
                                list:
                                    mapAddStockViewModel(_listStockStaticItem));
                          });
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
                        controller: controller,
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

                    // SearchScreen(
                    //     focusNode: focusNode,
                    //     // stockSymbol: '',
                    //     controller: widget.searchController,
                    //     itemSubmitted: (text) {
                    //       orderConfirmGet(widget.fromDate, widget.toDate,
                    //           widget.side, widget.searchController.text);
                    //     })
                  ),
                ),
              ),
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: GetSize().getHeight(context) - 200,
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        return ItemAddStock(
                            addStockViewModel: _listStockView[index],
                            onTap: () {
                              if (_listStockView[index].isCheck == true) {
                                setState(() {
                                  _listStockView[index].isCheck = false;
                                  _stockList.remove(
                                      _listStockStaticItem[index].stockSymbol!);
                                });

                                widget.watchListBloc.emit(WatchListAddListStock(
                                    listStock: _stockList));
                              } else {
                                setState(() {
                                  _listStockView[index].isCheck = true;
                                  _stockList.add(
                                      _listStockStaticItem[index].stockSymbol!);
                                });

                                widget.watchListBloc.emit(WatchListAddListStock(
                                    listStock: _stockList));
                              }
                            });
                      },
                      itemCount: _listStockView.length,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.all(20),
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: ColorConstants().mainColor
                        // : ColorConstants().yellowRelease.withOpacity(0.4),
                        ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        widget.watchListBloc.add(
                          WatchListUpdateFavouriteList(
                            accountNo: subAccoutList.length != 0
                                ? subAccoutList[0].accountNo!
                                : selectAccout,
                            favouriteId:
                                widget.watchListViewModel.id.toString(),
                            name: widget.watchListViewModel.name,
                            value: mapValue(_stockList),
                          ),
                        );
                      },
                      child: Center(
                        child: Text(
                          LocaleKeys.Confirm.tr(),
                          style: GlobalStyles.normalStyle.copyWith(
                              fontSize: appBarSize,
                              color: ColorConstants().black1MBKE,
                              fontWeight: FontWeight.w600),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )),
      ),
    );
  }
}
