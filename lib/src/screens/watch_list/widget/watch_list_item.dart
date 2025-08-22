import 'package:flutter/material.dart';
import 'package:msvn/src/screens/watch_list/model/watch_list_view_model.dart';
import 'package:msvn/src/screens/watch_list/sub_screen/watch_stock/watch_stock_provider.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:shared/modules/watch_list/models/favourite_list_response.dart';

import '../../statement_msvn/widget/textFielSearch.dart';
import '../watch_list_screen.dart';
import 'dialog/dialog_delete_favourite.dart';

class WatchListItem extends StatefulWidget {
  WatchListType type;
  WatchListBloc watchListBloc;
  bool editting;
  WatchListViewModel watchListViewModel;
  void Function(WatchListViewModel?, int?) onTap;
  WatchListItem(
      {super.key,
      required this.type,
      required this.editting,
      required this.watchListViewModel,
      required this.watchListBloc,
      required this.onTap});

  @override
  State<WatchListItem> createState() => _WatchListItemState();
}

String mapValue(List<String> list) {
  String commaSeparatedNames = list.map((item) => item).toList().join(",");
  print("commaSeparatedNames: " + commaSeparatedNames);
  return commaSeparatedNames;
}

class _WatchListItemState extends State<WatchListItem> {
  bool isEditName = false;
  String nameChange = "";
  List<String> _stockList = [];
  late TextEditingController _textEditingController;
  @override
  void initState() {
    // TODO: implement initState
    _textEditingController =
        new TextEditingController(text: widget.watchListViewModel.name);
    nameChange = widget.watchListViewModel.name;
    _stockList = widget.watchListViewModel.listValue;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.editting == false) {
      isEditName = false;
    }
    return BlocListener<WatchListBloc, WatchListState>(
      bloc: widget.watchListBloc,
      listener: (BuildContext context, WatchListState state) {
        if (state is WatchListAddListStock) {
          setState(() {
            _stockList = state.listStock;
          });
        }
      },
      child: InkWell(
        onTap: widget.editting
            ? null
            : () {
                widget.onTap(widget.watchListViewModel, null);
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(  
                //         builder: (context) => WatchStockProvider(
                //               watchListBloc: widget.watchListBloc,
                //               watchListViewModel: widget.watchListViewModel,
                //             )));
              },
        child: Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Row(
            children: [
              widget.type == WatchListType.LOVE
                  ? SvgPicture.asset(
                      "assets/images/svg/watch_list_icon/watch_list_love_icon.svg",
                      height: 22,
                    )
                  : widget.type == WatchListType.SHIELD
                      ? SvgPicture.asset(
                          "assets/images/svg/watch_list_icon/watch_list-shield_icon.svg",
                          height: 22,
                        )
                      : SvgPicture.asset(
                          "assets/images/svg/watch_list_icon/watch_list_star_icon.svg",
                          height: 22,
                        ),
              SizedBox( 
                width: 10,
              ),
              // isEditName
              //     ? Expanded(
              //         child: Container(
              //           decoration: BoxDecoration(
              //               color: Theme.of(context).shadowColor,
              //               borderRadius: BorderRadius.circular(5)),
              //           child: TextField(
              //             autofocus: true,
              //             onChanged: (value) {
              //               print("onChanged");
              //             },
              //             onSubmitted: (value) {
              //               setState(() {
              //                 isEditName = false;
              //               });
              //               widget.watchListBloc.add(
              //                 WatchListUpdateFavouriteList(
              //                   accountNo: subAccoutList.length != 0
              //                       ? subAccoutList[0].accountNo!
              //                       : selectAccout,
              //                   favouriteId:
              //                       widget.watchListViewModel.id.toString(),
              //                   name: value,
              //                   value: mapValue(_stockList),
              //                 ),
              //               );
              //             },
              //             onEditingComplete: () {
              //               FocusManager.instance.primaryFocus?.unfocus();

              //               // filterHistory(status, type);
              //               // setState(() {
              //               //   searchNormal = widget.searchController.text;
              //               // });
              //             },
              //             style: GlobalStyles.normalStyle.copyWith(
              //                 color: Colors.white,
              //                 fontSize: 14,
              //                 fontWeight: FontWeight.w500),
              //             controller: _textEditingController,
              //             cursorColor: Theme.of(context).primaryColorDark,
              //             decoration: InputDecoration(
              //               contentPadding: EdgeInsets.all(5),
              //               isCollapsed: true,
              //               labelStyle: GlobalStyles.normalStyle.copyWith(
              //                   color: Colors.white,
              //                   fontSize: 14,
              //                   fontWeight: FontWeight.w500),

              //               border: InputBorder.none,
              //               // suffixIcon: SvgPicture.asset(
              //               //   'assets/images/svg/microphone.svg',
              //               //   color: ColorConstants().grey1IDP,
              //               // ),
              //             ),
              //           ),
              //         ),
              //       )
              //     :
              Text(
                _textEditingController.text,
                style: GlobalStyles.normalStyle.copyWith(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500),
              ),
              Spacer(),
              widget.editting
                  ? InkWell(
                      onTap: () {
                        showDialogDeleteFavouriteStock(
                            context: context,
                            onConfirm: () {
                              print("kllslslslslsslsl");
                              widget.watchListBloc.add(
                                  WatchListDeleteFavouriteActions(
                                      accountNo: subAccoutList.length != 0
                                          ? subAccoutList[0].accountNo!
                                          : selectAccout,
                                      favouriteId: widget.watchListViewModel.id
                                          .toString(),
                                      name: widget.watchListViewModel.name,
                                      value: mapValue(
                                          widget.watchListViewModel.listValue),
                                      isBVSC: false));
                            });
                      },
                      child: SvgPicture.asset(
                        "assets/images/svg/watch_list_icon/delete.svg",
                        height: 25,
                      ))
                  // Row(
                  //     children: [
                  //       InkWell(
                  //           onTap: () {
                  //             setState(() {
                  //               isEditName = !isEditName;
                  //             });
                  //           },
                  //           child: SvgPicture.asset(
                  //               "assets/images/svg/watch_list_icon/update_name.svg",
                  //               height: 25)),
                  //       SizedBox(
                  //         width: 10,
                  //       ),
                  //       InkWell(
                  //           onTap: () {
                  //             showDialogDeleteFavouriteStock(
                  //                 context: context,
                  //                 onConfirm: () {
                  //                   print("kllslslslslsslsl");
                  //                   widget.watchListBloc.add(
                  //                       WatchListDeleteFavouriteActions(
                  //                           accountNo: subAccoutList.length != 0
                  //                               ? subAccoutList[0].accountNo!
                  //                               : selectAccout,
                  //                           favouriteId: widget
                  //                               .watchListViewModel.id
                  //                               .toString(),
                  //                           name:
                  //                               widget.watchListViewModel.name,
                  //                           value: mapValue(widget
                  //                               .watchListViewModel.listValue),
                  //                           isBVSC: false));
                  //                 });
                  //           },
                  //           child: SvgPicture.asset(
                  //             "assets/images/svg/watch_list_icon/delete.svg",
                  //             height: 25,
                  //           )),
                  //     ],
                  //   )

                  : SizedBox()
            ],
          ),
        ),
      ),
    );
  }
}
  