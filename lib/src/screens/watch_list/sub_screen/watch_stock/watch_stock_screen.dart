import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/watch_list/model/watch_list_view_model.dart';
import 'package:msvn/src/screens/watch_list/sub_screen/add_stock/add_stock_screen.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:shared/modules/watch_list/models/detail_stock_model.dart';

import '../../../statement_msvn/widget/textFielSearch.dart';
import 'datagird_warch_stock.dart';

class WatchStockScreen extends StatefulWidget {
  WatchListBloc watchListBloc;
  WatchListViewModel watchListViewModel;
  List<DetailStockItem> listDetailStockItem;
  List<String> stockList;
  WatchStockScreen(
      {super.key,
      required this.listDetailStockItem,
      required this.watchListBloc,
      required this.watchListViewModel,
      required this.stockList});

  @override
  State<WatchStockScreen> createState() => _WatchStockScreenState();
}

class _WatchStockScreenState extends State<WatchStockScreen> {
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
            widget.watchListViewModel.name,
            style: GlobalStyles.normalStyle
                .copyWith(color: Colors.white, fontSize: 20),
          ),
        ),
        centerTitle: true,
        // actions: [
        //   GestureDetector(
        //       onTap: () {
        //         setState(() {
        //           editting = !editting;
        //         });
        //       },
        //       child: editting
        //           ? Text(
        //               LocaleKeys.DONE.tr(),
        //               style: GlobalStyles.normalStyle.copyWith(
        //                   color: ColorConstants().mainColor, fontSize: 20),
        //             )
        //           : SvgPicture.asset("assets/images/svg/pen_icon.svg",
        //               height: 21)),
        //   SizedBox(
        //     width: 20,
        //   )
        // ],
      ),
      body: Column(
        children: [
          MediaQuery(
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
                    textSelectionTheme:
                        TextSelectionThemeData(selectionColor: Colors.blue)),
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
                            watchListBloc: widget.watchListBloc,
                            watchListViewModel: widget.watchListViewModel,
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
          Expanded(
            child: DataGridRowStock(
              listDetailStockItem: widget.listDetailStockItem,
            ),
          ),
        ],
      ),
    );
  }
}
