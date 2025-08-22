import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/navigator_screen.dart';
import 'package:shared/modules/index_getIndex/model/stockes.dart';
import 'package:shared/modules/watch_list/models/favourite_list_response.dart';

import 'enum/enum_watch_list.dart';
import 'model/watch_list_view_model.dart';
import 'widget/dialog/dialog_add_list_stock.dart';
import 'widget/watch_list_item.dart';
export 'package:msvn/main.dart';
export 'package:msvn/src/screens/watch_list/enum/enum_watch_list.dart';

class WatchListScreen extends StatefulWidget {
  List<FavouriteListItem> listFavouriteListItem;
  List<WatchListViewModel> listViewModel;
  WatchListBloc watchListBloc;
  bool isLoading;
  void Function(WatchListViewModel?, int?) onTap;
  WatchListScreen(
      {super.key,
      required this.listFavouriteListItem,
      required this.listViewModel,
      required this.isLoading,
      required this.watchListBloc,
      required this.onTap});

  @override
  State<WatchListScreen> createState() => _WatchListScreenState();
}

class _WatchListScreenState extends State<WatchListScreen> {
  bool editting = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leadingWidth: 20,
        shadowColor: Colors.transparent,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios_new,
                size: 20, color: ColorConstants().white1MBKE)),
        title: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(
            LocaleKeys.watchlist.tr(),
            style: GlobalStyles.normalStyle
                .copyWith(color: Colors.white, fontSize: 20),
          ),
        ),
        actions: [
          GestureDetector(
              onTap: () {
                setState(() {
                  editting = !editting;
                });
              },
              child: editting
                  ? Container(
                      alignment: Alignment.center,
                      child: Text(
                        LocaleKeys.Done.tr(),
                        textAlign: TextAlign.end,
                        style: GlobalStyles.normalStyle.copyWith(
                            color: ColorConstants().mainColor, fontSize: 15),
                      ),
                    )
                  : SvgPicture.asset("assets/images/svg/pen_icon.svg",
                      height: 21)),
          SizedBox(
            width: 20,
          )
        ],
      ),
      body: Container(
        padding: EdgeInsets.only(left: 20, right: 20),
        child: widget.isLoading
            ? Center(
                child: CircularProgressIndicator(
                  color: ColorConstants().blue1MBKE,
                ),
              )
            : SingleChildScrollView(
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        widget.onTap(null, 0);
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              "assets/images/svg/watch_list_icon/market_icon.svg",
                              height: 22,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              listMarketModel1[0].name,
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        widget.onTap(null, 1);
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              "assets/images/svg/watch_list_icon/market_icon.svg",
                              height: 22,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              listMarketModel1[1].name,
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        widget.onTap(null, 2);
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              "assets/images/svg/watch_list_icon/market_icon.svg",
                              height: 22,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              listMarketModel1[2].name,
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        widget.onTap(null, 3);
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              "assets/images/svg/watch_list_icon/market_icon.svg",
                              height: 22,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              listMarketModel1[3].name,
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        widget.onTap(null, 4);
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              "assets/images/svg/watch_list_icon/market_icon.svg",
                              height: 22,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              listMarketModel1[4].name,
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            Center(
                              child: Container(
                                width: 20,
                                height: 0.5,
                                color: ColorConstants().mainColor,
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              "Danh sách theo dõi",
                              style: GlobalStyles.normalStyle
                                  .copyWith(color: Colors.white, fontSize: 14),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Expanded(
                              child: Center(
                                child: Container(
                                  width: double.infinity,
                                  height: 0.5,
                                  color: ColorConstants().mainColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    for (int index = 0;
                        index < widget.listViewModel.length;
                        index++)
                      WatchListItem(
                        type: WatchListType.LOVE,
                        watchListViewModel: widget.listViewModel[index],
                        watchListBloc: widget.watchListBloc,
                        editting: editting,
                        onTap: widget.onTap,
                      ),
                    if (editting == true)
                      ...[]
                    else ...[
                      GestureDetector(
                        onTap: () {
                          showDialogAddListStock(
                              context: context,
                              onAdd: (value) {
                                widget.watchListBloc.add(
                                    WatchListFavouriteActions(
                                        isBVSC: false, name: value));
                              });
                        },
                        child: Row(
                          children: [
                            Icon(
                              Icons.add_rounded,
                              size: 24,
                              color: ColorConstants().mainColor,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              LocaleKeys.add_watch_list.tr(),
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: ColorConstants().mainColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500),
                            )
                          ],
                        ),
                      )
                    ]
                  ],
                ),
              ),
      ),
    );
  }
}
