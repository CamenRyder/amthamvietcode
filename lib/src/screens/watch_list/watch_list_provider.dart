import 'package:flutter/material.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/watch_list/watch_list_screen.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:shared/modules/watch_list/models/favourite_list_response.dart';

import 'model/watch_list_view_model.dart';

class WatchListProvider extends StatefulWidget {
  void Function(WatchListViewModel?, int?) onTap;
  WatchListProvider({super.key, required this.onTap});

  @override
  State<WatchListProvider> createState() => _WatchListProviderState();
}

class _WatchListProviderState extends State<WatchListProvider> {
  late WatchListBloc watchListBloc;
  @override
  void initState() {
    print("init WatchListProvider");
    // TODO: implement initState
    watchListBloc = WatchListController().watchListBloc;
    _getListFavourite();
    super.initState();
  }

  List<WatchListViewModel> listViewModel = [];

  List<String> mapListValue(String value) {
    print("&apos:  " + value.replaceAll("&apos;", ""));
    String cutText = value.replaceAll("&apos;", "");
    List<String> _list = cutText.split(",");
    return _list;
  }

  List<WatchListViewModel> mapWatchListViewModel(
      List<FavouriteListItem> _listFavouriteListItem) {
    String _nameCheck = "";
    List<WatchListViewModel> list = [];
    for (int i = 0; i < _listFavouriteListItem.length; i++) {
      if (_nameCheck == _listFavouriteListItem[i].name!) {
      } else {
        _nameCheck = _listFavouriteListItem[i].name!;
        list.add(WatchListViewModel(
            id: _listFavouriteListItem[i].id!,
            name: _listFavouriteListItem[i].name!,
            type: _listFavouriteListItem[i].type!,
            listValue: mapListValue(_listFavouriteListItem[i].value!)));
      }
    }
    return list;
  }

  FavouriteListResponse? favouriteListResponse;
  List<FavouriteListItem> listFavouriteListItem = [];
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return BlocListener<WatchListBloc, WatchListState>(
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
        if (state is WatchListGetFavouriteListDone) {
          setState(() {
            listFavouriteListItem = state.favouriteListResponse.result!;
            print(listFavouriteListItem.length);
            listViewModel = mapWatchListViewModel(listFavouriteListItem);
            isLoading = false;
          });

          watchListBloc.emit(WatchListInitial());
        }
        if (state is WatchListFavouriteActionsDone) {
          _getListFavourite();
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
                      AuthenticationBlocController().authenticationBloc;
                  authenticationBloc.add(AuthenticationLogOut());
                  Future.delayed(const Duration(milliseconds: 50), () {
                    authenticationBloc.add(AuthenticationLogOut());
                    Navigator.pushNamedAndRemoveUntil(
                        context, '/auth', (route) => false);
                  });
                }
              }
              watchListBloc.emit(WatchListInitial());
            });
            // }
            //   setState(() {
            //     isError = true;
            //   });
            // } else {
            //   setState(() {
            //     isError = false;
            //   });
          }
        }
      },
      child: WatchListScreen(
          listFavouriteListItem: listFavouriteListItem,
          onTap: widget.onTap,
          isLoading: isLoading,
          listViewModel: listViewModel,
          watchListBloc: watchListBloc),
    );
  }

  _getListFavourite() {
    watchListBloc.add(WatchListGetFavouriteList(
        accountNo: subAccoutList.length != 0
            ? subAccoutList[0].accountNo!
            : selectAccout,
        isBVSC: false));
  }
}
